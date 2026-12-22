#!/usr/bin/env python3
"""Shared parser and helpers for the master plan record system.

SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
"""

from __future__ import annotations

import csv
import re
from dataclasses import dataclass, field
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
PLAN_PATH = BASE_DIR / "PLAN.md"
TRACKER_PATH = BASE_DIR / "TRACKER.csv"
RECORDS_DIR = BASE_DIR / "records"

PHASE_RE = re.compile(
    r"^###\s+Phase\s+(?P<num>\d+)\s+[—\-]\s+(?P<title>.*?)\s+\(P\d+\.\d+[–\-]P\d+\.\d+\)\s*$"
)
ROW_RE = re.compile(
    r"^\|\s*(?P<id>P\d+\.\d+)\s*\|\s*(?P<step>.*?)\s*\|\s*(?P<test>.*?)\s*\|\s*$"
)
GATE_RE = re.compile(r"^\*\*Phase\s+(?P<num>\d+)\s+gate:\*\*\s*(?P<gate>.*)$")

TRACKER_FIELDS = [
    "id",
    "phase",
    "phase_title",
    "step",
    "test",
    "status",
    "owner",
    "evidence_path",
    "completed_utc",
    "notes",
    "depends_on",
]

VALID_STATUSES = {
    "TODO",
    "IN_PROGRESS",
    "BLOCKED",
    "DONE",
    "DEFERRED",
    "FAILED",
}


@dataclass
class Step:
    id: str
    phase: int
    phase_title: str
    step: str
    test: str

    @property
    def major(self) -> int:
        return int(self.id.split(".")[0][1:])

    @property
    def minor(self) -> int:
        return int(self.id.split(".")[1])


@dataclass
class Phase:
    num: int
    title: str
    steps: list[Step] = field(default_factory=list)
    gate: str = ""

    @property
    def key(self) -> str:
        return f"{self.num:02d}"

    @property
    def slug(self) -> str:
        lowered = self.title.lower()
        slug = re.sub(r"[^a-z0-9]+", "-", lowered).strip("-")
        return slug[:60] or f"phase-{self.key}"


def parse_plan(path: Path = PLAN_PATH) -> list[Phase]:
    """Parse phase headings, step rows, and gate notes from PLAN.md."""
    text = path.read_text(encoding="utf-8")
    phases: dict[int, Phase] = {}
    current: Phase | None = None

    for line in text.splitlines():
        heading = PHASE_RE.match(line)
        if heading:
            num = int(heading.group("num"))
            current = Phase(num=num, title=heading.group("title").strip())
            phases[num] = current
            continue

        gate = GATE_RE.match(line.strip())
        if gate and current is not None and int(gate.group("num")) == current.num:
            current.gate = gate.group("gate").strip()
            continue

        row = ROW_RE.match(line.strip())
        if row and current is not None:
            step_id = row.group("id")
            step = Step(
                id=step_id,
                phase=current.num,
                phase_title=current.title,
                step=row.group("step").strip(),
                test=row.group("test").strip(),
            )
            current.steps.append(step)

    ordered = [phases[num] for num in sorted(phases)]
    seen: set[str] = set()
    for phase in ordered:
        for step in phase.steps:
            if step.id in seen:
                raise ValueError(f"duplicate step id in PLAN.md: {step.id}")
            seen.add(step.id)
            if not step.test:
                raise ValueError(f"step has no completion test: {step.id}")
    if not seen:
        raise ValueError(f"no steps parsed from {path}")
    return ordered


def all_steps(phases: list[Phase]) -> list[Step]:
    return [step for phase in phases for step in phase.steps]


def load_tracker(path: Path = TRACKER_PATH) -> dict[str, dict[str, str]]:
    if not path.exists():
        return {}
    with path.open(newline="", encoding="utf-8") as handle:
        reader = csv.DictReader(handle)
        return {row["id"]: row for row in reader if row.get("id")}


def default_row(step: Step) -> dict[str, str]:
    return {
        "id": step.id,
        "phase": str(step.phase),
        "phase_title": step.phase_title,
        "step": step.step,
        "test": step.test,
        "status": "TODO",
        "owner": "TBD",
        "evidence_path": "",
        "completed_utc": "",
        "notes": "",
        "depends_on": "",
    }


def merge_rows(
    steps: list[Step], existing: dict[str, dict[str, str]]
) -> list[dict[str, str]]:
    rows: list[dict[str, str]] = []
    for step in steps:
        row = default_row(step)
        if step.id in existing:
            for key in TRACKER_FIELDS:
                if key in existing[step.id] and existing[step.id][key] != "":
                    row[key] = existing[step.id][key]
            # Plan content is authoritative for these fields.
            row["phase"] = str(step.phase)
            row["phase_title"] = step.phase_title
            row["step"] = step.step
            row["test"] = step.test
        rows.append(row)
    return rows


def write_tracker(rows: list[dict[str, str]], path: Path = TRACKER_PATH) -> None:
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=TRACKER_FIELDS)
        writer.writeheader()
        writer.writerows(rows)


def status_checkbox(status: str) -> str:
    return "x" if status == "DONE" else " "


def phase_record_text(phase: Phase, rows_by_id: dict[str, dict[str, str]]) -> str:
    lines: list[str] = [
        f"# Phase {phase.num} — {phase.title}",
        "",
        "<!--",
        "SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors",
        "SPDX-License-Identifier: GPL-3.0-or-later",
        "",
        "GENERATED FILE. Do not edit checkboxes or status here.",
        "Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.",
        "Detailed evidence goes in evidence/ and is linked from the tracker.",
        "-->",
        "",
        f"**Phase key:** P{phase.key}",
        f"**Gate:** {phase.gate or 'Gate text missing from PLAN.md'}",
        "",
        "## Steps",
        "",
        "| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |",
        "|---|---|---|---|---|---|---|",
    ]
    for step in phase.steps:
        row = rows_by_id.get(step.id, default_row(step))
        evidence = row.get("evidence_path", "") or "—"
        owner = row.get("owner", "") or "TBD"
        status = row.get("status", "TODO") or "TODO"
        lines.append(
            f"| [{status_checkbox(status)}] | {step.id} | {step.step} | "
            f"{step.test} | {status} | {owner} | {evidence} |"
        )
    lines.extend(
        [
            "",
            "## Phase gate review",
            "",
            "Complete `../templates/gate-review.md` and store the signed review in",
            "`../records/evidence/` before proceeding to the next phase.",
            "",
        ]
    )
    return "\n".join(lines)


def write_phase_records(
    phases: list[Phase], rows: list[dict[str, str]], records_dir: Path = RECORDS_DIR
) -> list[Path]:
    records_dir.mkdir(parents=True, exist_ok=True)
    rows_by_id = {row["id"]: row for row in rows}
    written: list[Path] = []
    for phase in phases:
        path = records_dir / f"phase-{phase.num:02d}-{phase.slug}.md"
        path.write_text(phase_record_text(phase, rows_by_id), encoding="utf-8")
        written.append(path)
    return written
