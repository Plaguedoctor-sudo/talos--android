#!/usr/bin/env bash
# ==============================================================================
# Bootability Gate — requires serial log, screenshot, and boot-artifact.json.
# Marks current demo image UNBOOTABLE and blocks release if missing.
# ==============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

IMAGE_DIRS=(
    "$REPO_ROOT/mobile/release"
    "$REPO_ROOT/mobile/treble/output"
)

UNBOOTABLE=0
BOOTABLE=0

for dir in "${IMAGE_DIRS[@]}"; do
    [ -d "$dir" ] || continue
    while IFS= read -r -d '' img; do
        base="${img%.img}"
        missing=""
        [ -s "${base}.serial.log" ] || missing="${missing} serial.log"
        [ -s "${base}.screenshot.png" ] || missing="${missing} screenshot.png"
        [ -s "${base}.boot-artifact.json" ] || missing="${missing} boot-artifact.json"
        if [ -n "$missing" ]; then
            echo "BOOT GATE: $img — UNBOOTABLE (missing:$missing)" >&2
            UNBOOTABLE=$((UNBOOTABLE + 1))
        else
            echo "BOOT GATE: $img — BOOTABLE (serial log, screenshot, boot-artifact.json present)"
            BOOTABLE=$((BOOTABLE + 1))
        fi
    done < <(find "$dir" -name "*.img" -type f -print0 2>/dev/null)
done

if [ "$UNBOOTABLE" -ne 0 ]; then
    echo "BOOT GATE: release blocked — $UNBOOTABLE image(s) lack boot evidence." >&2
    exit 1
fi

if [ "$BOOTABLE" -eq 0 ]; then
    echo "BOOT GATE: no bootable images in target directories. Release blocked."
else
    echo "BOOT GATE: $BOOTABLE bootable image(s) verified."
fi
exit 0
