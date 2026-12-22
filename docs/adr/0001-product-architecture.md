# ADR-0001: Product Architecture (Path A — Native Linux + Hardened Waydroid)

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0001` |
| Title | Product Architecture: Native GNU/Linux OS with Isolated Android Container |
| Owner | Project Operator / TALOS Core Team |
| Status | `ACCEPTED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Core Team |

## 1. Context and Problem Statement

The repository currently mixes Project Treble GSI demo scaffolding, native C hardware daemons (`lrd-telephonyd`, `lrd-bluetoothd`, `lrd-wifid`, `lrd-firewalld`, `lrd-sensord`, `lrd-wakelockd`), a Waydroid container configuration, ARGUS cryptographic ledger verification (`argus/`), and an F-Droid-style privacy-scored app store (`store/`). Before building bootable OS images and device ports (`P4`–`P23`), the project must commit to a single primary OS architecture rather than attempting to build a full Android ROM and a native Linux OS simultaneously.

## 2. Decision Drivers

1. Eliminate the multi-gigabyte Android Java runtime (`Zygote`, `SystemServer`, `ART`) and Google Mobile Services (`GMS`) from the host OS (`CHARTER.md` Aim 1 & Aim 2).
2. Keep host core services auditable, small, and maintainable by a small contributor team using upstream Linux plumbing (`systemd`/`ModemManager`/`BlueZ`/`nftables`/`Wayland`).
3. Maintain honest attestation boundaries (`P16.8`: zero PIF/Play Integrity spoofing in production; open IETF RATS RFC 9334 / EAT RFC 9711 verification).
4. Support Android apps only inside an optional, unprivileged container boundary rather than as the host execution model.

## 3. Considered Options

| Option | Summary | Engineering Effort | Sovereignty / Bloat | App Compatibility |
|---|---|---|---|---|
| **Path A (Chosen)** | Native GNU/Linux host OS + Halium/mainline kernel + optional Waydroid LXC container | High (1 device first) | Highest (no host ART/Zygote/GMS) | Medium (Waydroid container; honest attestation failure for Play-Integrity-locked apps) |
| **Path B (Rejected)** | Hardened AOSP derivative (GrapheneOS-style) | Very High (full AOSP build farm, sepolicy, ART maintenance) | Lower (keeps full Android Java framework on host) | Highest |
| **Path C (Rejected)** | Maintain both Native Linux and full Hardened AOSP ROMs | Prohibitive (2x kernel, HAL, UI, OTA, and audit surfaces) | Split focus | Split focus |

### Why Other Options Were Rejected
- **Path B (Hardened AOSP) rejected:** Retaining Android's Java framework (`SystemServer`/`Zygote`/`ART`) on the host directly violates `CHARTER.md` Aim 2 (Zero-Bloat Native Efficiency) and duplicates existing AOSP forks rather than advancing a sovereign GNU/Linux mobile stack.
- **Path C (Both) rejected:** `master-plan/PLAN.md` §4 estimates even a single-architecture v0.1 requires 18–30 months for 10–20 engineers; maintaining two complete operating systems guarantees schedule failure and splits security audit scope.

## 4. Decision Outcome

**Chosen Option:** **Path A — Native GNU/Linux OS + optional hardened Waydroid container**, targeting one reference device at a time (per `PLAN.md` Rule 1) rather than claiming a universal plug-and-play Treble GSI replacement.

### Spike & Repository Evidence Supporting Path A
1. **Native AArch64 C Daemons Executed on Physical ARM64 Hardware:** All 10 static AArch64 binaries cross-compiled via `make build-daemons-cross` executed cleanly on `OP5DA6L1` (`MT6789`) over `AF_UNIX` IPC (`master-plan/records/evidence/device-OP5DA6L1/on-device-aarch64-test-20261201T103252Z.log`).
2. **Hardware Kernel Gap Audit:** Probing `OP5DA6L1` (`master-plan/records/evidence/device-OP5DA6L1/hardware-surface-audit-OP5DA6L1.md`) confirmed `CONFIG_ANDROID_BINDERFS=y` and `CONFIG_CGROUP_FREEZER=y` on the stock kernel, while proving that custom kernels are required for `CONFIG_PID_NS`, `CONFIG_USER_NS`, `CONFIG_NF_TABLES`, `CONFIG_DEVTMPFS`, and `CONFIG_VT` — validating the plan rule to build per-device boot/kernel images rather than trusting stock `system.img`-only GSI replacement.
3. **Open Attestation & Store Verification Ready:** `make test-attestation` (`7/7`), `make store-score-test` (`12/12`), and `make check` (`44/44` trust tests + PIF/key guards) pass cleanly under Path A.

### Positive Consequences
- Single coherent Linux userspace architecture across `mobile/`, `security/`, `argus/`, `attestation/`, and `store/`.
- Clear separation between host sovereign OS and untrusted Android app container (`Waydroid`).

### Negative Consequences
- Requires per-device kernel/Halium adaptation (`P4.6`, `P6.x`) where mainline support is incomplete (e.g., MediaTek `MT6789`).
- Android apps requiring proprietary Play Integrity hardware attestation will fail honestly (`lrd-attestation-warning.sh`).

## 5. Links

- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-001`)
- [master-plan/PLAN.md](file:///home/alpha/android/master-plan/PLAN.md) (`P3.1`)
- [master-plan/records/evidence/device-OP5DA6L1/hardware-surface-audit-OP5DA6L1.md](file:///home/alpha/android/master-plan/records/evidence/device-OP5DA6L1/hardware-surface-audit-OP5DA6L1.md)
- [master-plan/records/evidence/device-OP5DA6L1/on-device-aarch64-test-20261201T103252Z.log](file:///home/alpha/android/master-plan/records/evidence/device-OP5DA6L1/on-device-aarch64-test-20261201T103252Z.log)
