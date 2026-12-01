# Master Plan Record System

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

This folder is the authoritative execution plan and completion-test record for the
TALOS / LibreMobile OS project. It exists so that no step can be called "done"
without a reproducible artifact.

## Contents

| Path | Purpose |
|---|---|
| `PLAN.md` | The 234-step master plan with 146 lettered substeps (380 total units), ordered phases, and completion tests. |
| `STATUS.md` | Current honest baseline: what is verified, what is demo/mock, what is false. |
| `TRACKER.csv` | One row per step: owner, status, evidence path, completion date, notes. |
| `RISKS.md` | Top risks with trigger conditions and kill criteria. |
| `DECISIONS.md` | Decision register and ADR index. |
| `records/phase-XX-*.md` | Per-phase checklists and evidence fields for each step. |
| `templates/step-record.md` | Template for a single completion-test record. |
| `templates/gate-review.md` | Template for a phase-gate review. |
| `scripts/sync-records.py` | Regenerates `TRACKER.csv` and per-phase record files from `PLAN.md`. |
| `scripts/plan-audit.py` | Validates that every step has a test, owner, status, and evidence when done. |

## Completion rules

A step is `DONE` only when all of the following exist:

1. The exact command or hardware procedure from the plan's test column was run.
2. The raw output/log is stored under `records/evidence/` and referenced in `TRACKER.csv`.
3. The output hash or signed report is recorded.
4. A second person, or an automated verifier, reproduced the result where feasible.
5. `python master-plan/scripts/plan-audit.py` exits `0`.

Allowed statuses:

- `TODO` — not started.
- `IN_PROGRESS` — actively being worked.
- `BLOCKED` — cannot proceed; `notes` must name the blocker and owner.
- `DONE` — test artifact exists and is linked.
- `DEFERRED` — intentionally postponed; requires a signed decision.
- `FAILED` — test ran and failed; requires a remediation step.

Mock output, commit messages, screenshots of terminal text without a stored log,
and "it works on my machine" do not count.

## Daily workflow

```bash
# 1. Regenerate checklists/tracker after editing PLAN.md
python3 master-plan/scripts/sync-records.py

# 2. Run a step's test, save output
mkdir -p master-plan/records/evidence
./the-test-command 2>&1 | tee master-plan/records/evidence/P0.4-$(date -u +%Y%m%dT%H%M%SZ).log

# 3. Record the result in TRACKER.csv and the phase record
#    (status, owner, evidence_path, completed_utc, notes)

# 4. Validate the plan and records
python3 master-plan/scripts/plan-audit.py
```

## Non-negotiable honesty

- Do not change a test to make a failing implementation pass. Fix the gate or fix the code.
- Do not count a mock test as hardware proof.
- Do not claim ARM64, bootable, reproducible, secure, or private without the linked artifact.
- Do not ship PIF/Play Integrity spoofing in a production image.
- Do not call the project an "Android successor" until the v1.0 gate passes.
