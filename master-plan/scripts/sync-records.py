#!/usr/bin/env python3
"""Regenerate TRACKER.csv and per-phase checklists from PLAN.md.

SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

Usage:
    python3 master-plan/scripts/sync-records.py
    python3 master-plan/scripts/sync-records.py --check
"""

from __future__ import annotations

import argparse
import sys

import planlib


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="Validate PLAN.md and existing tracker without writing files.",
    )
    args = parser.parse_args()

    phases = planlib.parse_plan()
    steps = planlib.all_steps(phases)
    existing = planlib.load_tracker()
    rows = planlib.merge_rows(steps, existing)

    missing = sorted(set(existing) - {step.id for step in steps})
    if missing:
        print(
            "WARNING: tracker contains steps no longer in PLAN.md: "
            + ", ".join(missing),
            file=sys.stderr,
        )

    if args.check:
        if not planlib.TRACKER_PATH.exists():
            print("ERROR: TRACKER.csv missing; run sync-records.py", file=sys.stderr)
            return 1
        print(
            f"OK: {len(phases)} phases, {len(steps)} steps, tracker present. "
            "No files written (--check)."
        )
        return 0

    planlib.write_tracker(rows)
    records = planlib.write_phase_records(phases, rows)
    print(
        f"Wrote {planlib.TRACKER_PATH.relative_to(planlib.BASE_DIR.parent)} "
        f"and {len(records)} phase records under "
        f"{planlib.RECORDS_DIR.relative_to(planlib.BASE_DIR.parent)}/"
    )
    print(f"Plan: {len(phases)} phases, {len(steps)} steps.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
