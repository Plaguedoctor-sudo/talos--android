# ADR-0006: Security Model and Application Sandboxing

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0006` |
| Title | Security Model: AppArmor, seccomp-bpf, Flatpak Portals, and Deny-by-Default nftables |
| Owner | Project Operator / TALOS Security Council |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Security Council |

## 1. Context and Problem Statement

A sovereign Linux mobile OS must isolate untrusted applications, restrict daemon privileges, and enforce deny-by-default network egress without relying on Android's Binder-coupled SELinux policy alone.

## 2. Decision Drivers

1. Defense-in-depth across MAC (`AppArmor`), syscall filtering (`seccomp-bpf`), user-facing permission portals (`Flatpak`/`xdg-desktop-portal`), and kernel packet filtering (`nftables`).
2. Aligns with existing artifacts in `security/harden/`, `security/egress/`, and `mobile/*/*.service`.

## 3. Considered Options

- **Option 1 (Proposed): AppArmor + seccomp-bpf + Flatpak/portals + nftables** — Native fit for Debian/Droidian (`ADR-0002`) and systemd (`ADR-003`).
- **Option 2 (Rejected as Primary Host MAC): SELinux on Debian Host** — Upstream Debian mobile desktop/Flatpak tooling defaults to AppArmor, though Halium/Android vendor partitions still retain vendor SELinux contexts where required.
- **Option 3 (Rejected): seccomp-only or portals-only** — Insufficient alone without MAC path confinement and network egress enforcement.

## 4. Decision Outcome

**Proposed Option:** **AppArmor + seccomp-bpf + Flatpak/portals + nftables** (noting that on Treble kernels lacking `CONFIG_NF_TABLES`, e.g., `OP5DA6L1` stock 5.10 GKI, a custom kernel enabling `CONFIG_NF_TABLES` or an `iptables` fallback backend is required). Promotion to `ACCEPTED` is gated on **`P3.6` (`[HW]`)**: running a sandbox prototype and escape test on the reference device.

## 5. Links

- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-006`)
- [master-plan/records/evidence/device-OP5DA6L1/hardware-surface-audit-OP5DA6L1.md](file:///home/alpha/android/master-plan/records/evidence/device-OP5DA6L1/hardware-surface-audit-OP5DA6L1.md)
