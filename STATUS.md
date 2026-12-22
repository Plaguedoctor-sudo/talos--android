# Current Honest Status — TALOS / LibreMobile OS

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> Frozen at tag `demo-0.1`. This truth table supersedes unqualified claims in
> README, ROADMAP, mobile README, and AI_CONTEXT until each is re-verified.
> Authoritative baseline: [`master-plan/STATUS.md`](master-plan/STATUS.md).
> Full audit with commands and hashes: [`docs/CURRENT-STATE.md`](docs/CURRENT-STATE.md).

## Truth table

| Claim | Status | Evidence |
|---|---|---|
| "Bare-metal ARM64 OS" | FALSE / DEMO | Shipped daemons are x86-64 host ELFs (`file mobile/telephony/lrd-telephonyd`); no ARM64 cross-build. |
| "100/100 tests pass" | FALSE AT BASELINE | Baseline `make check` failed Wi-Fi 11/12; current gate passes only after mocking is excluded (`docs/CURRENT-STATE.md` §4). |
| "Bootable Treble GSI" | FALSE / DEMO | Demo ext4 images are quarantined in `legacy/demo/`; no kernel, init, VNDK, or boot chain. `scripts/check-boot.sh` marks them UNBOOTABLE. |
| "Real cellular telephony" | FALSE / MOCK | `mobile/test/test-telephony.sh` asserts hardcoded carrier/5G-NR/signal state; no modem is touched. |
| "Defense-grade security" | UNPROVEN | No external audit, hardware attestation, verified boot, or real sandboxing evidence. |
| "Reproducible" | PARTIAL / DEMO | Repro builds reproduce a demo artifact; zero `INDEPENDENT VERIFICATION` rows in `repro/THIRD-PARTY-VERIFICATIONS.md`. |
| "User-friendly Android successor" | FALSE | No phone UI, app ecosystem, updater, encryption, or daily-driver stack. |
| "Tier A hardware" | FALSE | No commercial phone meets Tier A; baseband and Wi-Fi blobs are proprietary. |

## Gates at this freeze

| Gate | Command | Result |
|---|---|---|
| Release blocked without boot artifact | `make release` | Exits non-zero (expected) |
| Claim audit | `python3 scripts/check_claims.py` | Exits 0 |
| Test gate | `make check` | Exits 0 after mock suites excluded from release gate |
| Architecture guard | `scripts/check-arch.sh` | Reports x86-64 ELFs; blocks release (honest failure, not fixed yet) |
| Boot guard | `scripts/check-boot.sh` | Marks demo images UNBOOTABLE |

Quarantined demo artifacts live in `legacy/demo/`. Raw baseline logs and hashes
live in `master-plan/records/evidence/`.
