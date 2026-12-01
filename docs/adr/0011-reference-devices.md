# ADR-0011: Reference Hardware Selection

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0011` |
| Title | Reference Devices: OnePlus OPD2304 (Treble/Halium) + Mainline Tier B Candidate |
| Owner | Project Operator / TALOS Hardware WG |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Hardware WG |

## 1. Context and Problem Statement

`PLAN.md` Rule 1 mandates focusing on reference hardware rather than an untested multi-vendor matrix, and `P4.1` requires two reference devices: one Treble/Halium device and one mainline-friendly device.

## 2. Decision Drivers

1. Immediate availability of unlocked physical `OP5DA6L1` (`OnePlus OPD2304` / OnePlus Pad Go, MediaTek `MT6789`, `ro.boot.flash.locked=0`).
2. Mainline kernel maturity for the second reference device so bring-up is not blocked solely by out-of-tree MediaTek BSP work.

## 3. Considered Options

- **Treble/Halium Reference (Selected Candidate): OnePlus OPD2304 (`OP5DA6L1`, MT6789)** — Already on hand, bootloader unlocked (`orange` state), A/B slots (`_a`/`_b`), `CONFIG_ANDROID_BINDERFS=y`, static AArch64 C daemons verified on-device. Requires kernel source & custom kernel build (`P4.6`) for `CONFIG_PID_NS`/`CONFIG_USER_NS`/`CONFIG_NF_TABLES`/`CONFIG_DEVTMPFS`.
- **Mainline-Friendly Reference (Pending Acquisition): PINE64 PinePhone Pro (`RK3399S`) or Qualcomm SDM845 (`OnePlus 6` / `Poco F1`)** — Strong upstream mainline kernel/Panfrost/Freedreno support, already cataloged in `hardware/matrix.yaml`.
- **Rejected: Generic Multi-Device Matrix Before First Daily Driver** — Violates `PLAN.md` Rule 1.

## 4. Decision Outcome

**Proposed Option:** Designate **`OnePlus OPD2304 (OP5DA6L1)`** as the **Treble/Halium reference target** (`P4.1` half-1, Tier C), and select **`PINE64 PinePhone Pro` or `SDM845` (`OnePlus 6`)** as the **mainline-friendly second reference target** (`P4.1` half-2). Promotion to `ACCEPTED` requires acquiring/connecting the mainline device, adding `OP5DA6L1` to `hardware/matrix.yaml`, and completing `P4.1`/`P4.3`/`P4.6` lab reports.

## 5. Links

- [hardware/matrix.yaml](file:///home/alpha/android/hardware/matrix.yaml)
- [master-plan/records/evidence/device-OP5DA6L1/hardware-surface-audit-OP5DA6L1.md](file:///home/alpha/android/master-plan/records/evidence/device-OP5DA6L1/hardware-surface-audit-OP5DA6L1.md)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-011`)
