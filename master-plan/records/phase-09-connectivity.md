# Phase 9 — Connectivity

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P09
**Gate:** calls, SMS, data, Wi-Fi, and Bluetooth work on the reference device. If VoLTE is not certified, say so; do not claim it.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P9.1 | Wi-Fi station: WPA2/WPA3, hidden, enterprise. | Connect to 10 APs; WPA3 and EAP tested; reconnect works. `[HW]` | BLOCKED | operator | records/evidence/P9.1-20261201T064330Z.log |
| [ ] | P9.2 | Wi-Fi MAC randomization. | MAC changes per network; no persistent identifier leak. `[HW]` | BLOCKED | operator | records/evidence/P9.2-20261201T064330Z.log |
| [ ] | P9.3 | Wi-Fi hotspot and tethering. | AP mode; DHCP; NAT; client isolation; IPv6. `[HW]` | BLOCKED | operator | records/evidence/P9.3-20261201T064330Z.log |
| [ ] | P9.4 | Bluetooth: pairing, audio, and HID. | 10 devices; A2DP/HFP; reconnect; power measurement. `[HW]` | BLOCKED | operator | records/evidence/P9.4-20261201T064330Z.log |
| [ ] | P9.5 | BLE privacy and MAC rotation. | Address rotation; scanner cannot track; test report. `[HW]` | BLOCKED | operator | records/evidence/P9.5-20261201T064330Z.log |
| [ ] | P9.6 | Modem bring-up. | Modem detected; SIM read; signal; operator; data. `[HW]` | BLOCKED | operator | records/evidence/device-probe-20261201T131623Z.log |
| [ ] | P9.7 | Cellular data, APN, IPv4/IPv6, and roaming. | 3 carriers; speed; roaming; captive portal. `[HW]` | BLOCKED | operator | records/evidence/P9.7-20261201T064330Z.log |
| [ ] | P9.8 | SMS and MMS. | 100 SMS; MMS; group; Unicode; storage. `[HW]` | BLOCKED | operator | records/evidence/P9.8-20261201T064330Z.log |
| [ ] | P9.9 | Voice calls: CS fallback, VoLTE, and VoWiFi. | 100 calls; audio; handover; emergency; logs. `[HW/EXT]` | BLOCKED | operator | records/evidence/P9.9-20261201T064330Z.log |
| [ ] | P9.10 | IMS, VoLTE, and VoWiFi configuration. | Carrier lab; IMS registration; call quality; fallback. `[EXT]` | BLOCKED | operator | records/evidence/P9.10-20261201T064330Z.log |
| [ ] | P9.11 | GNSS and NFC. | GPS fix and toggle; NFC read and HCE; no background access. `[HW]` | BLOCKED | operator | records/evidence/P9.11-20261201T064330Z.log |
| [ ] | P9.12 | Connectivity privacy audit. | Packet capture shows no unsolicited traffic; IMEI/IMSI exposure audit. `[HW]` | BLOCKED | operator | records/evidence/P9.12-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
