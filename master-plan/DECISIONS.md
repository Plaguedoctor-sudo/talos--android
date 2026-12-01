# Decision Register

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> Every structural decision needs an ADR with status, owner, date, alternatives,
> and evidence. This register is an index, not a replacement for the ADR.

## Required decisions before code

| ID | Decision | Options | Chosen / Proposed | Owner | Status | Evidence |
|---|---|---|---|---|---|---|
| D-001 | Product architecture | Native Linux + Android container; hardened AOSP; both | **Native Linux + hardened Waydroid (Path A)** | Project Operator / TALOS Core Team | **ACCEPTED** | [`docs/adr/0001-product-architecture.md`](../docs/adr/0001-product-architecture.md) + `on-device-aarch64-test-20261201T103252Z.log` |
| D-002 | Base distribution | postmarketOS/Alpine; Droidian/Debian; AOSP | **Droidian / Debian ARM64** (postmarketOS secondary) | Project Operator / TALOS Ports WG | PROPOSED (needs `P3.2` `[HW]`) | [`docs/adr/0002-base-distribution.md`](../docs/adr/0002-base-distribution.md) |
| D-003 | Init/system manager | systemd; OpenRC; Android init | **systemd** primary | Project Operator / TALOS Core Team | PROPOSED (needs `P3.3` `[HW]`) | [`docs/adr/0003-init-system.md`](../docs/adr/0003-init-system.md) |
| D-004 | UI/compositor | Phosh; Plasma Mobile; GNOME | **Phosh (wlroots/Wayland)** | Project Operator / TALOS UI/UX Team | PROPOSED (needs `P3.4` `[HW]`) | [`docs/adr/0004-ui-compositor.md`](../docs/adr/0004-ui-compositor.md) |
| D-005 | Android app strategy | Waydroid; native only; hybrid | **Waydroid LXC (honest attestation; no PIF)** | Project Operator / TALOS Compatibility WG | PROPOSED (needs `P3.5` `[HW]`) | [`docs/adr/0005-android-app-strategy.md`](../docs/adr/0005-android-app-strategy.md) + `P16.8-20261201T103839Z.log` |
| D-006 | Security model | SELinux/AppArmor; seccomp; Flatpak/portals | **AppArmor + seccomp-bpf + portals + nftables** | Project Operator / TALOS Security Council | PROPOSED (needs `P3.6` `[HW]`) | [`docs/adr/0006-security-model.md`](../docs/adr/0006-security-model.md) |
| D-007 | Update model | A/B; delta; rollback | **A/B slots + signed delta + bootcount rollback** | Project Operator / TALOS Release Team | PROPOSED (needs `P3.7` `[HW]`) | [`docs/adr/0007-update-model.md`](../docs/adr/0007-update-model.md) |
| D-008 | Attestation | RATS/TPM; none; hybrid | **Hybrid IETF RATS/EAT + honest failure** | Project Operator / ARGUS Core WG | PROPOSED (needs `P3.8` `[HW]`) | [`docs/adr/0008-attestation.md`](../docs/adr/0008-attestation.md) + `make test-attestation` |
| D-009 | Telephony stack | ModemManager; oFono; custom | **ModemManager (+ Halium RIL bridge)** | Project Operator / TALOS Core Team | PROPOSED (needs `P3.9` `[HW]`) | [`docs/adr/0009-telephony-stack.md`](../docs/adr/0009-telephony-stack.md) |
| D-010 | App distribution | F-Droid fork; own store; both | **Curated F-Droid mirror + Privacy Scorer v2** | Project Operator / TALOS Store Team | PROPOSED (needs `P3.10` `[HW]`) | [`docs/adr/0010-app-distribution.md`](../docs/adr/0010-app-distribution.md) + `P17.4-20261201T103839Z.log` |
| D-011 | Reference devices | exact models | **Treble: OnePlus OPD2304 (`OP5DA6L1`); Mainline: PinePhone Pro / SDM845** | Project Operator / TALOS Hardware WG | PROPOSED (needs 2nd device + `HARDWARE.md` lab report) | [`docs/adr/0011-reference-devices.md`](../docs/adr/0011-reference-devices.md) + `hardware-surface-audit-OP5DA6L1.md` |
| D-012 | Legal form | foundation; fiscal host; informal | **Fiscal host initially, then non-profit foundation** | Project Operator | PROPOSED (needs `P1.1` signed agreement) | [`docs/adr/0012-legal-form.md`](../docs/adr/0012-legal-form.md) |
| D-013 | Market | countries/carriers | **Data-only tablet builds first, then EU/US cellular** | Project Operator | PROPOSED (needs `P2.6` regulatory matrix) | [`docs/adr/0013-target-market.md`](../docs/adr/0013-target-market.md) |
| D-014 | Blob tolerance | Tier B/C with blobs; open hardware only | **Tier B/C with full inventory (no Tier A claims)** | Project Operator / TALOS Hardware WG | **ACCEPTED** | [`docs/adr/0014-blob-tolerance.md`](../docs/adr/0014-blob-tolerance.md) + `hardware/matrix.yaml` |
| D-015 | Product name | TALOS/LibreMobile; new name | **LibreMobile OS (pending trademark clearance)** | Project Operator | PROPOSED (needs `P1.4` trademark opinion) | [`docs/adr/0015-product-name.md`](../docs/adr/0015-product-name.md) |

## Decision rules

1. An ADR is accepted only with a named owner, date, and linked evidence.
2. A rejected option must state why it was rejected.
3. Reopening an accepted ADR requires a new ADR that references the old one.
4. No decision may violate `CHARTER.md` or `master-plan/PLAN.md` rules.
5. No single entity may hold veto power over a decision or release.
