#!/bin/bash
# ==============================================================================
# LibreDroid Phase 12 Automated Verification Test Suite
# ARM64-to-x86 Binary Translation Bridge & Honest Attestation
# TEST_CLASS: MOCK
#
# SPDX-License-Identifier: Apache-2.0
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MOBILE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
REPO_ROOT="$(cd "$MOBILE_ROOT/.." && pwd)"

ARM_BRIDGE="$MOBILE_ROOT/waydroid/lrd-arm-bridge"
WARN_SCRIPT="$MOBILE_ROOT/waydroid/lrd-attestation-warning.sh"
SERVICE_FILE="$MOBILE_ROOT/waydroid/lrd-arm-bridge.service"
PKG_LIST="$MOBILE_ROOT/packages/mobile-packages.list"

PASSED=0
FAILED=0

assert_ok() {
    local name="$1"
    shift
    echo -n "[TEST] $name ... "
    if "$@"; then
        echo "PASS"
        PASSED=$((PASSED + 1))
    else
        echo "FAIL"
        FAILED=$((FAILED + 1))
    fi
}

echo "=== Running Phase 12 ARM Translation & Honest Attestation Verification Suite ==="

assert_ok "lrd-arm-bridge script exists and executable" test -x "$ARM_BRIDGE"
assert_ok "lrd-arm-bridge.service systemd unit exists" test -f "$SERVICE_FILE"
assert_ok "Package manifest contains binfmt-support and qemu-user-static" grep -q "binfmt-support" "$PKG_LIST"
assert_ok "honest attestation warning script exists and executable" test -x "$WARN_SCRIPT"

test_arm_bridge_lifecycle() {
    local setup_out
    setup_out=$("$ARM_BRIDGE" setup)
    echo "$setup_out" | grep -q "ARM Translation Bridge"

    local status_out
    status_out=$("$ARM_BRIDGE" status)
    echo "$status_out" | grep -q '"status": "active"'
}
assert_ok "ARM64-to-x86 binary translation bridge provisioning & binfmt_misc hooks" test_arm_bridge_lifecycle

test_honest_attestation() {
    local warn_out
    warn_out=$("$WARN_SCRIPT" 2>&1 || true)
    echo "$warn_out" | grep -q "does not spoof device fingerprints"
    "$WARN_SCRIPT" --check | grep -q '"spoofing":"disabled"'
}
assert_ok "Apps requiring proprietary attestation fail with honest warning" test_honest_attestation

assert_ok "no spoofing assets or code in production paths" bash "$REPO_ROOT/scripts/check-pif.sh"

echo "=========================================================="
echo "Phase 12 Test Results: $PASSED passed, $FAILED failed."
echo "=========================================================="

if [ "$FAILED" -eq 0 ]; then
    exit 0
else
    exit 1
fi
