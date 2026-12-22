# Phase 7 — Minimal bootable userspace

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P07
**Gate:** the device boots to a usable touch shell and survives an 8-hour smoke test.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P7.1 | Init and service supervision. | PID 1 correct; no failed units; boot log archived. `[HW]` | BLOCKED | operator | records/evidence/P7.1-20261201T064330Z.log |
| [ ] | P7.2 | Console and DRM output. | Text console works; DRM modeset works; no corruption. `[HW]` | BLOCKED | operator | records/evidence/P7.2-20261201T064330Z.log |
| [ ] | P7.3 | Wayland compositor. a) Phosh/Plasma/GNOME. b) Touch. c) Rotation. | Touch shell launches; app opens; screenshot captured. `[HW]` | BLOCKED | operator | records/evidence/P7.3-20261201T064330Z.log |
| [ ] | P7.4 | Input: touchscreen, buttons, keyboard, stylus. | libinput recognizes devices; gestures work; OSK appears. `[HW]` | BLOCKED | operator | records/evidence/P7.4-20261201T064330Z.log |
| [ ] | P7.5 | Storage and encryption. | Reboot persistence; encrypted `/data`; `fsck` clean. `[HW]` | BLOCKED | operator | records/evidence/P7.5-20261201T064330Z.log |
| [ ] | P7.6 | Networking basics. | DHCP, DNS, and ping work; no unexpected egress. `[HW]` | BLOCKED | operator | records/evidence/P7.6-20261201T064330Z.log |
| [ ] | P7.7 | Package manager. | Install, remove, and update; dependency resolution; offline mode. `[HW]` | BLOCKED | operator | records/evidence/P7.7-20261201T064330Z.log |
| [ ] | P7.8 | User account, login, and lock screen. | Create user; login; lock/unlock; wrong password rejected. `[HW]` | BLOCKED | operator | records/evidence/P7.8-20261201T064330Z.log |
| [ ] | P7.9 | Time, locale, timezone, and NTP. | Time sync; RTC fallback; locale applied. `[HW]` | BLOCKED | operator | records/evidence/P7.9-20261201T064330Z.log |
| [ ] | P7.10 | First-boot wizard and minimal apps: launcher, settings, files, terminal. | Fresh flash reaches usable home; 8-hour smoke test with no crash. `[HW]` | BLOCKED | operator | records/evidence/P7.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
