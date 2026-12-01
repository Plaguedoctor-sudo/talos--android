# Phase 14 — ARGUS trust spine

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P14
**Gate:** ARGUS is integrated and audited; no claim that it logs “every packet” unless proven.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P14.1 | Define ledger scope, schema, and privacy impact. | DPIA; no sensitive payloads; schema approved. `[ART]` | BLOCKED | operator | records/evidence/P14.1-20261201T064330Z.log |
| [ ] | P14.2 | Integrate with boot, auth, network, and updates. | Events recorded; no gaps; replay test. `[HW]` | BLOCKED | operator | records/evidence/P14.2-20261201T064330Z.log |
| [ ] | P14.3 | Measure performance. | Under 5% CPU; under 50 MB RAM; no battery regression. `[HW]` | BLOCKED | operator | records/evidence/P14.3-20261201T064330Z.log |
| [x] | P14.4 | Tamper-evidence verification. | Tamper test; verifier detects; independent check. `[CI]` | DONE | opencode-agent | records/evidence/P14.4-20261201T064305Z.log |
| [x] | P14.5 | Key and epoch rotation. | Forward secrecy; compromise test; rotation. `[CI]` | DONE | opencode-agent | records/evidence/P14.5-20261201T064305Z.log |
| [ ] | P14.6 | Privacy-preserving proofs. | No metadata leakage; audit. `[EXT]` | BLOCKED | operator | records/evidence/P14.6-20261201T064330Z.log |
| [x] | P14.7 | Export and third-party verifier. | Bundle exported; verifier passes; reproducible. `[CI]` | DONE | opencode-agent | records/evidence/P14.7-20261201T064305Z.log |
| [ ] | P14.8 | Incident response integration. | Anomaly alert; playbook; drill. `[HW]` | BLOCKED | operator | records/evidence/P14.8-20261201T064330Z.log |
| [ ] | P14.9 | Legal and compliance review. | DPIA; retention; lawful basis. `[EXT]` | BLOCKED | operator | records/evidence/P14.9-20261201T064330Z.log |
| [ ] | P14.10 | External audit of ARGUS. | Audit report; findings closed. `[EXT]` | BLOCKED | operator | records/evidence/P14.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
