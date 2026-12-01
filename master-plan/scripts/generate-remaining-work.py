#!/usr/bin/env python3
"""Regenerate master-plan/REMAINING-WORK.md from TRACKER.csv.

SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
"""
from __future__ import annotations

import collections
import csv
import pathlib
import sys

BASE = pathlib.Path(__file__).resolve().parent.parent
TRACKER = BASE / "TRACKER.csv"
OUTPUT = BASE / "REMAINING-WORK.md"

CLASSES = [
    ("HW", "Hardware / HIL (locked device or missing lab)", "[HW]"),
    ("EXT", "External party (auditor, regulator, carrier, legal)", "[EXT]"),
    ("ART", "Artifact / human sign-off", "[ART]"),
    ("CI", "CI / tooling", "[CI"),
]


def cell(value: str) -> str:
    return value.replace("|", "\\|").replace("\n", " ").strip()


def classify(test: str) -> str:
    for name, _, marker in CLASSES:
        if marker in test:
            return name
    return "OTHER"


def remaining_action(row: dict[str, str]) -> str:
    notes = row["notes"]
    if notes.startswith("PARTIAL:") and "REMAINING: " in notes:
        return notes.split("REMAINING: ", 1)[1].strip()
    kind = classify(row["test"])
    return {
        "HW": "Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked.",
        "EXT": "Obtain a signed report or approval from an external party; no in-repo action can satisfy this step.",
        "ART": "Produce the required artifact and obtain named human sign-off.",
        "CI": "Implement and verify the missing CI gate or build input.",
    }.get(kind, "Define and verify an explicit completion test.")


def main() -> int:
    rows = list(csv.DictReader(TRACKER.open(newline="")))
    remaining = [r for r in rows if r["status"] != "DONE"]
    done = len(rows) - len(remaining)
    partial = [r for r in remaining if r["notes"].startswith("PARTIAL:")]
    counts = collections.Counter(classify(r["test"]) for r in remaining)

    lines = [
        "# Remaining Work Register",
        "",
        "<!--",
        "SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors",
        "SPDX-License-Identifier: GPL-3.0-or-later",
        "-->",
        "",
        "> Generated from `TRACKER.csv` by `master-plan/scripts/generate-remaining-work.py`.",
        "> Do not hand-edit this file; update tracker notes and regenerate.",
        "",
        f"## Summary",
        "",
        f"- Total steps: {len(rows)} — DONE: {done} — remaining: {len(remaining)}.",
        f"- Partial progress recorded: {len(partial)} (still BLOCKED; completion tests not fully met).",
        "- By blocker class: "
        + ", ".join(f"{name} {counts.get(name, 0)}" for name, _, _ in CLASSES)
        + f", other {counts.get('OTHER', 0)}.",
        "- Attached device `R9ZX805CYKX` (SM-M145F) is bootloader-locked with AVB green;",
        "  it can run cross-built AArch64 daemons over ADB but cannot boot a TALOS image.",
        "",
        "## Partial progress (completion test not yet fully met)",
        "",
        "| ID | Phase | Evidence | Remaining action |",
        "| :--- | :---: | :--- | :--- |",
    ]
    for r in partial:
        evidence = r["evidence_path"] or "none"
        lines.append(
            f"| {cell(r['id'])} | {cell(r['phase'])} | `{cell(evidence)}` | {cell(remaining_action(r))} |"
        )

    for name, title, _ in CLASSES:
        group = [r for r in remaining if classify(r["test"]) == name and not r["notes"].startswith("PARTIAL:")]
        if not group:
            continue
        lines += ["", f"## {title} ({len(group)})", "", "| ID | Step | Next action |", "| :--- | :--- | :--- |"]
        for r in group:
            lines.append(
                f"| {cell(r['id'])} | {cell(r['step'])} | {cell(remaining_action(r))} |"
            )

    lines += [
        "",
        "## Immediate next actions",
        "",
        "1. Unlock a mainline-friendly reference device; almost every `[HW]` step is gated on booting a TALOS image.",
        "2. Engage an external auditor and legal entity for the 36 `[EXT]` steps; none can be closed in-repo.",
        "3. Finish the CI gates: 24 h/target fuzz campaign, Coverity run, full-OS byte-identical build, package rebuilds.",
        "4. Convert the 17 partial rows into DONE only after their full completion tests pass.",
        "",
    ]
    OUTPUT.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUTPUT.relative_to(BASE.parent)}: {len(partial)} partial, {len(remaining)} remaining")
    return 0


if __name__ == "__main__":
    sys.exit(main())
