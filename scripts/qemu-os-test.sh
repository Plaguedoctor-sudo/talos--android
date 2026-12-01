#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

QEMU_BIN="$(command -v qemu-system-aarch64 || true)"
if [ -z "$QEMU_BIN" ] && [ -x "$REPO_ROOT/.deps/tools-bin/qemu-system-aarch64" ]; then
    QEMU_BIN="$REPO_ROOT/.deps/tools-bin/qemu-system-aarch64"
fi
[ -n "$QEMU_BIN" ] || { echo "ERROR: qemu-system-aarch64 not found" >&2; exit 1; }

OUT_DIR="${QEMU_OUT_DIR:-$REPO_ROOT/out/qemu-os-test}"
KERNEL="$OUT_DIR/Image"
DISK="$OUT_DIR/disk.img"
BUSYBOX="$REPO_ROOT/.deps/arm64-root/usr/bin/busybox"
[ -r "$KERNEL" ] || { echo "ERROR: missing $KERNEL" >&2; exit 1; }
[ -r "$DISK" ] || { echo "ERROR: missing $DISK" >&2; exit 1; }
[ -x "$BUSYBOX" ] || { echo "ERROR: missing AArch64 busybox at $BUSYBOX" >&2; exit 1; }

mkdir -p "$OUT_DIR/initramfs/bin" "$OUT_DIR/initramfs/usr/bin" \
    "$OUT_DIR/initramfs/sbin" "$OUT_DIR/initramfs/etc" \
    "$OUT_DIR/initramfs/mnt" "$OUT_DIR/initramfs/proc" \
    "$OUT_DIR/initramfs/sys" "$OUT_DIR/initramfs/dev" \
    "$OUT_DIR/initramfs/run/libredroid"
cp "$BUSYBOX" "$OUT_DIR/initramfs/bin/busybox"
for bin in \
    mobile/telephony/lrd-telephonyd mobile/telephony/lrd-telephony \
    mobile/bluetooth/lrd-bluetoothd mobile/bluetooth/lrd-bluetooth \
    mobile/wifi/lrd-wifid mobile/wifi/lrd-wifi \
    mobile/firewall/lrd-firewalld mobile/firewall/lrd-firewall \
    mobile/sensors/lrd-sensord mobile/power/lrd-wakelockd; do
    cp "$bin" "$OUT_DIR/initramfs/usr/bin/"
done
cp "$REPO_ROOT/scripts/qemu-os-init.sh" "$OUT_DIR/initramfs/init"
chmod 755 "$OUT_DIR/initramfs/init"

(cd "$OUT_DIR/initramfs" && find . -print0 | cpio --null -o -H newc | gzip -9 -n > "$OUT_DIR/initramfs.cpio.gz")

LOG_PATH="${1:-$OUT_DIR/qemu-os-test.log}"
echo "=== TALOS QEMU AArch64 OS Integration Test ===" > "$LOG_PATH"
echo "QEMU: $("$QEMU_BIN" --version | head -n 1)" >> "$LOG_PATH"
echo "KERNEL: $(file -b "$KERNEL")" >> "$LOG_PATH"

set +e
timeout 120 "$QEMU_BIN" \
    -machine virt -cpu cortex-a57 -m 512 -nographic \
    -kernel "$KERNEL" -initrd "$OUT_DIR/initramfs.cpio.gz" \
    -append 'console=ttyAMA0 earlycon' \
    -drive file="$DISK",format=raw,if=none,id=d0 \
    -device virtio-blk-device,drive=d0 \
    -device virtio-net-device,netdev=n0 -netdev user,id=n0 \
    >> "$LOG_PATH" 2>&1
QEMU_RC=$?
set -e

echo "QEMU_RC=$QEMU_RC" >> "$LOG_PATH"
FAIL=0
for marker in \
    "BOOT_TEST uname=aarch64" \
    "/dev/vda" \
    "STORAGE_TEST PASS" \
    "NETWORK_TEST PASS" \
    "SOCKET_TEST PASS: telephony" \
    "SOCKET_TEST PASS: bluetooth" \
    "SOCKET_TEST PASS: wifi" \
    "SOCKET_TEST PASS: firewall" \
    "SOCKET_TEST PASS: sensors" \
    "SOCKET_TEST PASS: power" \
    "CLI_TEST lrd-telephony status:" \
    "CLI_TEST lrd-bluetooth status:" \
    "CLI_TEST lrd-wifi status:" \
    "CLI_TEST lrd-firewall status:" \
    "QEMU_PROBE_DONE"; do
    if grep -qF "$marker" "$LOG_PATH"; then
        echo "PASS: $marker"
    else
        echo "FAIL: missing $marker" >&2
        FAIL=1
    fi
done
if [ "$QEMU_RC" -ne 0 ] || [ "$FAIL" -ne 0 ]; then
    echo "QEMU OS integration test FAILED (log: $LOG_PATH)" >&2
    exit 1
fi
echo "QEMU OS integration test PASS (log: $LOG_PATH)"
