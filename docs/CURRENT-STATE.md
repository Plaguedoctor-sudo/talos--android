# Current State Audit — TALOS / LibreMobile OS

> **Status:** Honest current-state audit  
> **Purpose:** Documents the true state of the repository as of the Phase 0 truth reset, replacing all unqualified claims until each is re-verified.  
> **Reproducibility:** A second person can reproduce every finding by running the commands listed below on a fresh clone.

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## 1. Repository Baseline

| Field | Value |
|-------|-------|
| Repository | `/home/alpha/android` |
| Branch | `main` (up to date with `origin/main`) |
| Commit | `6980cb5ff220ba435e71e1ec26151e46c67f2573` |
| Captured | `2026-11-30T13:58:35Z` |
| Baseline evidence | `master-plan/records/evidence/baseline-20261130.md` |

## 2. Commands Used to Gather Evidence

### `git tag`

```bash
git tag -l
```

### `file` on daemon binaries (architecture check)

```bash
file mobile/telephony/lrd-telephonyd
file mobile/firewall/lrd-firewalld
```

### `make check` (test verification)

```bash
make check
```

### `python3 scripts/check_claims.py` (claim audit)

```bash
python3 scripts/check_claims.py
```

### `scripts/check-arch.sh` (architecture guard)

```bash
scripts/check-arch.sh
```

## 3. Claim Audit Results

| Claim | Status | Evidence |
|-------|--------|----------|
| "Bare-metal ARM64 OS" | **FALSE / DEMO** | Baseline `file mobile/telephony/lrd-telephonyd` reported an x86-64 ELF; host-built binaries are now quarantined under `legacy/demo/x86-host-binaries/`. No ARM64 cross-toolchain or AArch64 build exists. |
| "100/100 tests pass" | **FALSE TODAY** | `make check` reports Wi-Fi 11/12 and `7 / 8 test suites passed`, exit 2. |
| "Bootable Treble GSI" | **FALSE / DEMO** | `mobile/treble/output/libredroid-arm64-treble-system.img` is a 512 MB ext4 image with host binaries and a web shell; no kernel, no Android init, no VNDK, no boot chain. (Moved to `legacy/demo/`) |
| "Real cellular telephony" | **FALSE / MOCK** | `mobile/test/test-telephony.sh` asserts hardcoded `5G-NR`, carrier name, and signal values; the daemon does not place a real call or send a real SMS. |
| "Defense-grade security" | **UNPROVEN** | No external audit, no hardware attestation, no verified boot, and no real sandboxing evidence. |
| "Reproducible" | **PARTIAL / DEMO** | Reproducibility scripts rebuild the demo artifact; there is no bootable artifact and no independent verification row. |
| "User-friendly successor to Android" | **FALSE** | No phone-grade UI, app ecosystem, updater, encryption, or daily-driver stack. |
| "Tier A hardware" | **FALSE** | No commercial phone meets Tier A; baseband and Wi-Fi firmware remain proprietary. |
| "PIF/Play Integrity spoofing is privacy" | **MISLEADING** | It is identity spoofing with legal/ToS risk and is not a security boundary. It must not ship in production. |

## 4. `make check` Results

- **Result:** FAIL (exit 2)
- **Summary:** `Mobile OS Test Verification Summary: 7 / 8 test suites passed.`
- **Failing suite:** `test-wifi.sh` — `11 passed, 1 failed`
- **Failing test:** `Hotspot tethering DHCP leasing & client station isolation telemetry`
- **Raw log:** `master-plan/records/evidence/baseline-make-check-20261130.log`
- **SHA-256:** `2ffb6b3aa170c14d10ad8fc3eef6c468c7b7ab8097c78d23919153f8cd87cebc`

## 5. Architecture Check Results

- **Baseline (2026-11-30):** `mobile/telephony/lrd-telephonyd` and
  `mobile/firewall/lrd-firewalld` were `ELF 64-bit LSB pie executable, x86-64`.
  Raw log: `master-plan/records/evidence/baseline-architecture-20261130.log`
  (SHA-256 `eee96eda99dfa8e9712bf9f72e5b51a58bb6697ab4b69d5b31baae548e3ddbe8`).
- **Current:** all 23 host-built x86-64 ELFs were quarantined under
  `legacy/demo/x86-host-binaries/`; `scripts/check-arch.sh` now exits 0 and no
  AArch64 binaries are shipped yet. The guard was negative-tested by injecting
  an x86-64 ELF into a target directory, which it rejected with exit 1.
- **Raw log:** `master-plan/records/evidence/P0.4-20261201T063256Z.log`
  (SHA-256 `2857d644018040a51c09cd3156b71bc692564eb5fe61cc3f87004d1586d0a1d8`).

## 6. Mock-Based Tests

| Suite | Classification | Why it is mock/demo |
|-------|---------------|---------------------|
| `mobile/test/test-telephony.sh` | MOCK | Asserts simulated carrier, 5G-NR, signal bars, and call states. |
| `mobile/test/test-bluetooth.sh` | MOCK | Uses mock device list and simulated adapter state. |
| `mobile/test/test-wifi.sh` | MOCK | Uses mock APs and hotspot clients; the one live check fails. |
| `mobile/test/test-firewall.sh` | MOCK | Verifies config and simulated daemon state, not real packet enforcement. |
| `mobile/test/test-sensors.sh` | MOCK | Uses synthetic sensor and camera data. |
| `mobile/test/test-power.sh` | MOCK | Checks simulated wakelock/battery behavior. |
| `mobile/test/test-arm-translation.sh` | MOCK | Uses simulated binfmt/Waydroid paths. |

These tests are useful unit/contract tests, but they are **not** hardware proof and are excluded from release gates (see `scripts/check_claims.py` and `mobile/test/run-all-tests.sh`).

## 7. Known-Failure Registry

No tests are currently quarantined: `scripts/known-failures.json` has an empty
`entries` list. The previously failing Wi-Fi test was resolved —
`mobile/test/test-wifi.sh` now reports `12 passed, 0 failed` on three consecutive
runs; its resolution is recorded in that file with owner and evidence.

## 8. Release Gate Status

| Gate | Status |
|------|--------|
| Tag `demo-0.1` | Created |
| `STATUS.md` truth table | Present at `master-plan/STATUS.md` |
| `make release` boot gate | Active — blocks release without bootable artifact |
| `scripts/check-arch.sh` | Active — fails on x86-64 ELF in target artifacts |
| `scripts/check-boot.sh` | Active — marks demo images UNBOOTABLE |
| `make check` | Exits 0 (mock tests excluded from release gate) |
| `scripts/test-audit.py` | Prints UNIT/MOCK/QEMU/HIL/EXTERNAL counts |

## 9. Reproduction Instructions

A second person can reproduce these findings by executing:

```bash
# 1. Clone the repository
git clone <repository-url>
cd android

# 2. Verify the commit
git log --oneline -1
# Expected: 6980cb5ff220ba435e71e1ec26151e46c67f2573

# 3. Run architecture check
scripts/check-arch.sh
# Expected: exits 0 (host-built x86-64 ELFs quarantined under legacy/demo/x86-host-binaries)

# 4. Run test verification
make check
# Expected: exits 0 (mock tests excluded from release gate)

# 5. Run claim audit
python3 scripts/check_claims.py
# Expected: exits 0 (all claims qualified)

# 6. Verify demo images are quarantined
test -d legacy/demo && ls legacy/demo/*.img
# Expected: boot stubs and treble system image present
```

## 10. Phase 0 Exit Conditions

This audit is replaced only when:

1. Every claim in README/ROADMAP is linked to evidence or removed.
2. `make check` exits 0 or the known-failure list is explicit and signed.
3. Architecture and boot gates exist and block non-ARM64/non-bootable releases.
4. The failing Wi-Fi test is fixed or quarantined with an owner and expiry.
5. `python3 master-plan/scripts/plan-audit.py` exits 0.
