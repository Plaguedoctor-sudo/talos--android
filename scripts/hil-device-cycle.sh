#!/system/bin/sh
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later

ROOT=/data/local/tmp/libredroid/hil
export LRD_RUN_DIR=$ROOT/run
mkdir -p "$LRD_RUN_DIR"
rm -f "$LRD_RUN_DIR"/*.sock "$ROOT"/*.json 2>/dev/null

PASSED=0
FAILED=0
for cycle in $(seq 1 100); do
    cycle_ok=1
    for pair in telephony bluetooth wifi firewall; do
        case "$pair" in
            telephony) daemon=lrd-telephonyd; cli=lrd-telephony ;;
            bluetooth) daemon=lrd-bluetoothd; cli=lrd-bluetooth ;;
            wifi) daemon=lrd-wifid; cli=lrd-wifi ;;
            firewall) daemon=lrd-firewalld; cli=lrd-firewall ;;
        esac
        rm -f "$LRD_RUN_DIR/$pair.sock"
        "$ROOT/$daemon" >/dev/null 2>&1 &
        pid=$!
        sleep 0.2
        out=$("$ROOT/$cli" status 2>&1)
        kill "$pid" 2>/dev/null
        wait "$pid" 2>/dev/null
        case "$out" in
            *'"status":"ok"'*) ;;
            *) cycle_ok=0; echo "CYCLE $cycle FAIL $pair: $out" ;;
        esac
    done
    if [ "$cycle_ok" -eq 1 ]; then
        PASSED=$((PASSED + 1))
        echo "CYCLE $cycle/100 PASS"
    else
        FAILED=$((FAILED + 1))
    fi
done

echo "HIL_RESULT passed=$PASSED failed=$FAILED"
if [ "$PASSED" -eq 100 ] && [ "$FAILED" -eq 0 ]; then
    echo "HIL_ALL_PASS"
    exit 0
fi
echo "HIL_FAILED"
exit 1
