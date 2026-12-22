# Phase 3 — Architecture decisions and baseline selection

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P03
**Gate:** architecture is decided in writing; no major component is still “to be invented”.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [x] | P3.1 | ADR-001: product architecture. a) Native Linux plus Android compatibility. b) Hardened AOSP. c) Both. | Decision matrix; spike results; ADR accepted by maintainers. `[ART]` | DONE | antigravity-agent | records/evidence/P3.1-20261201T105449Z.log |
| [ ] | P3.2 | ADR-002: base distribution. a) postmarketOS/Alpine. b) Droidian/Debian. c) AOSP. | Minimal image boots for each candidate; comparison report; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.2-20261201T064330Z.log |
| [ ] | P3.3 | ADR-003: init and system manager. a) systemd. b) OpenRC. c) Android init. | Service supervision prototype; boot log; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.3-20261201T064330Z.log |
| [ ] | P3.4 | ADR-004: compositor and UI stack. a) Phosh. b) Plasma Mobile. c) GNOME. | Touch shell demo on device; rotation and scaling verified; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.4-20261201T064330Z.log |
| [ ] | P3.5 | ADR-005: Android app strategy. a) Waydroid. b) Native only. c) Hybrid. | Waydroid boots on reference device; 20-app compatibility matrix; security review. `[HW]` | BLOCKED | operator | records/evidence/P3.5-20261201T064330Z.log |
| [ ] | P3.6 | ADR-006: security model. a) SELinux/AppArmor. b) seccomp. c) Flatpak/portals. | Sandbox prototype; escape test; threat-model mapping; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.6-20261201T064330Z.log |
| [ ] | P3.7 | ADR-007: update model. a) A/B. b) Delta. c) Rollback. | Update and rollback on device; power-loss test; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.7-20261201T064330Z.log |
| [ ] | P3.8 | ADR-008: attestation. a) RATS/TPM. b) No attestation. c) Hybrid. | Real TPM quote on reference device; verifier verdict; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.8-20261201T064330Z.log |
| [ ] | P3.9 | ADR-009: telephony stack. a) ModemManager. b) oFono. c) Custom. | Call, SMS, and data on reference device; VoLTE status documented; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.9-20261201T064330Z.log |
| [ ] | P3.10 | ADR-010: app distribution. a) F-Droid fork. b) Own store. c) Both. | Signed index; install and update on device; ADR accepted. `[HW]` | BLOCKED | operator | records/evidence/P3.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
