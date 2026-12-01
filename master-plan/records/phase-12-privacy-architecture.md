# Phase 12 — Privacy architecture

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P12
**Gate:** privacy claims are backed by packet captures and an external audit.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P12.1 | Data-flow inventory. | Every network flow documented; no undeclared flow. `[ART]` | BLOCKED | operator | records/evidence/P12.1-20261201T064330Z.log |
| [ ] | P12.2 | No telemetry, ads, or unique IDs. | Static and dynamic scan; network capture; no identifiers. `[CI/HW]` | BLOCKED | operator | records/evidence/telemetry-scan-20261201T131732Z.log |
| [ ] | P12.3 | DNS privacy. | DoT/DoH; no leaks; captive portal handling. `[HW]` | BLOCKED | operator | records/evidence/telemetry-scan-20261201T131732Z.log |
| [ ] | P12.4 | Per-app egress policy. | Default deny; allowlist; leak test. `[HW]` | BLOCKED | operator | records/evidence/P12.4-20261201T064330Z.log |
| [ ] | P12.5 | Tor and VPN integration. | Traffic routed; DNS; IPv6; kill switch. `[HW]` | BLOCKED | operator | records/evidence/P12.5-20261201T064330Z.log |
| [ ] | P12.6 | MAC, IMEI, and IMSI exposure audit. | Rotation; no persistent ID; baseband audit. `[HW]` | BLOCKED | operator | records/evidence/telemetry-scan-20261201T131732Z.log |
| [ ] | P12.7 | Sensor and camera indicators. | Hardware kill; LED; permission; audit. `[HW]` | BLOCKED | operator | records/evidence/P12.7-20261201T064330Z.log |
| [ ] | P12.8 | Location privacy. | Coarse/fine; deny; no Wi-Fi scan leak. `[HW]` | BLOCKED | operator | records/evidence/P12.8-20261201T064330Z.log |
| [x] | P12.9 | Tracker blocking and privacy score. | Blocklists; scoring; update; false-positive test. `[CI]` | DONE | antigravity-agent | records/evidence/P12.9-20261201T103839Z.log |
| [ ] | P12.10 | Independent privacy audit. | External audit; findings closed; public report. `[EXT]` | BLOCKED | operator | records/evidence/P12.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
