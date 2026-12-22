# ADR-0012: Legal Form and Asset Custody

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0012` |
| Title | Legal Form: Fiscal Host First, Transitioning to Independent Non-Profit Foundation |
| Owner | Project Operator |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, Legal Counsel (Pending) |

## 1. Context and Problem Statement

`CHARTER.md` §2 leaves the legal domicile as `TODO(operator)`, and `P1.1` requires either a registered non-profit legal entity or a signed fiscal-host agreement with active banking and written asset assignment before accepting donations or signing audit contracts.

## 2. Decision Drivers

1. Enforce `CHARTER.md` §5.1 (No Single-Entity Veto), §5.2 (no adtech/surveillance funding), and §5.3 (Irrevocable Free Software Covenant).
2. Minimize administrative overhead during v0.1 engineering while allowing tax-deductible grants (`NLnet`, `Sovereign Tech Fund`, `Open Collective`).

## 3. Considered Options

- **Option 1 (Proposed Initial): Fiscal Host Agreement (e.g., Software Freedom Conservancy / Open Source Collective / SPI)** followed by independent Swiss Verein or 501(c)(3) non-profit once funding scales.
- **Option 2 (Deferred): Immediate Standalone Foundation Incorporation** — High legal/accounting cost prior to committed funding (`P1.7`).
- **Option 3 (Rejected): Unincorporated Personal Ownership or For-Profit LLC** — Risks single-person asset/trademark control and conflicts with `CHARTER.md` §2 & §5.1.

## 4. Decision Outcome

**Proposed Option:** Execute a **fiscal-host agreement** initially while preparing non-profit foundation bylaws (`P1.2`). Cannot be marked `ACCEPTED` until a signed registration or fiscal-host agreement, active bank account, and written asset assignment exist (`P1.1` / `DECISIONS.md`).

## 5. Links

- [CHARTER.md](file:///home/alpha/android/CHARTER.md)
- [GOVERNANCE.md](file:///home/alpha/android/GOVERNANCE.md)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-012`)
