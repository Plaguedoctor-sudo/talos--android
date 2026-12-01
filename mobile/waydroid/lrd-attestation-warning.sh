#!/bin/sh
# Honest attestation notice — no fingerprint or Play Integrity spoofing.
set -eu
if [ "${1:-}" = "--check" ]; then
    echo '{"spoofing":"disabled","policy":"honest-failure","attestation":"RATS/EAT"}'
    exit 0
fi
echo "WARNING: this app requires proprietary Play Integrity attestation." >&2
echo "TALOS does not spoof device fingerprints; the app will report its real verdict." >&2
echo "Use an open RATS/EAT attestation flow where the app supports it." >&2
