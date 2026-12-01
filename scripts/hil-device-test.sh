#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

adb get-state >/dev/null 2>&1 || { echo "ERROR: no adb device" >&2; exit 1; }
DEVICE="$(adb get-serialno)"
echo "Device: $DEVICE ($(adb shell getprop ro.product.model | tr -d '\r'))"
echo "ABI: $(adb shell getprop ro.product.cpu.abilist | tr -d '\r')"

REMOTE=/data/local/tmp/libredroid/hil
adb shell "mkdir -p $REMOTE"
for bin in \
    mobile/telephony/lrd-telephonyd mobile/telephony/lrd-telephony \
    mobile/bluetooth/lrd-bluetoothd mobile/bluetooth/lrd-bluetooth \
    mobile/wifi/lrd-wifid mobile/wifi/lrd-wifi \
    mobile/firewall/lrd-firewalld mobile/firewall/lrd-firewall; do
    file -b "$bin" | grep -q 'ARM aarch64' || { echo "ERROR: $bin is not AArch64" >&2; exit 1; }
    adb push "$bin" "$REMOTE/" >/dev/null
done
adb push scripts/hil-device-cycle.sh "$REMOTE/cycle.sh" >/dev/null
adb shell "chmod 755 $REMOTE/cycle.sh $REMOTE/lrd-*"

LOG_PATH="${1:-$REPO_ROOT/out/hil-device-test.log}"
{
    echo "=== HIL 100-cycle device test ==="
    echo "DEVICE=$DEVICE MODEL=$(adb shell getprop ro.product.model | tr -d '\r') ABI=$(adb shell getprop ro.product.cpu.abilist | tr -d '\r')"
    echo "BOOTLOADER_LOCKED=$(adb shell getprop ro.boot.flash.locked | tr -d '\r') VERIFIED_BOOT=$(adb shell getprop ro.boot.verifiedbootstate | tr -d '\r')"
    adb shell "sh $REMOTE/cycle.sh" 2>&1
} | tee "$LOG_PATH"

grep -q '^HIL_RESULT passed=100 failed=0$' "$LOG_PATH" || { echo "HIL test FAILED" >&2; exit 1; }
grep -q '^HIL_ALL_PASS$' "$LOG_PATH" || { echo "HIL test FAILED" >&2; exit 1; }
echo "HIL test PASS (log: $LOG_PATH)"
