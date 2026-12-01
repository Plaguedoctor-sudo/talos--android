#!/usr/bin/env bash
# Verify every shipped binary maps to source, build log, and recorded hash.
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$REPO_ROOT/master-plan/records/provenance.csv"
[ -f "$MANIFEST" ] || { echo "PROVENANCE FAIL: manifest missing: $MANIFEST" >&2; exit 1; }

python3 - "$MANIFEST" "$REPO_ROOT" <<'PY'
import csv, hashlib, pathlib, sys
manifest, root = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
rows = list(csv.DictReader(manifest.open(newline="")))
errors = []
listed = set()
for row in rows:
    binary = root / row["binary"]
    source = root / row["source"]
    log = root / row["build_log"]
    listed.add(str(binary.resolve()))
    if not binary.is_file():
        errors.append(f"missing binary: {row['binary']}")
        continue
    digest = hashlib.sha256(binary.read_bytes()).hexdigest()
    if digest != row["sha256"]:
        errors.append(f"hash mismatch: {row['binary']} expected {row['sha256']} got {digest}")
    if not source.is_file():
        errors.append(f"missing source: {row['source']}")
    if not log.is_file() or log.stat().st_size == 0:
        errors.append(f"missing/empty build log: {row['build_log']}")

dirs = ["mobile/release", "mobile/telephony", "mobile/firewall", "mobile/wifi",
        "mobile/bluetooth", "mobile/sensors", "mobile/power", "mobile/osk",
        "mobile/treble", "security/harden"]
for d in dirs:
    base = root / d
    if not base.is_dir():
        continue
    for f in base.rglob("*"):
        if not f.is_file():
            continue
        if b"ELF" not in f.read_bytes()[:4]:
            continue
        if str(f.resolve()) not in listed:
            errors.append(f"unlisted (prebuilt?) ELF: {f.relative_to(root)}")

if errors:
    for e in errors:
        print(f"PROVENANCE FAIL: {e}", file=sys.stderr)
    sys.exit(1)
print(f"PROVENANCE OK: {len(rows)} binaries mapped to source, build log and hash.")
PY
