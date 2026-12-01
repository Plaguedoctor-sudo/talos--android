# Phase 17 — App store and distribution

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P17
**Gate:** users can install and update vetted apps without Google, and every app has a reproducible build or an explicit trust caveat.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P17.1 | Store policy and inclusion criteria. | Policy published; legal review; FOSS-only or clearly labeled non-free. `[ART]` | BLOCKED | operator | records/evidence/P17.1-20261201T064330Z.log |
| [ ] | P17.2 | F-Droid fork and index. | Index builds; signed; app install and update. `[HW]` | BLOCKED | operator | records/evidence/P17.2-20261201T064330Z.log |
| [ ] | P17.3 | Reproducible app builds. | Rebuild 20 apps; hash matches; deterministic build log. `[CI]` | BLOCKED | operator | records/evidence/P17.3-20261201T064330Z.log |
| [x] | P17.4 | Privacy scoring v2. | Scoring; trackers; permissions; explainability; false-positive test. `[CI]` | DONE | antigravity-agent | records/evidence/P17.4-20261201T103839Z.log |
| [x] | P17.5 | Malware scanning and manual review. | Malware samples detected; review process documented. `[CI]` | DONE | opencode-agent | records/evidence/P17.5-malware-scan-20261201T165356Z.log |
| [ ] | P17.6 | Signing and key custody. | 3-of-5 multisig; HSM or air-gap; rotation; revocation. `[ART]` | BLOCKED | operator | records/evidence/P17.6-20261201T064330Z.log |
| [ ] | P17.7 | Update metadata and anti-rollback. | Signed metadata; rollback rejected; freeze attack test. `[HW]` | BLOCKED | operator | records/evidence/P17.7-20261201T064330Z.log |
| [ ] | P17.8 | Mirrors and availability. | 3 mirrors; consistency; Tor access; failover test. `[EXT]` | BLOCKED | operator | records/evidence/P17.8-20261201T064330Z.log |
| [ ] | P17.9 | Developer onboarding and SDK. | Docs; sample app; CI; signing instructions; 5 external developers complete. `[ART]` | BLOCKED | operator | records/evidence/P17.9-20261201T064330Z.log |
| [ ] | P17.10 | Store audit. | External review of supply chain and policy; findings closed. `[EXT]` | BLOCKED | operator | records/evidence/P17.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
