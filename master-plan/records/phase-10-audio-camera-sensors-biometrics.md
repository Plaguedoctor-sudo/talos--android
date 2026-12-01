# Phase 10 — Audio, camera, sensors, biometrics

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P10
**Gate:** multimedia and sensors are usable; privacy indicators are real, not simulated.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P10.1 | Audio playback and capture. | Speaker, headphones, mic, and call audio; no echo. `[HW]` | BLOCKED | operator | records/evidence/P10.1-20261201T064330Z.log |
| [ ] | P10.2 | Audio routing and policy. | Headset detection; BT audio; VoIP; volume. `[HW]` | BLOCKED | operator | records/evidence/P10.2-20261201T064330Z.log |
| [ ] | P10.3 | Camera capture. | Photo/video; focus; exposure; 4K; no green frames. `[HW]` | BLOCKED | operator | records/evidence/P10.3-20261201T064330Z.log |
| [ ] | P10.4 | Camera privacy. | LED indicator; hardware kill; permission denial; audit log. `[HW]` | BLOCKED | operator | records/evidence/P10.4-20261201T064330Z.log |
| [ ] | P10.5 | Sensors: accelerometer, gyro, magnetometer, ALS, and proximity. | Readings; auto-rotate; screen-off on call; compass. `[HW]` | BLOCKED | operator | records/evidence/device-probe-20261201T131623Z.log |
| [ ] | P10.6 | Sensor privacy. | No background access; synthetic data only when allowed; audit. `[HW]` | BLOCKED | operator | records/evidence/P10.6-20261201T064330Z.log |
| [ ] | P10.7 | Haptics and vibration. | Patterns; intensity; no stuck. `[HW]` | BLOCKED | operator | records/evidence/P10.7-20261201T064330Z.log |
| [ ] | P10.8 | Fingerprint and face biometrics. | Enroll; unlock; spoof test; fallback; secure storage. `[HW]` | BLOCKED | operator | records/evidence/P10.8-20261201T064330Z.log |
| [ ] | P10.9 | Biometric data protection. | No raw biometrics; TEE/secure element; revocation. `[HW]` | BLOCKED | operator | records/evidence/P10.9-20261201T064330Z.log |
| [ ] | P10.10 | Audio and camera latency and power. | Audio under 100 ms; camera under 1 s; power measured. `[HW]` | BLOCKED | operator | records/evidence/P10.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
