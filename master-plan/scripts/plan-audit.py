#!/usr/bin/env python3
"""Audit the master plan and its completion-test tracker.

SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

Checks:
- PLAN.md parses; every step has a completion test.
- Step count is under 1,000 total units.
- TRACKER.csv covers every plan step with a valid status.
- DONE steps have an owner, a completed timestamp, and an existing evidence file.
- BLOCKED/DEFERRED/FAILED steps explain why in notes.

Usage:
    python3 master-plan/scripts/plan-audit.py
    python3 master-plan/scripts/plan-audit.py --strict
"""

from __future__ import annotations

import argparse
import re
import sys
from datetime import datetime
from pathlib import Path

import planlib

UTC_RE = re.compile(r"^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z$")


def resolve_evidence(path_value: str) -> Path:
    path = Path(path_value)
    if path.is_absolute():
        return path
    return (planlib.BASE_DIR / path).resolve()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--strict",
        action="store_true",
        help="Treat warnings (for example TODO steps with TBD owners) as errors.",
    )
    parser.add_argument(
        "--verbose",
        action="store_true",
        help="Print every warning instead of a bounded sample.",
    )
    args = parser.parse_args()

    errors: list[str] = []
    warnings: list[str] = []

    try:
        phases = planlib.parse_plan()
        steps = planlib.all_steps(phases)
    except (OSError, ValueError) as exc:
        print(f"ERROR: cannot parse PLAN.md: {exc}", file=sys.stderr)
        return 1

    substeps = sum(len(re.findall(r"\b[a-z]\)", step.step)) for step in steps)
    total_units = len(steps) + substeps
    if total_units >= 1000:
        errors.append(
            f"plan has {total_units} total units "
            f"({len(steps)} steps + {substeps} substeps); must stay under 1,000"
        )

    if not planlib.TRACKER_PATH.exists():
        errors.append("TRACKER.csv is missing; run scripts/sync-records.py")
        tracker: dict[str, dict[str, str]] = {}
    else:
        tracker = planlib.load_tracker()

    plan_ids = {step.id for step in steps}
    tracker_ids = set(tracker)
    for missing in sorted(plan_ids - tracker_ids):
        errors.append(f"{missing}: missing from TRACKER.csv")
    for extra in sorted(tracker_ids - plan_ids):
        warnings.append(f"{extra}: in TRACKER.csv but not in PLAN.md")

    for phase in phases:
        record = planlib.RECORDS_DIR / f"phase-{phase.num:02d}-{phase.slug}.md"
        if not record.exists():
            warnings.append(f"phase record missing: {record.name}")

    for step in steps:
        row = tracker.get(step.id)
        if row is None:
            continue
        status = (row.get("status") or "").strip().upper()
        owner = (row.get("owner") or "").strip()
        evidence = (row.get("evidence_path") or "").strip()
        completed = (row.get("completed_utc") or "").strip()
        notes = (row.get("notes") or "").strip()

        if status not in planlib.VALID_STATUSES:
            errors.append(f"{step.id}: invalid status {status!r}")
            continue
        if not (row.get("test") or "").strip():
            errors.append(f"{step.id}: tracker row has no completion test")

        dependency = (row.get("depends_on") or "").strip()
        if not dependency:
            errors.append(f"{step.id}: no dependency declared")
        elif dependency == step.id:
            errors.append(f"{step.id}: cannot depend on itself")
        elif dependency != "none" and dependency not in plan_ids:
            errors.append(f"{step.id}: unknown dependency {dependency!r}")

        if not owner or owner.upper() == "TBD":
            if status == "TODO":
                warnings.append(f"{step.id}: no owner assigned yet")
            else:
                errors.append(f"{step.id}: status {status} requires a real owner")

        if status in {"BLOCKED", "DEFERRED", "FAILED"} and not notes:
            errors.append(f"{step.id}: status {status} requires notes")

        if status == "DONE":
            if not evidence:
                errors.append(f"{step.id}: DONE requires evidence_path")
            else:
                evidence_path = resolve_evidence(evidence)
                if not evidence_path.exists():
                    errors.append(
                        f"{step.id}: evidence file does not exist: {evidence}"
                    )
                elif evidence_path.stat().st_size == 0:
                    errors.append(
                        f"{step.id}: evidence file is empty: {evidence}"
                    )
            if not completed:
                errors.append(f"{step.id}: DONE requires completed_utc")
            elif not UTC_RE.match(completed):
                errors.append(
                    f"{step.id}: completed_utc must be UTC like "
                    "2026-11-30T12:00:00Z"
                )
            else:
                try:
                    datetime.strptime(completed, "%Y-%m-%dT%H:%M:%SZ")
                except ValueError:
                    errors.append(
                        f"{step.id}: completed_utc is not a real timestamp"
                    )

    print(
        f"Audited {len(phases)} phases, {len(steps)} steps + "
        f"{substeps} substeps = {total_units} units, "
        f"{len(tracker)} tracker rows."
    )
    shown = warnings if args.verbose else warnings[:10]
    for warning in shown:
        print(f"WARNING: {warning}")
    if len(warnings) > len(shown):
        print(
            f"WARNING: ... {len(warnings) - len(shown)} more; "
            "rerun with --verbose to list all."
        )
    for error in errors:
        print(f"ERROR: {error}")

    if errors or (args.strict and warnings):
        print(
            f"FAILED: {len(errors)} error(s), {len(warnings)} warning(s).",
            file=sys.stderr,
        )
        return 1

    print(f"OK: 0 errors, {len(warnings)} warning(s).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
