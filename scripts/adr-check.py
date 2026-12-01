#!/usr/bin/env python3
"""ADR check — validates that every ADR in docs/adr/ has owner, status, and date.

Scans all *.md files under docs/adr/ (except 0000-template.md) and verifies
each contains an Owner, Status, and Date field in its metadata table.
Exits 0 if all ADRs are valid; non-zero otherwise.
"""

import os
import re
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADR_DIR = os.path.join(REPO_ROOT, "docs", "adr")

REQUIRED_FIELDS = ["Owner", "Status", "Date"]
FIELD_PATTERNS = {
    "Owner": re.compile(r"\|\s*Owner\s*\|\s*.+\s*\|", re.IGNORECASE),
    "Status": re.compile(r"\|\s*Status\s*\|\s*.+\s*\|", re.IGNORECASE),
    "Date": re.compile(r"\|\s*Date\s*\|\s*.+\s*\|", re.IGNORECASE),
}

failures = 0

if not os.path.isdir(ADR_DIR):
    print(f"ADR directory not found: {ADR_DIR}")
    sys.exit(1)

for name in sorted(os.listdir(ADR_DIR)):
    if not name.endswith(".md"):
        continue
    if name == "0000-template.md":
        continue
    path = os.path.join(ADR_DIR, name)
    with open(path, "r", encoding="utf-8") as fh:
        content = fh.read()
    missing = []
    for field in REQUIRED_FIELDS:
        if not FIELD_PATTERNS[field].search(content):
            missing.append(field)
    if missing:
        print(f"{path}: missing required metadata field(s): {', '.join(missing)}")
        failures += 1

if failures:
    print(f"\n{failures} ADR(s) missing required metadata (Owner, Status, Date).")
    sys.exit(1)

print("All ADRs have required metadata (Owner, Status, Date).")
sys.exit(0)
