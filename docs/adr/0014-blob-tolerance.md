# ADR-0014: Proprietary Firmware Blob Tolerance Policy

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0014` |
| Title | Blob Tolerance: Tier B/C with Full Provenance Inventory (Zero Tier A Marketing Claims) |
| Owner | Project Operator / TALOS Hardware WG |
| Status | `ACCEPTED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Hardware WG |

## 1. Context and Problem Statement

Modern commercial smartphones and tablets rely on signed proprietary firmware blobs (baseband DSP, Wi-Fi/BT consys, GPU microcode, TEE). `HARDWARE.md` already acknowledges that no commercial phone achieves Tier A (zero proprietary blobs).

## 2. Decision Drivers

1. `PLAN.md` Rule 5: no Tier A claims on commercial phones; target Tier B/C and disclose every blob honestly.
2. Enforceable schema validation via `hardware/schema.json` and `scripts/hardware-matrix.py --check`.

## 3. Considered Options

- **Option 1 (Chosen): Tier B / Tier C with Mandatory Blob Inventory & Isolation** — Permits running sovereign userspace over documented Tier B/C blobs while isolating them from host privileges and tracking replaceable blobs (`replaceable_by_librephone`).
- **Option 2 (Rejected): Open-Hardware-Only / Zero-Blob Gate** — Blocks development on every currently available smartphone/tablet, including `OP5DA6L1`.

## 4. Decision Outcome

**Chosen Option:** Accept **Tier B and Tier C hardware** with mandatory per-device `blob_inventory` entries in `hardware/matrix.yaml`, enforced by `make hardware-matrix-check`, while prohibiting Tier A claims unless every firmware component is verified free software. Redistribution of extracted vendor blobs remains gated on external legal/license review (`P4.4`, `P21.4`).

## 5. Links

- [HARDWARE.md](file:///home/alpha/android/HARDWARE.md)
- [hardware/matrix.yaml](file:///home/alpha/android/hardware/matrix.yaml)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-014`)
