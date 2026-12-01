#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

echo "=== Telemetry / unique-ID static and dynamic scan ==="
FAIL=0

STATIC_PATTERN='google-analytics\.com|api\.mixpanel\.com|firebaseio\.com|crashlytics\.io|sentry\.io|appsflyer\.com|branch\.io|adjust\.com|segment\.io|amplitude\.com|analytics\.googleapis\.com'
STATIC_HITS=$(grep -rniE "$STATIC_PATTERN" \
    mobile argus scripts store/server* server.js build.js \
    --exclude=trackers.json --exclude-dir=corpus --exclude-dir=__pycache__ 2>/dev/null \
    | grep -v 'mobile/waydroid/PIF_ROADMAP.md' || true)
if [ -n "$STATIC_HITS" ]; then
    echo "STATIC_SCAN FAIL: analytics endpoints found"
    echo "$STATIC_HITS"
    FAIL=1
else
    echo "STATIC_SCAN PASS: zero analytics endpoints in production sources"
fi

adb get-state >/dev/null 2>&1 || { echo "DEVICE_SCAN SKIPPED: no adb device"; exit 1; }
REMOTE=/data/local/tmp/libredroid/telemetry-scan
adb shell "mkdir -p $REMOTE/run"
for bin in \
    mobile/telephony/lrd-telephonyd mobile/bluetooth/lrd-bluetoothd \
    mobile/wifi/lrd-wifid mobile/firewall/lrd-firewalld \
    mobile/sensors/lrd-sensord mobile/power/lrd-wakelockd; do
    adb push "$bin" "$REMOTE/" >/dev/null
done
adb shell "chmod 755 $REMOTE/lrd-*"

for daemon in lrd-telephonyd lrd-bluetoothd lrd-wifid lrd-firewalld lrd-sensord lrd-wakelockd; do
    RESULT=$(adb shell "export LRD_RUN_DIR=$REMOTE/run; rm -f $REMOTE/run/*.sock; $REMOTE/$daemon >/dev/null 2>&1 & p=\$!; sleep 0.3; bad=0; for i in \$(ls -l /proc/\$p/fd 2>/dev/null | sed -n 's/.*socket:\[\([0-9]*\)\].*/\1/p'); do if grep -q \" \$i \" /proc/net/tcp /proc/net/tcp6 /proc/net/udp /proc/net/udp6 2>/dev/null; then bad=1; fi; done; kill \$p 2>/dev/null; if [ \$bad -eq 0 ]; then echo NO_INET_SOCKET; else echo INET_SOCKET_FOUND; fi" 2>&1 | tail -1)
    case "$RESULT" in
        *NO_INET_SOCKET*) echo "DYNAMIC_SCAN PASS: $daemon binds no AF_INET socket" ;;
        *) echo "DYNAMIC_SCAN FAIL: $daemon ($RESULT)"; FAIL=1 ;;
    esac
done

for cli in lrd-telephony lrd-bluetooth lrd-wifi lrd-firewall; do
    adb push "mobile/$(case "$cli" in lrd-telephony) echo telephony;; lrd-bluetooth) echo bluetooth;; lrd-wifi) echo wifi;; lrd-firewall) echo firewall;; esac)/$cli" "$REMOTE/" >/dev/null
done
adb shell "chmod 755 $REMOTE/lrd-*"
IDS=$(adb shell "export LRD_RUN_DIR=$REMOTE/run; for d in telephony bluetooth wifi firewall; do case \$d in telephony) x=lrd-telephonyd; c=lrd-telephony;; bluetooth) x=lrd-bluetoothd; c=lrd-bluetooth;; wifi) x=lrd-wifid; c=lrd-wifi;; firewall) x=lrd-firewalld; c=lrd-firewall;; esac; rm -f $REMOTE/run/*.sock; $REMOTE/\$x >/dev/null 2>&1 & p=\$!; sleep 0.3; $REMOTE/\$c status; kill \$p 2>/dev/null; done" 2>&1)
if echo "$IDS" | grep -qiE 'imei|android_id|advertising_id|[0-9]{15}'; then
    echo "ID_SCAN FAIL: unique identifier present in status output"
    FAIL=1
else
    echo "ID_SCAN PASS: no IMEI/Android ID/advertising ID in status output"
fi

if [ "$FAIL" -ne 0 ]; then
    echo "TELEMETRY_SCAN FAILED"
    exit 1
fi
echo "TELEMETRY_SCAN_PASS (partial: static + AF_UNIX-only dynamic; no packet capture)"
