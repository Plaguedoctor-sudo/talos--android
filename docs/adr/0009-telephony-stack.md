# ADR-0009: Telephony Stack Selection

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0009` |
| Title | Telephony Stack: ModemManager (+ Halium RIL Bridge on Treble BSPs) |
| Owner | Project Operator / TALOS Core Team |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Core Team |

## 1. Context and Problem Statement

`PLAN.md` Rule 4 prohibits inventing a custom cellular telephony protocol stack. TALOS must choose an upstream Linux modem management daemon while accounting for both mainline QMI/MBIM/AT modems and Android Treble RIL/Binder modems.

## 2. Decision Drivers

1. Active upstream maintenance for QMI/MBIM/AT modems on Tier B Linux phones (PinePhone/Librem 5).
2. Existing `ModemManager` + `Halium-RIL-Bridge` integration inside `lrd-telephonyd.c` and honest capability matrix in `mobile/telephony/support.yaml`.

## 3. Considered Options

- **Option 1 (Proposed): `ModemManager` (with Halium/ofono-binder RIL bridge only on Treble BSPs)** — Standard Linux desktop/mobile modem daemon (`mmcli`/D-Bus), directly supported by Phosh (`ADR-0004`).
- **Option 2 (Rejected as Primary): `oFono` Standalone** — Slower mainline modem adoption outside Ubuntu Touch/Sailfish ecosystems, though binder/RIL plugins remain useful for Halium modems.
- **Option 3 (Rejected): Custom RIL/AT Daemon** — Explicitly forbidden by `PLAN.md` Rule 4; `lrd-telephonyd` must act solely as a policy/IPC wrapper around upstream modem backends.

## 4. Decision Outcome

**Proposed Option:** **`ModemManager`** as primary telephony stack (`lrd-telephonyd` wrapping `ModemManager` / Halium RIL, with VoLTE/VoNR never claimed unless carrier-certified). Promotion to `ACCEPTED` is gated on **`P3.9` (`[HW]`)**: completing real voice call, SMS, and cellular data tests on reference hardware.

## 5. Links

- [mobile/telephony/SUPPORT.md](file:///home/alpha/android/mobile/telephony/SUPPORT.md)
- [mobile/telephony/support.yaml](file:///home/alpha/android/mobile/telephony/support.yaml)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-009`)
