#!/usr/bin/env bash
# Install the pinned AArch64 cross-toolchain into a local prefix (no root).
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CACHE="${CROSS_CACHE:-$REPO_ROOT/.deps/cross-debs}"
PREFIX="${CROSS_PREFIX:-$REPO_ROOT/.deps/cross-root}"
MANIFEST="$SCRIPT_DIR/cross-toolchain.manifest"

mkdir -p "$CACHE" "$PREFIX"
cd "$CACHE"
while read -r expected name; do
    case "${expected:-}" in ""|\#*) continue ;; esac
    pkg="${name%%_*}"
    if [ ! -f "$name" ]; then
        apt-get download "$pkg" >/dev/null
    fi
    actual=$(sha256sum "$name" | cut -d' ' -f1)
    if [ "$actual" != "$expected" ]; then
        echo "CROSS TOOLCHAIN HASH FAIL: $name expected $expected got $actual" >&2
        exit 1
    fi
    dpkg-deb -x "$name" "$PREFIX"
done < "$MANIFEST"

export PATH="$PREFIX/usr/bin:$PATH"
export LD_LIBRARY_PATH="$PREFIX/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
CC="$PREFIX/usr/bin/aarch64-linux-gnu-gcc"
[ -x "$CC" ] || { echo "cross compiler missing" >&2; exit 1; }
"$CC" --version | head -1
sha256sum "$CC" "$MANIFEST"
echo "CROSS_PREFIX=$PREFIX"
echo "CROSS_SYSROOT=$PREFIX/usr/aarch64-linux-gnu"
