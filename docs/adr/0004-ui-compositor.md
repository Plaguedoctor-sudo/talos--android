# ADR-0004: Wayland Compositor and Mobile UI Stack

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0004` |
| Title | UI and Compositor Stack: Phosh (wlroots/Wayland) |
| Owner | Project Operator / TALOS UI/UX Team |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS UI/UX Team |

## 1. Context and Problem Statement

The current web UI shell (`dist/`, `server.js`) is only a prototype shell (`master-plan/STATUS.md`). A daily-driver phone/tablet requires a real Wayland touch shell, lock screen, quick settings, notification surface, OSK integration, and display rotation/scaling.

## 2. Decision Drivers

1. Mature Debian/Droidian packaging (ADR-0002) and Halium/wlroots libhybris support.
2. Touch-first phone/tablet ergonomics, fractional scaling, and Wayland layer-shell OSK support (`squeekboard` / `lrd-osk`).

## 3. Considered Options

- **Option 1 (Proposed): Phosh (phoc/wlroots + GTK/libadwaita)** — Most mature Debian/Droidian and postmarketOS touch shell, native wlroots layer-shell support, low RAM footprint.
- **Option 2 (Rejected for v0.1): Plasma Mobile** — Rich feature set, but heavier KDE/Qt runtime footprint and historically higher RAM usage under 500 MB idle budget (`P2.7`).
- **Option 3 (Rejected for v0.1): GNOME Shell Mobile** — Downstream mobile patches remain out-of-tree and heavier for Halium bring-up.

## 4. Decision Outcome

**Proposed Option:** **Phosh (`phoc` Wayland compositor)** for v0.1 mobile shell bring-up. Promotion to `ACCEPTED` is gated on **`P3.4` (`[HW]`)**: verifying touch shell launch, display rotation, and scaling on the reference device.

## 5. Links

- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-004`)
- [master-plan/PLAN.md](file:///home/alpha/android/master-plan/PLAN.md) (`P3.4`)
