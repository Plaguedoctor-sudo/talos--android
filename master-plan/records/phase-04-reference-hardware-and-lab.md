# Phase 4 — Reference hardware and lab

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P04
**Gate:** two devices recoverable; kernel source available; blob licenses reviewed; no support claim without evidence.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P4.1 | Select two reference devices: one mainline-friendly, one Treble/Halium. | Devices purchased; bootloader unlock confirmed; matrix entries created. `[HW]` | BLOCKED | operator | records/evidence/device-probe-20261201T131623Z.log |
| [ ] | P4.2 | Build hardware lab. a) Serial console. b) Remote power. c) Isolated network. d) RF shield. | Lab inventory; remote console and power work; test runbook. `[HW]` | BLOCKED | operator | records/evidence/device-probe-20261201T131623Z.log |
| [ ] | P4.3 | Recovery and unbrick procedure. a) EDL/fastboot. b) Recovery image. c) Stock restore. | Each device bricked and recovered 3 times; procedure documented. `[HW]` | BLOCKED | operator | records/evidence/device-probe-20261201T131623Z.log |
| [ ] | P4.4 | Vendor blob inventory and licenses. a) Source. b) License. c) Hash. d) Redistribution rights. | Per-device blob list; legal review; no unlicensed redistribution. `[EXT]` | BLOCKED | operator | records/evidence/P4.4-20261201T064330Z.log |
| [ ] | P4.5 | Firmware update strategy. a) Modem. b) Wi-Fi/BT. c) GPU. d) TEE. | Versions pinned; update and rollback procedure; CVE tracking. `[HW]` | BLOCKED | operator | records/evidence/P4.5-20261201T064330Z.log |
| [x] | P4.6 | Kernel source and device tree availability. | Kernel builds from source; DTB generated; modules load; reproducible build. `[CI]` | DONE | opencode-agent | records/evidence/P4.6-kernel-source-build-20261201T165040Z.log |
| [ ] | P4.7 | Test fixtures. a) SIM cards. b) Wi-Fi AP. c) BT devices. d) GPS simulator. e) Camera chart. | Fixtures calibrated; automated scripts run; results stored. `[HW]` | BLOCKED | operator | records/evidence/P4.7-20261201T064330Z.log |
| [x] | P4.8 | Honest support tiers per device. | `HARDWARE.md` lists PASS/FAIL/UNTESTED for boot, calls, SMS, data, Wi-Fi, BT, camera, audio, suspend, encryption, and verified boot; each has evidence. `[ART]` | DONE | opencode-agent | records/evidence/P4.8-support-tiers-20261201T125146Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
