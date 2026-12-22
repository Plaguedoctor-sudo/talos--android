#!/usr/bin/env bash
# ==============================================================================
# Architecture Guard — fails on any x86-64 ELF in target artifacts.
# Every shipped ELF must be AArch64. Exits 0 if clean; non-zero if x86-64 found.
# ==============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

TARGET_DIRS=(
    "$REPO_ROOT/mobile/release"
    "$REPO_ROOT/mobile/telephony"
    "$REPO_ROOT/mobile/firewall"
    "$REPO_ROOT/mobile/wifi"
    "$REPO_ROOT/mobile/bluetooth"
    "$REPO_ROOT/mobile/sensors"
    "$REPO_ROOT/mobile/power"
    "$REPO_ROOT/mobile/osk"
    "$REPO_ROOT/mobile/treble"
    "$REPO_ROOT/security/harden"
)

FOUND_X86_64=0

for dir in "${TARGET_DIRS[@]}"; do
    [ -d "$dir" ] || continue
    while IFS= read -r -d '' f; do
        if file "$f" 2>/dev/null | grep -qi "ELF.*x86-64"; then
            echo "ARCH GATE FAIL: $f is x86-64 ELF (must be AArch64)" >&2
            FOUND_X86_64=1
        fi
    done < <(find "$dir" -type f -print0 2>/dev/null)
done

if [ "$FOUND_X86_64" -ne 0 ]; then
    echo "ARCH GATE: one or more x86-64 ELFs found in target artifacts. Cross-compile for AArch64." >&2
    exit 1
fi

echo "ARCH GATE: no x86-64 ELFs in target artifacts. All clear."
exit 0
