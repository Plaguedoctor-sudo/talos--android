#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

CLANG="${CLANG_BIN:-$REPO_ROOT/.deps/tools-bin/clang}"
[ -x "$CLANG" ] || { echo "ERROR: clang not found at $CLANG" >&2; exit 1; }

OUT="${FUZZ_LIBFUZZER_OUT:-$REPO_ROOT/out/fuzz-libfuzzer}"
DURATION="${FUZZ_DURATION:-60}"
mkdir -p "$OUT"

for target in fuzz_telephony_ril fuzz_nft_policy fuzz_argf2 fuzz_pif_json fuzz_battery_sysfs; do
    "$CLANG" -O1 -g -fsanitize=fuzzer,address,undefined -I. "fuzz/$target.c" -o "$OUT/$target" || exit 1
    name="${target#fuzz_}"
    corpus="fuzz/corpus/$name"
    mkdir -p "$corpus"
    echo "=== $target (clang libFuzzer, ${DURATION}s) ==="
    timeout $((DURATION + 30)) "$OUT/$target" -max_total_time="$DURATION" -print_final_stats=1 "$corpus" 2>&1 \
        | grep -E 'cov:|stat::number_of_executed_units|ERROR:|SUMMARY:|crash' | tail -6
    [ "${PIPESTATUS[0]}" -eq 0 ] || { echo "FAIL: $target crashed or timed out" >&2; exit 1; }
done

echo "FUZZ_COVERAGE_CAMPAIGN_PASS (partial: ${DURATION}s per target, not 24h)"
