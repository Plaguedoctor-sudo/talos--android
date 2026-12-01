# Phase 18 — Update system

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P18
**Gate:** a signed update can be delivered, verified, applied, and rolled back without bricking the device.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P18.1 | OTA architecture. a) A/B. b) Recovery. c) Delta. | Update on device; rollback; power-loss test. `[HW]` | BLOCKED | operator | records/evidence/P18.1-20261201T064330Z.log |
| [ ] | P18.2 | Signed metadata and verification. | Tampered update rejected; key rotation tested. `[HW]` | BLOCKED | operator | records/evidence/P18.2-20261201T064330Z.log |
| [ ] | P18.3 | Delta updates and bandwidth. | 10 updates; size and time measured; no corruption. `[HW]` | BLOCKED | operator | records/evidence/P18.3-20261201T064330Z.log |
| [ ] | P18.4 | Rollback protection and anti-downgrade. | Downgrade rejected; rollback index verified. `[HW]` | BLOCKED | operator | records/evidence/P18.4-20261201T064330Z.log |
| [ ] | P18.5 | Staged rollout without telemetry. | Canary rollout; opt-in crash reports; no tracking. `[HW]` | BLOCKED | operator | records/evidence/P18.5-20261201T064330Z.log |
| [ ] | P18.6 | Update server and mirrors. | Availability; consistency; TLS; no user logging. `[EXT]` | BLOCKED | operator | records/evidence/P18.6-20261201T064330Z.log |
| [ ] | P18.7 | End-of-life policy. | EOL notice; final signed update; archive preserved. `[ART]` | BLOCKED | operator | records/evidence/P18.7-20261201T064330Z.log |
| [ ] | P18.8 | Emergency security updates. | 72-hour patch drill; signed; tested; published. `[ART]` | BLOCKED | operator | records/evidence/P18.8-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
