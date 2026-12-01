# Phase 16 — Android app compatibility

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P16
**Gate:** Android compatibility is honest and isolated. If an app requires proprietary attestation, it fails; you do not lie to it.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P16.1 | Strategy ADR: Waydroid vs native vs both. | Prototype; compatibility matrix; ADR accepted. `[ART]` | BLOCKED | operator | records/evidence/P16.1-20261201T064330Z.log |
| [ ] | P16.2 | Waydroid bring-up. | Container boots; install APK; run 20 apps. `[HW]` | BLOCKED | operator | records/evidence/P16.2-20261201T064330Z.log |
| [ ] | P16.3 | Binder, gralloc, audio, and camera integration. | Graphics, camera, audio, and sensors work; no crash. `[HW]` | BLOCKED | operator | records/evidence/P16.3-20261201T064330Z.log |
| [ ] | P16.4 | GPU acceleration and video decode. | 60 fps UI; video; games; power measured. `[HW]` | BLOCKED | operator | records/evidence/P16.4-20261201T064330Z.log |
| [ ] | P16.5 | Network isolation for Android apps. | Per-app firewall; no host access; DNS; leak test. `[HW]` | BLOCKED | operator | records/evidence/P16.5-20261201T064330Z.log |
| [ ] | P16.6 | File sharing and intents. | Share files; open links; permissions; no escape. `[HW]` | BLOCKED | operator | records/evidence/P16.6-20261201T064330Z.log |
| [ ] | P16.7 | Container hardening. | Escape test; seccomp; SELinux; no root. `[HW]` | BLOCKED | operator | records/evidence/P16.7-20261201T064330Z.log |
| [x] | P16.8 | Remove PIF/Play Integrity spoofing from production. | `rg pif` finds no production path; apps fail honestly with user warning. `[CI]` | DONE | antigravity-agent | records/evidence/P16.8-20261201T103839Z.log |
| [ ] | P16.9 | Open attestation alternative. | RATS verifier; app integration; no spoofing. `[HW]` | BLOCKED | operator | records/evidence/P16.9-20261201T064330Z.log |
| [ ] | P16.10 | Compatibility and performance suite. | Top 100 apps; pass/fail; overhead; battery. `[HW]` | BLOCKED | operator | records/evidence/P16.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
