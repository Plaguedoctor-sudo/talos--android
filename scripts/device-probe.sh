#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"
adb get-state >/dev/null 2>&1 || { echo "ERROR: no adb device" >&2; exit 1; }

echo "=== Stock Android hardware probe (non-root adb shell) ==="
echo "DEVICE=$(adb get-serialno)"
echo "UTC=$(date -u +%Y-%m-%dT%H:%M:%SZ)"

probe() {
    echo "--- $1 ---"
    shift
    adb shell "$@" 2>&1 | head -30
}

probe identity 'getprop | grep -E "ro\.(product\.(model|device|brand|cpu\.abilist)|board\.platform|build\.version\.(release|sdk)|boot\.(flash\.locked|verifiedbootstate|vbmeta\.device_state|slot_suffix)|treble\.enabled|vndk\.version|crypto\.(state|type))"'
probe kernel 'uname -a'
probe memory 'cat /proc/meminfo | head -4'
probe battery 'dumpsys battery'
probe sensors 'dumpsys sensorservice | head -25'
probe wifi 'ip -o link show | grep -E "wlan|eth|p2p"'
probe bluetooth 'dumpsys bluetooth_manager | head -18'
probe telephony 'dumpsys telephony.registry | grep -E "mServiceState|mSignalStrength|mSimState|mDataConnectionState" | head -12'
probe camera 'dumpsys media.camera | head -18'
probe audio 'dumpsys audio | grep -E "AudioSystem|stream|device" | head -12'
probe usb 'dumpsys usb | head -20'
probe devicetree 'ls /sys/firmware/devicetree/base | head -15'
probe selinux 'getenforce'
probe connectivity_privacy 'settings get global wifi_mac_randomization_mode; settings get secure android_id | cut -c1-8'
echo "=== PROBE_DONE ==="
