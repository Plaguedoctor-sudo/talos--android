#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
from __future__ import annotations

import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
DOC = ROOT / "HARDWARE.md"
FEATURES = [
    "Boot", "Calls", "SMS", "Data", "Wi-Fi", "BT",
    "Camera", "Audio", "Suspend", "Encryption", "Verified boot",
]
ALLOWED = {"PASS", "FAIL", "UNTESTED"}

text = DOC.read_text()
section = text.split("## 2.5 Honest Support Tiers", 1)[1].split("## 3.", 1)[0]
legend = dict(re.findall(r"\*\*(E\d+)\*\* — `([^`]+)`", section))

table_rows = [line for line in section.splitlines() if line.startswith("| ") and " [E" in line]
errors: list[str] = []
if len(table_rows) < 2:
    errors.append("support-tier table has fewer than two device rows")
for line in table_rows:
    cells = [c.strip() for c in line.strip().strip("|").split("|")]
    if len(cells) != len(FEATURES) + 1:
        errors.append(f"wrong column count: {line}")
        continue
    for feature, cell in zip(FEATURES, cells[1:]):
        match = re.fullmatch(r"(PASS|FAIL|UNTESTED) \[(E\d+)\]", cell)
        if not match or match.group(1) not in ALLOWED:
            errors.append(f"invalid cell for {feature}: {cell!r}")
            continue
        evidence = legend.get(match.group(2))
        if not evidence:
            errors.append(f"unknown evidence {match.group(2)} for {feature}")
        elif not (ROOT / evidence).is_file():
            errors.append(f"missing evidence file {evidence} for {feature}")

if errors:
    for error in errors:
        print(f"FAIL: {error}", file=sys.stderr)
    sys.exit(1)
print(f"OK: {len(table_rows)} devices x {len(FEATURES)} features, all statuses and evidence valid")
