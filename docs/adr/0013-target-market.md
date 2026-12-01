# ADR-0013: Target Market and Regulatory Scope

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0013` |
| Title | Target Market: Staged Data-Only Developer Release Before Regulated Cellular Distribution |
| Owner | Project Operator |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, Regulatory Counsel (Pending) |

## 1. Context and Problem Statement

Shipping a cellular phone product legally requires emergency calling (`911`/`112`), carrier VoLTE/IMS interoperability, SAR/EMC compliance, and consumer accessibility compliance (`P2.6`, `P19.1`–`P19.7`).

## 2. Decision Drivers

1. Physical reality: `OP5DA6L1` (`OnePlus Pad Go`) is a tablet reference device and commercial VoLTE/E911 certification requires external carrier labs (`P19.1`–`P19.3`).
2. `PLAN.md` Phase 19 Gate: never market an uncertified device as a compliant emergency-calling phone product.

## 3. Considered Options

- **Option 1 (Proposed): Stage 1 Wi-Fi / Data-Only Developer Builds (`OP5DA6L1`), Stage 2 EU & North America Cellular Certification** — Decouples kernel/userspace/security milestones (`P4`–`P18`) from multi-quarter carrier/SAR certification (`P19`).
- **Option 2 (Rejected): Global Multi-Carrier Commercial Launch at v0.1** — Financially and regulatorily infeasible for initial bring-up.

## 4. Decision Outcome

**Proposed Option:** Target **Stage 1 developer/Wi-Fi tablet validation (`OP5DA6L1`)**, followed by **EU & US/Canada** regulatory compliance (`P2.6`, `P19`). Promotion to `ACCEPTED` requires a lawyer-approved per-country regulatory, E911/112, and WCAG 2.2 AA matrix (`P2.6`).

## 5. Links

- [master-plan/PLAN.md](file:///home/alpha/android/master-plan/PLAN.md) (`P2.6`, `Phase 19`)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-013`)
