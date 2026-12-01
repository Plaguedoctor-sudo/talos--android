# ADR-0015: Project and Product Naming

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0015` |
| Title | Product Name: TALOS / LibreMobile OS (Subject to Trademark Clearance) |
| Owner | Project Operator |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, Trademark Counsel (Pending) |

## 1. Context and Problem Statement

The repository uses `TALOS`, `LibreMobile OS`, and legacy `LibreDroid` identifiers. Before public product release or domain/trademark registration (`P1.4`), naming conflicts (e.g., existing "Talos" trademarks in security/Linux tooling such as Cisco Talos or Talos Linux) must be legally cleared.

## 2. Decision Drivers

1. `TRADEMARK.md` brand protection and avoiding trademark infringement in mobile/security classes (Nice Class 9 / Class 42).
2. Consistency across repo documentation (`README.md`, `CHARTER.md`, `TRADEMARK.md`).

## 3. Considered Options

- **Option 1 (Proposed Working Name): LibreMobile OS** primary user-facing OS brand (retaining **TALOS** / **ARGUS** as internal project/ledger names only if cleared by trademark search, otherwise renaming before `P1.4`).
- **Option 2 (Rejected Without Clearance): Unqualified "TALOS" OS Branding** — High collision risk with existing trademarks ("Talos Linux", "Cisco Talos") without counsel clearance.
- **Option 3 (Rejected): Legacy "LibreDroid"** — Carries "Droid" trademark risk.

## 4. Decision Outcome

**Proposed Option:** Use **LibreMobile OS** (working umbrella **TALOS / LibreMobile OS**) pending a formal trademark search opinion (`P1.4`). Promotion to `ACCEPTED` requires a legal trademark clearance opinion, application filing, and foundation-controlled domains (`P1.4` / `DECISIONS.md`).

## 5. Links

- [TRADEMARK.md](file:///home/alpha/android/TRADEMARK.md)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-015`)
