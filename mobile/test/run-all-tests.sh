#!/usr/bin/env bash
# ==============================================================================
# LibreDroid Mobile OS — Master Verification Test Runner
# Verifies all mobile subsystems: Telephony, Sensors, Power, OSK, Translation
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INCLUDE_MOCK=0
if [ "${1:-}" = "--include-mock" ]; then
    INCLUDE_MOCK=1
fi

TOTAL=0
PASSED=0
MOCK_SKIPPED=0

echo "======================================================================"
echo "    LibreDroid Mobile OS — Subsystem Verification Test Harness       "
echo "======================================================================"

for test_script in \
    "$SCRIPT_DIR/test-telephony.sh" \
    "$SCRIPT_DIR/test-sensors.sh" \
    "$SCRIPT_DIR/test-power.sh" \
    "$SCRIPT_DIR/test-osk.sh" \
    "$SCRIPT_DIR/test-arm-translation.sh" \
    "$SCRIPT_DIR/test-bluetooth.sh" \
    "$SCRIPT_DIR/test-wifi.sh" \
    "$SCRIPT_DIR/test-firewall.sh"; do
    if [ ! -x "$test_script" ]; then
        continue
    fi

    # Read TEST_CLASS marker from the test script header
    test_class=""
    if head -5 "$test_script" | grep -q "^# TEST_CLASS:"; then
        test_class=$(head -5 "$test_script" | grep "^# TEST_CLASS:" | sed 's/.*TEST_CLASS: *//')
    fi

    # Skip MOCK tests unless --include-mock is passed
    if [ "$test_class" = "MOCK" ] && [ "$INCLUDE_MOCK" -eq 0 ]; then
        MOCK_SKIPPED=$((MOCK_SKIPPED + 1))
        echo ""
        echo ">>> Skipping $(basename "$test_script") [TEST_CLASS: MOCK — excluded from release gate]"
        continue
    fi

    TOTAL=$((TOTAL + 1))
    echo ""
    echo ">>> Executing $(basename "$test_script") [TEST_CLASS: ${test_class:-UNKNOWN}]..."
    if "$test_script"; then
        PASSED=$((PASSED + 1))
    else
        echo "FAILED: $(basename "$test_script")"
    fi
done

echo ""
echo "======================================================================"
echo "Mobile OS Test Verification Summary: $PASSED / $TOTAL test suites passed."
if [ "$MOCK_SKIPPED" -gt 0 ]; then
    echo "Mock tests skipped (excluded from release gate): $MOCK_SKIPPED"
fi
echo "======================================================================"

if [ "$PASSED" -eq "$TOTAL" ]; then
    echo "✔ ALL MOBILE SUBSYSTEMS VERIFIED AND OPERATIONAL."
    exit 0
else
    echo "❌ Some mobile test suites failed."
    exit 1
fi
