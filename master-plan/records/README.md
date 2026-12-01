# Completion-Test Records

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Generated phase checklists

`phase-XX-*.md` files are generated from `../PLAN.md` and `../TRACKER.csv` by:

```bash
python3 master-plan/scripts/sync-records.py
```

Do not edit the generated checklists by hand. Edit `../TRACKER.csv` for status,
owner, evidence path, and notes. Rerun the sync script to refresh the checklists.

## Evidence store

All raw logs, screenshots, serial captures, signed reports, and hashes go under
`evidence/`. Naming convention:

```text
<step-id>-<short-slug>-<UTC timestamp>.<ext>
```

Examples:

```text
P0.4-arch-guard-20261130T140000Z.log
P6.2-boot-serial-20261201T101500Z.log
P9.9-emergency-call-20270214T120000Z.pdf
```

## Required record for a `DONE` step

1. Raw log or report stored in `evidence/`.
2. SHA-256 of the evidence recorded in `../TRACKER.csv` notes or a companion record.
3. `completed_utc` set to a real UTC timestamp.
4. Owner set to a person or team, not `TBD`.
5. `python3 master-plan/scripts/plan-audit.py` exits `0`.

Use `../templates/step-record.md` for a detailed per-step record when the raw log
alone is not enough. Use `../templates/gate-review.md` at each phase gate.

## Baseline

The pre-Phase-0 baseline is recorded in `evidence/baseline-20261130.md` and its
two log files. It documents the current false ARM64, bootability, and 100% test
claims. Do not delete it: it is the proof of what was fixed.
