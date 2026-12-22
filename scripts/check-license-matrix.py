#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
from __future__ import annotations

import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
DOC = ROOT / "docs/LICENSE-MATRIX.md"
SBOMS = [ROOT / "out/sbom.spdx.json", ROOT / "out/sbom.cdx.json"]

errors: list[str] = []
text = DOC.read_text()
for license_name, verdict in [
    ("GPL-3.0-or-later", "ALLOWED"),
    ("LGPL-2.1-or-later", "ALLOWED"),
    ("LGPL-3.0-or-later", "ALLOWED"),
    ("Apache-2.0", "ALLOWED"),
    ("MIT", "ALLOWED"),
    ("BSD-2-Clause", "ALLOWED"),
    ("GPL-2.0-only", "BLOCKED"),
]:
    row = next((line for line in text.splitlines() if line.startswith(f"| {license_name} ")), None)
    if not row or verdict not in row:
        errors.append(f"missing or wrong matrix row for {license_name}")

reuse = subprocess.run(
    [sys.executable, str(ROOT / "scripts/reuse-lint.py")],
    cwd=ROOT, capture_output=True, text=True,
)
if reuse.returncode != 0:
    errors.append("REUSE lint failed")
for sbom in SBOMS:
    if not sbom.is_file() or sbom.stat().st_size == 0:
        errors.append(f"missing SBOM: {sbom.name}")

if errors:
    for error in errors:
        print(f"FAIL: {error}", file=sys.stderr)
    sys.exit(1)
print("OK: 7 license rows validated; REUSE lint 100%; SPDX + CycloneDX SBOMs present")
print("PARTIAL: human/legal approval of the matrix is still required")
