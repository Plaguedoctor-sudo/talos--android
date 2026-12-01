# ADR-0010: Application Distribution and Store Architecture

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0010` |
| Title | App Distribution: Sovereign F-Droid Mirror + Privacy Scorer v2 |
| Owner | Project Operator / TALOS Store Team |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, TALOS Store Team |

## 1. Context and Problem Statement

TALOS requires a non-Google software distribution channel for both native Linux packages and optional Waydroid Android apps, enforcing FOSS licensing, reproducible builds, tracker transparency, and signed index integrity.

## 2. Decision Drivers

1. Zero commercial ad/profiling trackers and mandatory FOSS policy (`store/POLICY.md`).
2. Existing `store/` infrastructure (`store/privacy-score.py` v2.0.0, `store/blocklist.py`, `store/sign-index.py` Ed25519 signing).

## 3. Considered Options

- **Option 1 (Proposed): Curated F-Droid-Compatible Mirror + Privacy Scorer v2 + Native APT/Flatpak** — Reuses F-Droid index schemas and upstream reproducible APK ecosystem while adding deterministic v2 privacy scoring and strict egress policy binding.
- **Option 2 (Rejected): Custom Incompatible Store Format Only** — Splits contributor effort and loses access to existing reproducible F-Droid build recipes.
- **Option 3 (Rejected): Uncurated Upstream Proxy Only** — Cannot enforce `store/POLICY.md` tracker exclusions or per-app egress policies.

## 4. Decision Outcome

**Proposed Option:** **Curated F-Droid-compatible mirror + TALOS Privacy Scorer v2** (for Android apps in Waydroid) paired with signed distro repositories for native Linux apps. Promotion to `ACCEPTED` is gated on **`P3.10` (`[HW]`)**: installing and updating signed apps on reference hardware and provisioning release signing keys (`store/POLICY.md` §5).

## 5. Links

- [store/POLICY.md](file:///home/alpha/android/store/POLICY.md)
- [store/privacy-score.py](file:///home/alpha/android/store/privacy-score.py)
- [store/blocklist.py](file:///home/alpha/android/store/blocklist.py)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-010`)
