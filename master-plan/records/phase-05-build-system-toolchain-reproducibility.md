# Phase 5 — Build system, toolchain, reproducibility

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P05
**Gate:** build is hermetic, ARM64, deterministic, signed, and provenance-checked.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [x] | P5.1 | Pin an ARM64 cross-toolchain. a) Clang/LLVM or GCC. b) Sysroot. c) Linker. | Hello-world builds; `file` says ARM aarch64; toolchain hash recorded. `[CI]` | DONE | opencode-agent | records/evidence/P5.1-20261201T065323Z.log |
| [x] | P5.2 | Hermetic build container pinned by digest. a) No network. b) `SOURCE_DATE_EPOCH`. | `docker build` succeeds offline; image digest recorded; build hash stable. `[CI]` | DONE | opencode-agent | records/evidence/P5.2-offline-container-20261201T124720Z.log |
| [x] | P5.3 | Build all shipped components from source. | `scripts/check-provenance.sh` maps every binary to source and build log; no prebuilt binaries. `[CI]` | DONE | antigravity-agent | records/evidence/P5.3-20261201T103819Z.log |
| [ ] | P5.4 | Deterministic builds for kernel, boot, rootfs, and apps. | Two independent builds byte-identical; `diffoscope` clean; attestation signed. `[ART]` | BLOCKED | operator | records/evidence/P5.4-20261201T064330Z.log |
| [x] | P5.5 | SBOM and vulnerability scanning. | SPDX/CycloneDX SBOM generated; `grype` or `trivy` shows no critical unpatched CVE. `[CI]` | DONE | antigravity-agent | records/evidence/P5.5-20261201T114445Z.log |
| [ ] | P5.6 | Signed artifacts and provenance. a) Cosign. b) in-toto/SLSA. | `cosign verify` passes; provenance attestation exists; hashes match. `[ART]` | BLOCKED | operator | records/evidence/P5.6-20261201T064330Z.log |
| [x] | P5.7 | Cross-compile every daemon; delete x86 artifacts. | `scripts/check-arch.sh` passes; every target ELF is AArch64; no host binary in release. `[CI]` | DONE | antigravity-agent | records/evidence/P5.7-20261201T103819Z.log |
| [ ] | P5.8 | Package build system and dependency pinning. | Package rebuilds from source offline; versions pinned; no floating dependencies. `[CI]` | BLOCKED | operator | records/evidence/P21.5-toolchain-repro-20261201T124720Z.log |
| [x] | P5.9 | CI matrix: x86 unit, ARM64 QEMU, real-device HIL. | All three jobs run; QEMU boots; HIL runner reports. `[CI/HW]` | DONE | opencode-agent | records/evidence/P5.9-ci-matrix-20261201T131652Z.log |
| [ ] | P5.10 | Release signing ceremony. a) 3-of-5 multisig. b) HSM or air-gap. c) Witnesses. | Release signed by quorum; ceremony log; independent verification. `[ART]` | BLOCKED | operator | records/evidence/P5.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
