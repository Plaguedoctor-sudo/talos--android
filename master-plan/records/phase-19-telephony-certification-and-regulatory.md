# Phase 19 — Telephony certification and regulatory

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P19
**Gate:** the device can legally be sold or distributed in the target market, including emergency calling. If not, it is not a phone product.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P19.1 | Carrier certification plan. | Lab entry; test cases; carrier contacts. `[EXT]` | BLOCKED | operator | records/evidence/P19.1-20261201T064330Z.log |
| [ ] | P19.2 | Emergency calling (911/112). | Coordinated PSAP test; location; fallback; logs. `[EXT]` | BLOCKED | operator | records/evidence/P19.2-20261201T064330Z.log |
| [ ] | P19.3 | VoLTE and VoWiFi certification. | Carrier IMS registration; handover; E911; logs. `[EXT]` | BLOCKED | operator | records/evidence/P19.3-20261201T064330Z.log |
| [ ] | P19.4 | Radio, EMC, and SAR certification. | Lab reports; CE/FCC equivalents; no unresolved failure. `[EXT]` | BLOCKED | operator | records/evidence/P19.4-20261201T064330Z.log |
| [ ] | P19.5 | Battery and charging safety certification. | UN38.3; IEC 62368; thermal report. `[EXT]` | BLOCKED | operator | records/evidence/P19.5-20261201T064330Z.log |
| [ ] | P19.6 | Accessibility compliance. | EAA/ADA review; screen reader; hearing aid; motor access. `[EXT]` | BLOCKED | operator | records/evidence/P19.6-20261201T064330Z.log |
| [ ] | P19.7 | Privacy and regulatory compliance. | DPIA; GDPR/CCPA review; data-subject rights process. `[EXT]` | BLOCKED | operator | records/evidence/P19.7-20261201T064330Z.log |
| [ ] | P19.8 | Warranty and support. | RMA process; spare parts; public repair guides. `[ART]` | BLOCKED | operator | records/evidence/P19.8-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
