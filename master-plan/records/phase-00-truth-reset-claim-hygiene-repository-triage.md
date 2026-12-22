# Phase 0 — Truth reset, claim hygiene, repository triage

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P00
**Gate:** no unqualified claims; failing tests fixed or quarantined; fake artifacts archived; architecture and boot guards active. No feature work before this gate.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [x] | P0.1 | Freeze current state. a) Tag `demo-0.1`. b) Move fake images and boot stubs to `legacy/demo/`. c) Add `STATUS.md` truth table. | `git tag demo-0.1`; `test -f STATUS.md`; `make release` fails without a boot gate. `[ART]` | DONE | opencode-agent | records/evidence/P0.1-20261201T063214Z.log |
| [x] | P0.2 | Remove or qualify every unsupported claim in README, ROADMAP, mobile README, and AI_CONTEXT. a) Add evidence links. b) Add claim checker. | `python scripts/check_claims.py` exits 0; `rg "100%|bare-metal|bootable|defense-grade"` returns only qualified statements. `[CI]` | DONE | opencode-agent | records/evidence/P0.2-20261201T063317Z.log |
| [x] | P0.3 | Classify all tests. a) Tag each as UNIT, MOCK, QEMU, HIL, or EXTERNAL. b) Remove mock tests from release gates. | `scripts/test-audit.py` prints counts and labels; `make check` runs only real unit and QEMU tests. `[CI]` | DONE | opencode-agent | records/evidence/P0.3-20261201T063330Z.log |
| [x] | P0.4 | Add architecture guard. | `scripts/check-arch.sh` fails on any x86-64 ELF in target artifacts; every shipped ELF is AArch64. `[CI]` | DONE | opencode-agent | records/evidence/P0.4-20261201T063518Z.log |
| [x] | P0.5 | Add bootability gate. a) Require serial log. b) Require screenshot. c) Require `boot-artifact.json`. | `scripts/check-boot.sh` marks the current demo image `UNBOOTABLE`; release is blocked. `[ART]` | DONE | opencode-agent | records/evidence/P0.5-20261201T063553Z.log |
| [x] | P0.6 | Fix or explicitly quarantine the failing Wi-Fi test. | `make check` exits 0; any skipped test has a signed known-failure entry with owner and expiry. `[CI]` | DONE | opencode-agent | records/evidence/P0.6-20261201T063706Z.log |
| [x] | P0.7 | Publish an honest current-state audit. | `docs/CURRENT-STATE.md` links commits, commands, hashes, and failures; a second person reproduces the findings. `[ART]` | DONE | opencode-agent | records/evidence/P0.7-20261201T063731Z.log |
| [x] | P0.8 | Create ADR process. a) Template. b) Decision log. c) Owner, status, and date required. | `docs/adr/0000-template.md`; `scripts/adr-check.py` exits 0. `[CI]` | DONE | opencode-agent | records/evidence/P0.8-20261201T063754Z.log |
| [x] | P0.9 | Create risk register and kill criteria. | `RISKS.md` lists the top 20 risks with owner, trigger, impact, and mitigation; plan audit passes. `[ART]` | DONE | opencode-agent | records/evidence/P0.9-20261201T063810Z.log |
| [x] | P0.10 | Add plan audit. a) Every step has an owner. b) Every step has a test. c) Every step has a dependency. | `scripts/plan-audit.py` exits 0 on this plan. `[CI]` | DONE | opencode-agent | records/evidence/P0.10-20261201T063855Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
