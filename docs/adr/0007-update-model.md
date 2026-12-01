# ADR-0007: Over-the-Air Update and Rollback Model

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0007` |
| Title | Update Model: A/B Partition Slots with Signed Delta Metadata and Bootcount Rollback |
| Owner | Project Operator / TALOS Release Team |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Release Team |

## 1. Context and Problem Statement

Mobile OS updates must resist power loss mid-flash, prevent downgrade attacks, and recover automatically from unbootable updates without user terminal intervention.

## 2. Decision Drivers

1. Project Treble A/B slot hardware availability (`OP5DA6L1` uses `_a`/`_b` slots).
2. Anti-rollback protection (`P18.4`) and cryptographic verification (`P18.2`).

## 3. Considered Options

- **Option 1 (Proposed): A/B Slots + Signed Delta Metadata + Automatic Rollback** — Atomic slot switch with fallback to last-known-good slot on failed bootcount.
- **Option 2 (Rejected Alone): Single-Slot Recovery Update** — Higher brick risk on power loss during rootfs writes.
- **Option 3 (Rejected Alone): Unverified Full-Image Flashing Only** — Excessive bandwidth cost and lacks rollback index enforcement.

## 4. Decision Outcome

**Proposed Option:** **A/B slots + signed delta payloads + automatic bootcount rollback**. Promotion to `ACCEPTED` is gated on **`P3.7` (`[HW]`)**: testing update, simulated power-loss, and automatic slot rollback on the reference device.

## 5. Links

- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-007`)
- [mobile/fastboot/dualboot-slot-switcher.sh](file:///home/alpha/android/mobile/fastboot/dualboot-slot-switcher.sh)
