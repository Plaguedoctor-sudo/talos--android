#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
# Generate SPDX 2.3 and CycloneDX JSON SBOMs and run offline/local CVE scanning.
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

SYFT_BIN="$(resolve_tool syft)"
GRYPE_BIN="$(resolve_tool grype)"

OUT_DIR="${SBOM_OUT_DIR:-$REPO_ROOT/out/sbom}"
mkdir -p "$OUT_DIR"

echo "=== TALOS / LibreMobile OS — SBOM & CVE Scan ==="
echo "Using syft:  $("$SYFT_BIN" version 2>/dev/null | awk '/^Version:/{print $2}')"
echo "Using grype: $("$GRYPE_BIN" version 2>/dev/null | awk '/^Version:/{print $2}')"

# Exclude tool caches, build outputs, VCS, and archived demos; keep runtime .deps/*.dist-info
"$SYFT_BIN" scan "dir:." \
    --exclude './.deps/tools-*' \
    --exclude './.deps/cross-*' \
    --exclude './.deps/clang-debs/**' \
    --exclude './.deps/sec-dl/**' \
    --exclude './.deps/grype-db/**' \
    --exclude './legacy/**' \
    --exclude './out/**' \
    --exclude './.git/**' \
    -o "spdx-json=${OUT_DIR}/sbom.spdx.json" \
    -o "cyclonedx-json=${OUT_DIR}/sbom.cdx.json" \
    -q

echo "Generated SPDX SBOM:      ${OUT_DIR}/sbom.spdx.json"
echo "Generated CycloneDX SBOM: ${OUT_DIR}/sbom.cdx.json"

export GRYPE_CHECK_FOR_APP_UPDATE=false
if [ -d "$REPO_ROOT/.deps/grype-db" ]; then
    export GRYPE_DB_CACHE_DIR="${GRYPE_DB_CACHE_DIR:-$REPO_ROOT/.deps/grype-db}"
    export GRYPE_DB_AUTO_UPDATE="${GRYPE_DB_AUTO_UPDATE:-false}"
fi

"$GRYPE_BIN" "sbom:${OUT_DIR}/sbom.spdx.json" -o json -q > "${OUT_DIR}/grype-report.json"
"$GRYPE_BIN" "sbom:${OUT_DIR}/sbom.spdx.json" --fail-on critical -o table | tee "${OUT_DIR}/grype-report.txt"
echo "SBOM & CVE SCAN PASSED (0 critical vulnerabilities)."
