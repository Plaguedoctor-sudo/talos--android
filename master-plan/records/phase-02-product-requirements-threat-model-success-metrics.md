# Phase 2 — Product requirements, threat model, success metrics

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P02
**Gate:** threat model and requirements are testable; v0.1 scope is small enough to finish.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P2.1 | Define the primary user and jobs-to-be-done. a) 10 interviews. b) Persona. c) Acceptance criteria. | PRD approved; interview notes stored; acceptance criteria measurable. `[ART]` | BLOCKED | operator | records/evidence/P2.1-20261201T064330Z.log |
| [ ] | P2.2 | Define v0.1 scope and non-goals. a) One device. b) Core phone functions. c) Explicit exclusions. | Signed scope document; traceability matrix from requirements to tests. `[ART]` | BLOCKED | operator | records/evidence/P2.2-20261201T064330Z.log |
| [ ] | P2.3 | Threat model: STRIDE plus privacy harms. a) Assets. b) Adversaries. c) Trust boundaries. | External security review; every threat has mitigation and test. `[EXT]` | BLOCKED | operator | records/evidence/P2.3-20261201T064330Z.log |
| [ ] | P2.4 | Privacy principles and data-flow diagram. a) Data minimization. b) Local-first. c) No undeclared flows. | DPIA v1; data-flow diagram reviewed; no undeclared network flow. `[ART]` | BLOCKED | operator | records/evidence/P2.4-20261201T064330Z.log |
| [ ] | P2.5 | Security requirements. a) Secure boot. b) Encryption. c) Sandbox. d) Updates. e) Attestation. | Requirements-to-tests matrix; every requirement has an owner and test. `[ART]` | BLOCKED | operator | records/evidence/P2.5-20261201T064330Z.log |
| [ ] | P2.6 | Regulatory, emergency, and accessibility matrix. a) Per-country rules. b) E911/112. c) WCAG 2.2 AA. | Legal matrix approved; emergency-call test plan; accessibility audit plan. `[EXT]` | BLOCKED | operator | records/evidence/P2.6-20261201T064330Z.log |
| [ ] | P2.7 | Performance and battery budgets. a) Boot time. b) Idle RAM. c) Standby. | Budgets set: boot under 30 s, idle RAM under 500 MB, 24 h standby; measured on reference device. `[HW]` | BLOCKED | operator | records/evidence/P2.7-20261201T064330Z.log |
| [ ] | P2.8 | Release criteria and metrics. a) Go/no-go checklist. b) Dashboard. | Metrics dashboard exists; release checklist approved; every criterion has a test. `[ART]` | BLOCKED | operator | records/evidence/P2.8-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
