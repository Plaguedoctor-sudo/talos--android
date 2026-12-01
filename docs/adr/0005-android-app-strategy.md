# ADR-0005: Android App Compatibility Strategy

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0005` |
| Title | Android App Strategy: Hardened Waydroid Container Without Integrity Spoofing |
| Owner | Project Operator / TALOS Compatibility WG |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Compatibility WG |

## 1. Context and Problem Statement

Users migrating from Android often need specific Android applications, while TALOS must prevent Android runtimes from compromising the host or deceiving users via Play Integrity spoofing.

## 2. Decision Drivers

1. Zero Play Integrity / fingerprint spoofing in production (`P16.8` — completed via `scripts/check-pif.sh` and `lrd-attestation-warning.sh`).
2. Strict container isolation (`lrd-waydroid-domain.sh`, `lrd-waydroid-freezer`, per-app `nftables` egress policy).

## 3. Considered Options

- **Option 1 (Proposed): Waydroid (LXC) with Honest Attestation** — Runs Android apps on demand in a frozen/isolated LXC namespace; apps requiring Play Integrity fail honestly with `lrd-attestation-warning.sh`.
- **Option 2 (Rejected): Native Linux Apps Only** — Leaves users without a compatibility bridge for essential Android-only apps during ecosystem ramp-up.
- **Option 3 (Rejected): Hybrid Host ART** — Violates ADR-0001 by reintroducing Android's Java runtime on the host.

## 4. Decision Outcome

**Proposed Option:** **Waydroid LXC container** with honest attestation (`lrd-attestation-warning.sh`) and custom kernel namespace support (`CONFIG_PID_NS`, `CONFIG_USER_NS` flagged missing on stock `OP5DA6L1`). Promotion to `ACCEPTED` is gated on **`P3.5` (`[HW]`)**: booting Waydroid on the reference device and completing a 20-app compatibility matrix and security review.

## 5. Links

- [docs/adr/0001-product-architecture.md](file:///home/alpha/android/docs/adr/0001-product-architecture.md)
- [master-plan/records/evidence/P16.8-20261201T103839Z.log](file:///home/alpha/android/master-plan/records/evidence/P16.8-20261201T103839Z.log)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-005`)
