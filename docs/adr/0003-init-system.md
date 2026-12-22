# ADR-0003: Init and System Service Manager

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0003` |
| Title | Init and Service Manager: systemd Primary |
| Owner | Project Operator / TALOS Core Team |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Core Team |

## 1. Context and Problem Statement

TALOS must supervise native daemons (`lrd-*`), hardware udev/binder mounts, cgroup v2 freezer slices, and Wayland session units using an upstream init system (`PLAN.md` Rule 4 forbids writing a custom init system).

## 2. Decision Drivers

1. Native capability bounding (`CapabilityBoundingSet`), `ProtectSystem=strict`, `NoNewPrivileges=true`, and cgroup v2 isolation used by all `mobile/*/*.service` units.
2. Compatibility with Droidian/Debian (ADR-0002) and Halium LXC/Waydroid integration.

## 3. Considered Options

- **Option 1 (Proposed): `systemd`** — Matches existing sandboxed service units across `mobile/telephony`, `mobile/bluetooth`, `mobile/wifi`, `mobile/firewall`, `mobile/sensors`, `mobile/power`, and `mobile/waydroid`.
- **Option 2 (Secondary / Rejected for Primary): `OpenRC`** — Lightweight and present in `openrc/`, suited only if postmarketOS/Alpine is selected as primary; lacks built-in cgroup/seccomp unit sandboxing primitives of systemd.
- **Option 3 (Rejected): Android `init` (`init.libredroid.rc`)** — Rejected as primary host PID 1 because it couples host lifecycle to Android property/binder conventions instead of standard Linux supervision.

## 4. Decision Outcome

**Proposed Option:** **`systemd`** as PID 1 service manager. Promotion from `PROPOSED` to `ACCEPTED` is gated on **`P3.3` (`[HW]`)**: capturing a real service supervision boot log on reference hardware.

## 5. Links

- [docs/adr/0002-base-distribution.md](file:///home/alpha/android/docs/adr/0002-base-distribution.md)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-003`)
