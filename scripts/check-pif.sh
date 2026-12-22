#!/usr/bin/env bash
# Fail if Play Integrity spoofing assets or code remain in production paths.
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"
PATTERN='(^|[^[:alnum:]_-])pif([^[:alnum:]_.-]|$)|pif\.json|lrd-pif-apply|pif_spoofing|Play Integrity Fix|Play Integrity Setup|Sovereign Play Integrity|pif_applied_transitional|MEETS_DEVICE_INTEGRITY|Play Integrity & Bootloader Cloaking|Play Integrity Certified Identity|verifiedbootstate(=| )green|ro\.product\.model=Pixel 8 Pro'
HITS=""
for p in mobile security server.js build.js dist installer halium openrc; do
    [ -e "$p" ] || continue
    while IFS= read -r hit; do
        [ -z "$hit" ] && continue
        case "$hit" in
            *.md|*/PIF_ROADMAP.md) continue ;;
        esac
        HITS="${HITS}${hit}\n"
    done < <(grep -rnIiE "$PATTERN" "$p" --exclude='*.md' --exclude-dir='.git' --exclude-dir='output' 2>/dev/null | cut -d: -f1 | sort -u)
done
for img in mobile/output/*.img mobile/treble/output/*.img mobile/release/*.img; do
    [ -f "$img" ] || continue
    if grep -qaiE 'pif\.json|lrd-pif-apply|MEETS_DEVICE_INTEGRITY|verifiedbootstate=green' "$img" 2>/dev/null; then
        HITS="${HITS}${img}\n"
    fi
done
if [ -n "$HITS" ]; then
    printf 'PIF CHECK FAIL: spoofing references remain in production paths:\n%b' "$HITS" >&2
    exit 1
fi
echo "PIF CHECK OK: no Play Integrity spoofing assets or code in production paths."
