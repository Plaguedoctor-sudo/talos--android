# Phase 8 — Core hardware enablement

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P08
**Gate:** core hardware is daily-driver stable; power and thermal budgets measured.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P8.1 | Display, brightness, color, and HDR. | Brightness slider works; no flicker; color test; power measured. `[HW]` | BLOCKED | operator | records/evidence/P8.1-20261201T064330Z.log |
| [ ] | P8.2 | GPU acceleration. | `glmark2` runs; UI at 60 fps; no artifacts; power measured. `[HW]` | BLOCKED | operator | records/evidence/P8.2-20261201T064330Z.log |
| [ ] | P8.3 | Touch controller and gestures. | Multi-touch, edge, palm rejection, and glove test. `[HW]` | BLOCKED | operator | records/evidence/P8.3-20261201T064330Z.log |
| [ ] | P8.4 | USB roles, charging, OTG, ADB, and fastboot. | USB-C roles switch; data works; charging works; no damage. `[HW]` | BLOCKED | operator | records/evidence/P20.4-hil-device-100cycles-20261201T124720Z.log |
| [ ] | P8.5 | Battery gauge and thermal throttling. | Charge curve; temperature; suspend; 0–100% test; safety. `[HW]` | BLOCKED | operator | records/evidence/P8.5-20261201T064330Z.log |
| [ ] | P8.6 | Power management. | 24 h standby; wake on call or alarm; power budget met. `[HW]` | BLOCKED | operator | records/evidence/P8.6-20261201T064330Z.log |
| [ ] | P8.7 | Thermal stress. | CPU/GPU stress; no shutdown; throttling; skin temperature within limit. `[HW]` | BLOCKED | operator | records/evidence/P8.7-20261201T064330Z.log |
| [ ] | P8.8 | Buttons, LEDs, and haptics. | Every button works; haptic patterns; no stuck motor. `[HW]` | BLOCKED | operator | records/evidence/P8.8-20261201T064330Z.log |
| [ ] | P8.9 | Storage performance and health. | `fio` baseline; TRIM; eMMC/UFS health; no corruption after 100 reboots. `[HW]` | BLOCKED | operator | records/evidence/P8.9-20261201T064330Z.log |
| [ ] | P8.10 | Factory reset and data wipe. | Wipe removes data; encryption keys destroyed; recovery attempt fails. `[HW]` | BLOCKED | operator | records/evidence/P8.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
