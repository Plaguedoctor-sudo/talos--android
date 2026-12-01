# Current Honest Status

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> **Captured:** 2026-11-30T13:58:35Z
> **Commit:** `6980cb5ff220ba435e71e1ec26151e46c67f2573`
> **Repository:** `/home/alpha/android`
> **Baseline evidence:** `records/evidence/baseline-20261130.md`
> **Purpose:** baseline truth before Phase 0 work. This file replaces all
> unqualified README/ROADMAP claims until each claim is re-verified.
> **Remaining work:** [`REMAINING-WORK.md`](REMAINING-WORK.md) lists every
> unfinished step, its partial evidence, and the exact action still required.
> Regenerate it with `python3 master-plan/scripts/generate-remaining-work.py`.

## 1. Claim audit

| Claim | Status | Evidence |
|---|---|---|
| "Bare-metal ARM64 OS" | **FALSE / DEMO** | `file mobile/telephony/lrd-telephonyd` reports an x86-64 ELF. The build uses host `gcc` with no ARM64 cross-toolchain. |
| "100/100 tests pass" | **FALSE TODAY** | `make check` on 2026-11-30 reports Wi-Fi 11/12 and `7 / 8 test suites passed`, exit 2. |
| "Bootable Treble GSI" | **FALSE / DEMO** | `mobile/treble/output/libredroid-arm64-treble-system.img` is a 512 MB ext4 image with host binaries and a web shell; no kernel, no Android init, no VNDK, no boot chain. |
| "Real cellular telephony" | **FALSE / MOCK** | `mobile/test/test-telephony.sh` asserts hardcoded `5G-NR`, carrier name, and signal values; the daemon does not place a real call or send a real SMS. |
| "Defense-grade security" | **UNPROVEN** | No external audit, no hardware attestation, no verified boot, and no real sandboxing evidence. |
| "Reproducible" | **PARTIAL / DEMO** | Reproducibility scripts rebuild the demo artifact; there is no bootable artifact and no independent verification row. |
| "User-friendly successor to Android" | **FALSE** | No phone-grade UI, app ecosystem, updater, encryption, or daily-driver stack. |
| "Tier A hardware" | **FALSE** | No commercial phone meets Tier A; baseband and Wi-Fi firmware remain proprietary. |
| "PIF/Play Integrity spoofing is privacy" | **MISLEADING** | It is identity spoofing with legal/ToS risk and is not a security boundary. It must not ship in production. |

## 2. Baseline commands and results

### `make check`

- Result: **FAIL** (exit 2)
- Summary: `Mobile OS Test Verification Summary: 7 / 8 test suites passed.`
- Failing suite: `test-wifi.sh` — `11 passed, 1 failed`.
- Failing test: `Hotspot tethering DHCP leasing & client station isolation telemetry`.
- Raw log: `records/evidence/baseline-make-check-20261130.log`
  (SHA-256 `2ffb6b3aa170c14d10ad8fc3eef6c468c7b7ab8097c78d23919153f8cd87cebc`).
- Note: the README claims 102/102 or 100/100 gates passing; that claim is false
  at this commit.

### Architecture

- `file mobile/telephony/lrd-telephonyd` -> `ELF 64-bit LSB pie executable, x86-64`.
- `file mobile/firewall/lrd-firewalld` -> `ELF 64-bit LSB pie executable, x86-64`.
- The Treble image contains these host binaries under `/system/bin`.
- A phone cannot execute them on ARM64. Phase 5 must replace them.
- Raw log: `records/evidence/baseline-architecture-20261130.log`
  (SHA-256 `eee96eda99dfa8e9712bf9f72e5b51a58bb6697ab4b69d5b31baae548e3ddbe8`).

### Image and release artifacts

- `mobile/release/boot-vidofnir-libremobile.img`: 12 KB Android bootimg.
- `mobile/release/vendor_boot-vidofnir-libremobile.img`: 8 KB, detected as `data`.
- `mobile/release/libremobile-1.0-rc-vidofnir.tar.xz`: ~126 KB.
- `mobile/treble/output/libredroid-arm64-treble-system.img`: ext4, volume name
  `system`, contains `/system/bin` with host ELFs and a web shell.
- Conclusion: these are demo placeholders, not a bootable OS.

### Tests that are mock-based

| Suite | Why it is mock/demo |
|---|---|
| `mobile/test/test-telephony.sh` | Asserts simulated carrier, 5G-NR, signal bars, and call states. |
| `mobile/test/test-bluetooth.sh` | Uses mock device list and simulated adapter state. |
| `mobile/test/test-wifi.sh` | Uses mock APs and hotspot clients; the one live check fails. |
| `mobile/test/test-firewall.sh` | Verifies config and simulated daemon state, not real packet enforcement. |
| `mobile/test/test-sensors.sh` | Uses synthetic sensor and camera data. |
| `mobile/test/test-power.sh` | Checks simulated wakelock/battery behavior. |
| `mobile/test/test-arm-translation.sh` | Uses simulated binfmt/Waydroid paths. |

These tests are useful unit/contract tests, but they are **not** hardware proof
and must be relabeled in Phase 0.

### Reproducibility

- Attestations exist for the demo build.
- `repro/THIRD-PARTY-VERIFICATIONS.md` has zero `INDEPENDENT VERIFICATION` rows.
- Reproducing a non-bootable artifact is not sufficient to claim OS reproducibility.

## 3. What survives the reset

- `argus/` ledger and verifier code, subject to external audit.
- `store/` scoring and index-signing work, subject to policy review.
- `fuzz/` harnesses, once linked to real parser code and coverage-guided.
- `HARDWARE.md` schema and matrix intent, after correcting false claims.
- `repro/` scripts, after retargeting to a real ARM64 bootable build.
- Governance and policy documents, after legal review and real incorporation.

## 4. What is quarantined

- All `mobile/release/*.img` and `mobile/treble/output/*.img` demo images.
- 12 KB boot/vendor_boot stubs.
- PIF/Play Integrity spoofing from production paths.
- Claims of 100% pass, bare-metal, bootable, defense-grade, and Tier A.
- Any test that counts mock output as hardware proof.

## 5. Phase 0 exit condition

This status file is replaced by a new audit only when:

1. Every claim in README/ROADMAP is linked to evidence or removed.
2. `make check` exits 0 or the known-failure list is explicit and signed.
3. Architecture and boot gates exist and block non-ARM64/non-bootable releases.
4. The failing Wi-Fi test is fixed or quarantined with an owner and expiry.
5. `python3 master-plan/scripts/plan-audit.py` exits 0.
