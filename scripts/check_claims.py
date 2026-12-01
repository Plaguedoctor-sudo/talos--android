#!/usr/bin/env python3
"""Claim checker: verifies every unsupported claim in project docs is qualified.

Scans README.md, ROADMAP.md, mobile/README.md, and AI_CONTEXT.md for the
patterns 100%, bare-metal, bootable, and defense-grade.  Every matching line
must also carry a qualification marker ([DEMO], [MOCK], [UNPROVEN],
[ASPIRATIONAL], [PARTIAL], or a reference to master-plan/STATUS.md or
evidence).  Exits 0 if all claims are qualified; non-zero otherwise.
"""

import re
import sys

PATTERNS = [r"100%", r"bare-metal", r"bootable", r"defense-grade"]
FILES = [
    "README.md",
    "ROADMAP.md",
    "mobile/README.md",
    "AI_CONTEXT.md",
]

QUALIFIERS = [
    r"\[DEMO",
    r"\[MOCK",
    r"\[UNPROVEN",
    r"\[ASPIRATIONAL",
    r"\[PARTIAL",
    r"\[CI",
    r"\[DESIGN",
    r"\[TARGET",
    r"STATUS\.md",
    r"master-plan/STATUS",
    r"see STATUS",
    r"qualified",
    r"evidence",
]

combined = re.compile("|".join(PATTERNS), re.IGNORECASE)
qualifier_re = re.compile("|".join(QUALIFIERS), re.IGNORECASE)

failures = 0
for path in FILES:
    try:
        with open(path, "r", encoding="utf-8") as fh:
            for lineno, line in enumerate(fh, start=1):
                if combined.search(line) and not qualifier_re.search(line):
                    print(f"{path}:{lineno}: unqualified claim: {line.rstrip()}")
                    failures += 1
    except FileNotFoundError:
        print(f"{path}: not found (skipping)")
        continue

if failures:
    print(f"\n{failures} unqualified claim(s) found. Add a qualification marker ([DEMO], [MOCK], [UNPROVEN], [ASPIRATIONAL], [PARTIAL]) or a reference to master-plan/STATUS.md on each matching line.")
    sys.exit(1)

print("All claims are qualified.")
sys.exit(0)
