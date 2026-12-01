#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

OUT_DIR="${TOOLCHAIN_REPRO_OUT:-$REPO_ROOT/out/toolchain-repro}"
rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR/bin" "$OUT_DIR/build-a" "$OUT_DIR/build-b"

cat > "$OUT_DIR/bin/apt-get" <<'SH'
#!/bin/sh
echo "OFFLINE VIOLATION: apt-get download attempted" >&2
exit 1
SH
chmod 755 "$OUT_DIR/bin/apt-get"

PATH="$OUT_DIR/bin:$PATH" bash scripts/setup-cross-toolchain.sh > "$OUT_DIR/setup.log" 2>&1

CC="$REPO_ROOT/.deps/cross-root/usr/bin/aarch64-linux-gnu-gcc"
SYSROOT="$REPO_ROOT/.deps/cross-root"
[ -x "$CC" ] || { echo "ERROR: cross compiler missing" >&2; exit 1; }

echo "=== Pinned toolchain ==="
head -1 "$OUT_DIR/setup.log"
sha256sum "$CC" scripts/cross-toolchain.manifest
echo "Pinned packages: $(grep -vc '^#' scripts/cross-toolchain.manifest)"

export LD_LIBRARY_PATH="$REPO_ROOT/.deps/cross-root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
for build in a b; do
    for spec in \
        "telephony/lrd-telephonyd.c:-lpthread" \
        "wifi/lrd-wifid.c:" \
        "firewall/lrd-firewalld.c:-lpthread"; do
        src="mobile/${spec%%:*}"
        libs="${spec#*:}"
        name="$(basename "${src%.c}")"
        SOURCE_DATE_EPOCH=1 "$CC" -O2 -Wall -static --sysroot="$SYSROOT" "$src" -o "$OUT_DIR/build-$build/$name" $libs
    done
done

echo "=== Offline rebuild comparison ==="
FAIL=0
for name in lrd-telephonyd lrd-wifid lrd-firewalld; do
    ha=$(sha256sum "$OUT_DIR/build-a/$name" | cut -d' ' -f1)
    hb=$(sha256sum "$OUT_DIR/build-b/$name" | cut -d' ' -f1)
    arch=$(file -b "$OUT_DIR/build-a/$name")
    echo "$name: $ha"
    case "$arch" in *aarch64*) ;; *) echo "FAIL: $name is not AArch64" >&2; FAIL=1 ;; esac
    [ "$ha" = "$hb" ] || { echo "FAIL: $name non-reproducible" >&2; FAIL=1; }
done

[ "$FAIL" -eq 0 ] || exit 1
echo "TOOLCHAIN_REPRO_PASS"
