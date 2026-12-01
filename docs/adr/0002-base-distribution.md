# ADR-0002: Base Distribution Selection

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0002` |
| Title | Base Distribution: Droidian / Debian ARM64 (postmarketOS / Alpine Secondary) |
| Owner | Project Operator / TALOS Ports WG |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Architecture Lead |

## 1. Context and Problem Statement

Under ADR-0001 (Path A: Native GNU/Linux), TALOS requires an upstream Linux distribution base providing package management, ARM64 repositories, Halium/Treble adaptation plumbing, and deterministic build support.

## 2. Decision Drivers

1. Mature Halium/libhybris adaptation for Treble/Android BSP reference hardware (`OP5DA6L1`).
2. Alignment with existing repository artifacts (`repro/Dockerfile` uses `debian:bookworm-slim`; `mobile/packages/mobile-packages.list` uses Debian packages; `mobile/adaptation/droidian/` and `mobile/adaptation/pmaports/` both exist).
3. Offline/reproducible package rebuildability (`P5.8`, `P21.1`).

## 3. Considered Options

- **Option 1 (Proposed Primary): Droidian / Debian Bookworm+ ARM64** — Matches `repro/Dockerfile`, `mobile/packages/mobile-packages.list`, `systemd` units, and Halium adaptation for `OP5DA6L1`.
- **Option 2 (Secondary for Mainline Tier B): postmarketOS / Alpine Linux** — Lighter musl footprint and upstream mainline device ecosystem (`pmaports`), ideal for Tier B mainline devices (e.g., PinePhone Pro), but requires maintaining `musl` compatibility and Alpine packaging alongside Halium work.
- **Option 3 (Rejected): AOSP Userspace** — Rejected per ADR-0001 because it retains the Android Java runtime on the host.

## 4. Decision Outcome

**Proposed Option:** **Droidian / Debian ARM64** as primary base for Treble/Halium reference bring-up (retaining `pmaports` metadata for future mainline Tier B evaluation). Promotion from `PROPOSED` to `ACCEPTED` is gated on **`P3.2` (`[HW]`)**: booting minimal candidate images on the reference device and recording a hardware comparison report.

### Positive Consequences
- Directly leverages Debian hermetic container tooling in `repro/Dockerfile` and `scripts/cross-toolchain.manifest`.

### Negative Consequences
- Larger base rootfs than Alpine/musl; glibc footprint requires explicit rootfs minimization.

## 5. Links

- [docs/adr/0001-product-architecture.md](file:///home/alpha/android/docs/adr/0001-product-architecture.md)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-002`)
- [mobile/packages/mobile-packages.list](file:///home/alpha/android/mobile/packages/mobile-packages.list)
