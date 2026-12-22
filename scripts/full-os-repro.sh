#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

KERNEL_A="${KERNEL_A:-/tmp/opencode/linux-6.8}"
KERNEL_B="${KERNEL_B:-/tmp/opencode/linux-6.8-b}"
OUT="$REPO_ROOT/out/full-os-repro"
rm -rf "$OUT"
mkdir -p "$OUT"

BUSYBOX="$REPO_ROOT/.deps/arm64-root/usr/bin/busybox"
[ -r "$KERNEL_A/arch/arm64/boot/Image" ] || { echo "ERROR: kernel A missing" >&2; exit 1; }
[ -r "$KERNEL_B/arch/arm64/boot/Image" ] || { echo "ERROR: kernel B missing" >&2; exit 1; }
[ -x "$BUSYBOX" ] || { echo "ERROR: AArch64 busybox missing" >&2; exit 1; }

for side in a b; do
    root="$OUT/$side"
    if [ "$side" = a ]; then kernel_tree="$KERNEL_A"; else kernel_tree="$KERNEL_B"; fi
    mkdir -p "$root/initramfs/bin" "$root/initramfs/usr/bin"
    cp "$kernel_tree/arch/arm64/boot/Image" "$root/Image"
    cp -r "$kernel_tree/arch/arm64/boot/dts/qcom" "$root/dtbs"
    cp "$BUSYBOX" "$root/initramfs/bin/busybox"
    for name in lrd-telephonyd lrd-wifid lrd-firewalld; do
        cp "$REPO_ROOT/out/toolchain-repro/build-$side/$name" "$root/initramfs/usr/bin/$name"
    done
    cp "$REPO_ROOT/scripts/qemu-os-init.sh" "$root/initramfs/init"
    chmod 755 "$root/initramfs/init"
    find "$root/initramfs" -exec touch -h -d @1 {} +
    (cd "$root/initramfs" && find . -print0 | sort -z | cpio --null -o -H newc --reproducible | gzip -9 -n > "$root/initramfs.cpio.gz")
    cp "$REPO_ROOT/out/qemu-os-test/disk.img" "$root/disk.img"
done

FAIL=0
compare() {
    local label="$1" fa="$2" fb="$3"
    local ha hb
    ha=$(sha256sum "$fa" | cut -d' ' -f1)
    hb=$(sha256sum "$fb" | cut -d' ' -f1)
    if [ "$ha" = "$hb" ]; then
        echo "PASS $label: $ha"
    else
        echo "FAIL $label: $ha != $hb" >&2
        FAIL=1
    fi
}

compare "kernel-Image" "$OUT/a/Image" "$OUT/b/Image"
compare "initramfs" "$OUT/a/initramfs.cpio.gz" "$OUT/b/initramfs.cpio.gz"
compare "disk-image" "$OUT/a/disk.img" "$OUT/b/disk.img"
for name in lrd-telephonyd lrd-wifid lrd-firewalld; do
    compare "daemon-$name" "$OUT/a/initramfs/usr/bin/$name" "$OUT/b/initramfs/usr/bin/$name"
done

DTB_A=$(find "$OUT/a/dtbs" -name '*.dtb' | wc -l)
DTB_B=$(find "$OUT/b/dtbs" -name '*.dtb' | wc -l)
DTB_DIFF=$(diff -rq "$OUT/a/dtbs" "$OUT/b/dtbs" | wc -l)
if [ "$DTB_A" -eq "$DTB_B" ] && [ "$DTB_DIFF" -eq 0 ]; then
    echo "PASS dtbs: $DTB_A byte-identical device trees"
else
    echo "FAIL dtbs: A=$DTB_A B=$DTB_B differing=$DTB_DIFF" >&2
    FAIL=1
fi

[ "$FAIL" -eq 0 ] || exit 1
echo "FULL_OS_REPRO_PASS"
