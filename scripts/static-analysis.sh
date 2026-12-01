#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
# Run local static analysis (cppcheck, clang-tidy) on C sources and dtc check on captured DTS.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

resolve_tool() {
    local name="$1"
    if command -v "$name" >/dev/null 2>&1; then
        command -v "$name"
        return 0
    fi
    if [ -x "$REPO_ROOT/.deps/tools-bin/$name" ]; then
        printf '%s\n' "$REPO_ROOT/.deps/tools-bin/$name"
        return 0
    fi
    echo "ERROR: Required tool '$name' not found in PATH or .deps/tools-bin/" >&2
    return 1
}

CPPCHECK_BIN="$(resolve_tool cppcheck)"
CLANG_TIDY_BIN="$(resolve_tool clang-tidy)"

C_SOURCES=(
    mobile/bluetooth/*.c
    mobile/firewall/*.c
    mobile/power/*.c
    mobile/sensors/*.c
    mobile/telephony/*.c
    mobile/wifi/*.c
    fuzz/*.c
)

echo "=== [1/3] cppcheck ($("$CPPCHECK_BIN" --version)) ==="
"$CPPCHECK_BIN" --enable=warning,performance,portability \
    --suppress=missingIncludeSystem \
    --error-exitcode=1 \
    -I. "${C_SOURCES[@]}"

echo ""
echo "=== [2/3] clang-tidy ($("$CLANG_TIDY_BIN" --version | head -n 1)) ==="
TIDY_OUT="$(mktemp)"
trap 'rm -f "$TIDY_OUT"' EXIT
set +e
"$CLANG_TIDY_BIN" \
    --checks='-*,clang-analyzer-*,security-*,-clang-analyzer-security.insecureAPI.DeprecatedOrUnsafeBufferHandling,-clang-analyzer-deadcode.DeadStores' \
    "${C_SOURCES[@]}" -- -I. -Wall > "$TIDY_OUT" 2>&1
TIDY_RC=$?
set -e
if [ "$TIDY_RC" -gt 1 ]; then
    cat "$TIDY_OUT" >&2
    echo "STATIC ANALYSIS FAILED: clang-tidy exited $TIDY_RC" >&2
    exit "$TIDY_RC"
fi

TIDY_WARNS="$(grep -cE 'warning:|error:' "$TIDY_OUT" || true)"
if [ "$TIDY_WARNS" -ne 0 ]; then
    grep -E 'warning:|error:' "$TIDY_OUT" >&2
    echo "STATIC ANALYSIS FAILED: $TIDY_WARNS clang-tidy finding(s)." >&2
    exit 1
fi
echo "clang-tidy passed: 0 critical/security analyzer findings across ${#C_SOURCES[@]} source files."

echo ""
echo "=== [3/3] dtc device-tree syntax check (captured reference DTS files) ==="
if DTC_BIN="$(resolve_tool dtc 2>/dev/null)"; then
    OUT_DTB_DIR="$REPO_ROOT/out/static"
    mkdir -p "$OUT_DTB_DIR"
    shopt -s nullglob
    DTS_FILES=(master-plan/records/evidence/*/dtree/device.dts)
    if [ "${#DTS_FILES[@]}" -eq 0 ]; then
        echo "No reference device.dts files found to validate."
    else
        for dts in "${DTS_FILES[@]}"; do
            name="$(basename "$(dirname "$(dirname "$dts")")")"
            "$DTC_BIN" -I dts -O dtb -q -o "${OUT_DTB_DIR}/${name}.dtb" "$dts"
            echo "dtc compiled OK: $dts -> ${OUT_DTB_DIR}/${name}.dtb"
        done
    fi
fi

echo "STATIC ANALYSIS PASSED."
