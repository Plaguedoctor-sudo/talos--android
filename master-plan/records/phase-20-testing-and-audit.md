# Phase 20 — Testing and audit

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P20
**Gate:** external audit and hardware soak pass; no release with open critical findings.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P20.1 | Test strategy and pyramid. | Test plan; coverage targets; owners. `[ART]` | BLOCKED | operator | records/evidence/P5.9-ci-matrix-20261201T131652Z.log |
| [x] | P20.2 | Unit tests on real code. | Critical coverage above 70%; mutation testing report. `[CI]` | DONE | opencode-agent | records/evidence/P20.2-full-mutation-20261201T130426Z.log |
| [x] | P20.3 | QEMU integration tests. | Boot, services, network, and storage tests pass. `[CI]` | DONE | opencode-agent | records/evidence/P20.3-qemu-os-20261201T120417Z.log |
| [x] | P20.4 | Hardware-in-the-loop tests. | Real device; automated; 100 cycles. `[HW]` | DONE | opencode-agent | records/evidence/P20.4-hil-device-100cycles-20261201T124720Z.log |
| [ ] | P20.5 | End-to-end user journeys. | Calls, SMS, photos, updates, and recovery pass. `[HW]` | BLOCKED | operator | records/evidence/P20.5-20261201T064330Z.log |
| [ ] | P20.6 | Fuzzing with coverage guidance. | 24 hours per target; no crashes; coverage report. `[CI]` | BLOCKED | operator | records/evidence/P20.6-fuzz-coverage-20261201T133010Z.log |
| [ ] | P20.7 | Static analysis and code review. | clang-tidy and Coverity; zero critical findings. `[CI]` | BLOCKED | operator | records/evidence/P20.7-20261201T064330Z.log |
| [x] | P20.8 | Dependency and supply-chain scanning. | SBOM; CVE scan; no critical unpatched issue. `[CI]` | DONE | antigravity-agent | records/evidence/P20.8-20261201T114445Z.log |
| [ ] | P20.9 | Penetration testing. | External pen test; findings closed. `[EXT]` | BLOCKED | operator | records/evidence/P20.9-20261201T064330Z.log |
| [ ] | P20.10 | Privacy audit. | External audit; no undeclared flows. `[EXT]` | BLOCKED | operator | records/evidence/P20.10-20261201T064330Z.log |
| [ ] | P20.11 | Cryptography review. | External review; no custom crypto. `[EXT]` | BLOCKED | operator | records/evidence/P20.11-20261201T064330Z.log |
| [ ] | P20.12 | Soak and reliability testing. | 7-day soak; no leak; no crash; battery stable. `[HW]` | BLOCKED | operator | records/evidence/P20.12-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
