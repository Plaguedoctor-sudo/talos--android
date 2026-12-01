# TALOS / LibreMobile — Master Execution Plan

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

**Status:** Execution plan. This is not a claim that any step is complete.
**Scope:** 234 ordered steps and 146 lettered substeps, each with an artifact-based completion test.
**Total units:** 380 (234 steps + 146 substeps), under the 1,000 limit.
**Rule:** a step is done only when its test produces a reproducible artifact, log, signature, hash, or signed report. Prose, commit messages, and mock output are not evidence.

---

## 0. Brutal truth about the current repository

The repository is **not yet an operating system**. It is a demo/prototype with strong documentation, some reusable security tooling, and several claims that are currently false.

| Claim | Reality | Evidence |
|---|---|---|
| “Bare-metal ARM64 OS” | Shipped daemons are x86-64 host binaries, not ARM64. No ARM64 cross-build exists. | `file mobile/telephony/lrd-telephonyd` returns `ELF 64-bit ... x86-64`; same for the firewall and other daemons. |
| “100/100 tests pass” | `make check` currently fails: Wi-Fi suite 11/12, exit 2. | `make check` reports `Phase 14: 11 passed, 1 failed` and `7 / 8 test suites passed`. |
| “Bootable Treble GSI” | The image is a 512 MB ext4 containing host binaries and a web shell. No kernel, no Android init, no VNDK, no boot chain. | `mobile/treble/output/libredroid-arm64-treble-system.img` contains `/system/bin` x86 ELFs and HTML assets. |
| “Real telephony” | Tests assert hardcoded strings such as `5G-NR` and `LibreDroid Sovereign Mobile`. No modem is touched. | `mobile/test/test-telephony.sh`; hardcoded state in `lrd-telephonyd.c`. |
| “Defense-grade security” | No external audit, no hardware attestation, no verified boot, no real sandboxing. | Synthetic RATS vectors; PIF spoofing; mock tests. |
| “Reproducible” | Reproduces the same non-bootable demo artifact. No independent verification. | `repro/THIRD-PARTY-VERIFICATIONS.md` has zero independent verification rows. |
| “User-friendly successor” | No real phone UI, app ecosystem, updater, encryption, or daily-driver stack. | Web shell only; no Android/Linux phone framework. |
| “Tier A hardware” | Impossible on commercial phones because baseband and Wi-Fi firmware are proprietary. | `HARDWARE.md` itself admits no commercial device meets Tier A. |

**What is genuinely reusable:** ARGUS ledger code and tests, store scoring, fuzz harnesses, policy documents, hardware-matrix schema, some C IPC patterns, and reproducibility scripts after retargeting.
**What must be quarantined:** fake images, 12 KB boot stubs, mock-as-proof tests, PIF spoofing in production, and all unqualified “100% / bare-metal / bootable / defense-grade” claims.

### The only credible paths

- **Path A — Native Linux phone OS:** postmarketOS/Droidian + Phosh/Plasma + Waydroid. Best sovereignty; hardest app compatibility.
- **Path B — Hardened AOSP derivative:** GrapheneOS-like; best app compatibility and security maturity; not a true framework replacement.
- **Path C — Both, shared components:** most expensive and slowest.

**Recommendation:** Path A for the stated mission, with Android apps only in a hardened container. Do **not** claim universal GSI replacement: Android vendor boot flows and VINTF make the current “replace `system.img` on stock Android” approach technically unsound. Either ship full per-device boot images, or build a real AOSP-based GSI. The current repository mixes both and achieves neither.

---

## 1. Non-negotiable plan rules

1. **One reference device first.** No device matrix until one phone is a daily driver.
2. **No mock test counts as hardware proof.** Tests are tagged `UNIT`, `MOCK`, `QEMU`, `HIL`, or `EXTERNAL`.
3. **No PIF/Play Integrity spoofing in production.** Use open RATS attestation or honestly fail apps that require proprietary attestation.
4. **No custom crypto, telephony stack, or init system.** Use Linux, systemd/OpenRC, ModemManager, BlueZ, iwd/wpa_supplicant, PipeWire, libcamera, and Wayland.
5. **No Tier A claims on commercial phones.** Target Tier B/C and state blob dependencies.
6. **No release without a boot artifact and a signed hardware test report.**
7. **Every claim links to evidence.** A claim checker enforces this.
8. **Reproducibility means the full OS, not a demo image.**
9. **Security claims require external audit.** “Defense-grade” is prohibited until then.
10. **Kill criteria exist.** If the boot gate or funding gate fails, stop and re-plan.

Legend: `[CI]` runnable in CI; `[HW]` requires reference device; `[EXT]` requires external lab, auditor, carrier, or legal review; `[ART]` requires a signed artifact.

---

## 2. Master plan — 24 phases, 234 steps

### Phase 0 — Truth reset, claim hygiene, repository triage (P0.1–P0.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P0.1 | Freeze current state. a) Tag `demo-0.1`. b) Move fake images and boot stubs to `legacy/demo/`. c) Add `STATUS.md` truth table. | `git tag demo-0.1`; `test -f STATUS.md`; `make release` fails without a boot gate. `[ART]` |
| P0.2 | Remove or qualify every unsupported claim in README, ROADMAP, mobile README, and AI_CONTEXT. a) Add evidence links. b) Add claim checker. | `python scripts/check_claims.py` exits 0; `rg "100%|bare-metal|bootable|defense-grade"` returns only qualified statements. `[CI]` |
| P0.3 | Classify all tests. a) Tag each as UNIT, MOCK, QEMU, HIL, or EXTERNAL. b) Remove mock tests from release gates. | `scripts/test-audit.py` prints counts and labels; `make check` runs only real unit and QEMU tests. `[CI]` |
| P0.4 | Add architecture guard. | `scripts/check-arch.sh` fails on any x86-64 ELF in target artifacts; every shipped ELF is AArch64. `[CI]` |
| P0.5 | Add bootability gate. a) Require serial log. b) Require screenshot. c) Require `boot-artifact.json`. | `scripts/check-boot.sh` marks the current demo image `UNBOOTABLE`; release is blocked. `[ART]` |
| P0.6 | Fix or explicitly quarantine the failing Wi-Fi test. | `make check` exits 0; any skipped test has a signed known-failure entry with owner and expiry. `[CI]` |
| P0.7 | Publish an honest current-state audit. | `docs/CURRENT-STATE.md` links commits, commands, hashes, and failures; a second person reproduces the findings. `[ART]` |
| P0.8 | Create ADR process. a) Template. b) Decision log. c) Owner, status, and date required. | `docs/adr/0000-template.md`; `scripts/adr-check.py` exits 0. `[CI]` |
| P0.9 | Create risk register and kill criteria. | `RISKS.md` lists the top 20 risks with owner, trigger, impact, and mitigation; plan audit passes. `[ART]` |
| P0.10 | Add plan audit. a) Every step has an owner. b) Every step has a test. c) Every step has a dependency. | `scripts/plan-audit.py` exits 0 on this plan. `[CI]` |

**Phase 0 gate:** no unqualified claims; failing tests fixed or quarantined; fake artifacts archived; architecture and boot guards active. No feature work before this gate.

---

### Phase 1 — Legal entity, governance, licensing, funding (P1.1–P1.8)

| ID | Step and substeps | Completion test |
|---|---|---|
| P1.1 | Incorporate a legal entity or sign a fiscal-host agreement. a) Bank account. b) Signatories. c) Asset ownership. | Registration or fiscal-host agreement signed; bank account active; assets assigned in writing. `[EXT]` |
| P1.2 | Adopt bylaws with anti-monopoly clauses. a) No single-entity veto. b) Conflict-of-interest policy. c) Board seat cap. | Signed bylaws; lawyer review; no clause permits a single entity to block releases. `[EXT]` |
| P1.3 | License audit and compatibility matrix. a) GPL/LGPL/Apache/MIT. b) REUSE. c) SBOM. | `reuse lint` exits 0; license matrix approved; no incompatible combination. `[CI]` |
| P1.4 | Trademark search, registration, and domain ownership. | Search opinion; application filed; `TRADEMARK.md` approved; domains controlled by the foundation. `[EXT]` |
| P1.5 | Privacy and telemetry policy. a) No telemetry by default. b) Data retention. c) User rights. | `scripts/telemetry-scan.sh` finds zero analytics endpoints; policy published; legal review. `[CI]` |
| P1.6 | Security disclosure and CVE process. a) PGP key. b) 90-day policy. c) Safe harbor. | `SECURITY.md` published; PGP key verified; tabletop disclosure exercise completed. `[ART]` |
| P1.7 | Funding plan without adtech or surveillance. a) 24-month budget. b) Grants. c) Donations. | Board-approved budget; committed funding or grant pipeline; prohibited-source declaration signed. `[EXT]` |
| P1.8 | Contributor DCO and maintainer ladder. a) Two maintainers per critical subsystem. b) Review SLA. | DCO bot active; `MAINTAINERS.md` lists two maintainers per critical area; CONTRIBUTING approved. `[CI]` |

**Phase 1 gate:** legal entity or fiscal host exists; no prohibited funding; licenses clean; disclosure process live.

---

### Phase 2 — Product requirements, threat model, success metrics (P2.1–P2.8)

| ID | Step and substeps | Completion test |
|---|---|---|
| P2.1 | Define the primary user and jobs-to-be-done. a) 10 interviews. b) Persona. c) Acceptance criteria. | PRD approved; interview notes stored; acceptance criteria measurable. `[ART]` |
| P2.2 | Define v0.1 scope and non-goals. a) One device. b) Core phone functions. c) Explicit exclusions. | Signed scope document; traceability matrix from requirements to tests. `[ART]` |
| P2.3 | Threat model: STRIDE plus privacy harms. a) Assets. b) Adversaries. c) Trust boundaries. | External security review; every threat has mitigation and test. `[EXT]` |
| P2.4 | Privacy principles and data-flow diagram. a) Data minimization. b) Local-first. c) No undeclared flows. | DPIA v1; data-flow diagram reviewed; no undeclared network flow. `[ART]` |
| P2.5 | Security requirements. a) Secure boot. b) Encryption. c) Sandbox. d) Updates. e) Attestation. | Requirements-to-tests matrix; every requirement has an owner and test. `[ART]` |
| P2.6 | Regulatory, emergency, and accessibility matrix. a) Per-country rules. b) E911/112. c) WCAG 2.2 AA. | Legal matrix approved; emergency-call test plan; accessibility audit plan. `[EXT]` |
| P2.7 | Performance and battery budgets. a) Boot time. b) Idle RAM. c) Standby. | Budgets set: boot under 30 s, idle RAM under 500 MB, 24 h standby; measured on reference device. `[HW]` |
| P2.8 | Release criteria and metrics. a) Go/no-go checklist. b) Dashboard. | Metrics dashboard exists; release checklist approved; every criterion has a test. `[ART]` |

**Phase 2 gate:** threat model and requirements are testable; v0.1 scope is small enough to finish.

---

### Phase 3 — Architecture decisions and baseline selection (P3.1–P3.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P3.1 | ADR-001: product architecture. a) Native Linux plus Android compatibility. b) Hardened AOSP. c) Both. | Decision matrix; spike results; ADR accepted by maintainers. `[ART]` |
| P3.2 | ADR-002: base distribution. a) postmarketOS/Alpine. b) Droidian/Debian. c) AOSP. | Minimal image boots for each candidate; comparison report; ADR accepted. `[HW]` |
| P3.3 | ADR-003: init and system manager. a) systemd. b) OpenRC. c) Android init. | Service supervision prototype; boot log; ADR accepted. `[HW]` |
| P3.4 | ADR-004: compositor and UI stack. a) Phosh. b) Plasma Mobile. c) GNOME. | Touch shell demo on device; rotation and scaling verified; ADR accepted. `[HW]` |
| P3.5 | ADR-005: Android app strategy. a) Waydroid. b) Native only. c) Hybrid. | Waydroid boots on reference device; 20-app compatibility matrix; security review. `[HW]` |
| P3.6 | ADR-006: security model. a) SELinux/AppArmor. b) seccomp. c) Flatpak/portals. | Sandbox prototype; escape test; threat-model mapping; ADR accepted. `[HW]` |
| P3.7 | ADR-007: update model. a) A/B. b) Delta. c) Rollback. | Update and rollback on device; power-loss test; ADR accepted. `[HW]` |
| P3.8 | ADR-008: attestation. a) RATS/TPM. b) No attestation. c) Hybrid. | Real TPM quote on reference device; verifier verdict; ADR accepted. `[HW]` |
| P3.9 | ADR-009: telephony stack. a) ModemManager. b) oFono. c) Custom. | Call, SMS, and data on reference device; VoLTE status documented; ADR accepted. `[HW]` |
| P3.10 | ADR-010: app distribution. a) F-Droid fork. b) Own store. c) Both. | Signed index; install and update on device; ADR accepted. `[HW]` |

**Phase 3 gate:** architecture is decided in writing; no major component is still “to be invented”.

---

### Phase 4 — Reference hardware and lab (P4.1–P4.8)

| ID | Step and substeps | Completion test |
|---|---|---|
| P4.1 | Select two reference devices: one mainline-friendly, one Treble/Halium. | Devices purchased; bootloader unlock confirmed; matrix entries created. `[HW]` |
| P4.2 | Build hardware lab. a) Serial console. b) Remote power. c) Isolated network. d) RF shield. | Lab inventory; remote console and power work; test runbook. `[HW]` |
| P4.3 | Recovery and unbrick procedure. a) EDL/fastboot. b) Recovery image. c) Stock restore. | Each device bricked and recovered 3 times; procedure documented. `[HW]` |
| P4.4 | Vendor blob inventory and licenses. a) Source. b) License. c) Hash. d) Redistribution rights. | Per-device blob list; legal review; no unlicensed redistribution. `[EXT]` |
| P4.5 | Firmware update strategy. a) Modem. b) Wi-Fi/BT. c) GPU. d) TEE. | Versions pinned; update and rollback procedure; CVE tracking. `[HW]` |
| P4.6 | Kernel source and device tree availability. | Kernel builds from source; DTB generated; modules load; reproducible build. `[CI]` |
| P4.7 | Test fixtures. a) SIM cards. b) Wi-Fi AP. c) BT devices. d) GPS simulator. e) Camera chart. | Fixtures calibrated; automated scripts run; results stored. `[HW]` |
| P4.8 | Honest support tiers per device. | `HARDWARE.md` lists PASS/FAIL/UNTESTED for boot, calls, SMS, data, Wi-Fi, BT, camera, audio, suspend, encryption, and verified boot; each has evidence. `[ART]` |

**Phase 4 gate:** two devices recoverable; kernel source available; blob licenses reviewed; no support claim without evidence.

---

### Phase 5 — Build system, toolchain, reproducibility (P5.1–P5.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P5.1 | Pin an ARM64 cross-toolchain. a) Clang/LLVM or GCC. b) Sysroot. c) Linker. | Hello-world builds; `file` says ARM aarch64; toolchain hash recorded. `[CI]` |
| P5.2 | Hermetic build container pinned by digest. a) No network. b) `SOURCE_DATE_EPOCH`. | `docker build` succeeds offline; image digest recorded; build hash stable. `[CI]` |
| P5.3 | Build all shipped components from source. | `scripts/check-provenance.sh` maps every binary to source and build log; no prebuilt binaries. `[CI]` |
| P5.4 | Deterministic builds for kernel, boot, rootfs, and apps. | Two independent builds byte-identical; `diffoscope` clean; attestation signed. `[ART]` |
| P5.5 | SBOM and vulnerability scanning. | SPDX/CycloneDX SBOM generated; `grype` or `trivy` shows no critical unpatched CVE. `[CI]` |
| P5.6 | Signed artifacts and provenance. a) Cosign. b) in-toto/SLSA. | `cosign verify` passes; provenance attestation exists; hashes match. `[ART]` |
| P5.7 | Cross-compile every daemon; delete x86 artifacts. | `scripts/check-arch.sh` passes; every target ELF is AArch64; no host binary in release. `[CI]` |
| P5.8 | Package build system and dependency pinning. | Package rebuilds from source offline; versions pinned; no floating dependencies. `[CI]` |
| P5.9 | CI matrix: x86 unit, ARM64 QEMU, real-device HIL. | All three jobs run; QEMU boots; HIL runner reports. `[CI/HW]` |
| P5.10 | Release signing ceremony. a) 3-of-5 multisig. b) HSM or air-gap. c) Witnesses. | Release signed by quorum; ceremony log; independent verification. `[ART]` |

**Phase 5 gate:** build is hermetic, ARM64, deterministic, signed, and provenance-checked.

---

### Phase 6 — Boot chain and kernel (P6.1–P6.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P6.1 | Bootloader unlock policy per device. | Unlock and restore stock on each device; risks documented. `[HW]` |
| P6.2 | Build boot image: kernel, DTB, and initramfs. | Flash or `fastboot boot`; serial log shows kernel version; device reaches init. `[HW]` |
| P6.3 | Initramfs: decrypt root, mount, switch_root, recovery. | Encrypted root boots with correct passphrase; wrong passphrase fails; recovery shell works. `[HW]` |
| P6.4 | Kernel hardening. a) SELinux/AppArmor. b) seccomp. c) KASLR. d) stack protector. e) CFI. f) module signing. | `kconfig-hardened-check` passes; boot succeeds; hardening report signed. `[HW]` |
| P6.5 | Device tree and drivers. a) Display. b) Touch. c) Storage. d) USB. e) Charging. | Each function works; `dmesg` has no critical errors. `[HW]` |
| P6.6 | Vendor HAL compatibility if using Halium/libhybris. | Binder, hwbinder, gralloc, and camera HAL work; Waydroid boots. `[HW]` |
| P6.7 | Verified boot and AVB. a) Own keys. b) vbmeta. c) dm-verity. d) rollback index. | Tampered system image fails to boot; signed image boots; rollback protection works. `[HW]` |
| P6.8 | Recovery mode. a) Factory reset. b) OTA sideload. c) Shell. d) Wipe. | Recovery tests pass; encrypted data wipe verified; no bypass. `[HW]` |
| P6.9 | A/B fallback and bootcount. | Corrupt one slot; device boots other slot; 10/10 cycles. `[HW]` |
| P6.10 | Suspend, resume, and wake sources. | 100 suspend cycles; wake on call, alarm, and button; no lost interrupts; power measured. `[HW]` |

**Phase 6 gate:** cold boot to a shell on real hardware; recovery works; tamper detection works.

---

### Phase 7 — Minimal bootable userspace (P7.1–P7.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P7.1 | Init and service supervision. | PID 1 correct; no failed units; boot log archived. `[HW]` |
| P7.2 | Console and DRM output. | Text console works; DRM modeset works; no corruption. `[HW]` |
| P7.3 | Wayland compositor. a) Phosh/Plasma/GNOME. b) Touch. c) Rotation. | Touch shell launches; app opens; screenshot captured. `[HW]` |
| P7.4 | Input: touchscreen, buttons, keyboard, stylus. | libinput recognizes devices; gestures work; OSK appears. `[HW]` |
| P7.5 | Storage and encryption. | Reboot persistence; encrypted `/data`; `fsck` clean. `[HW]` |
| P7.6 | Networking basics. | DHCP, DNS, and ping work; no unexpected egress. `[HW]` |
| P7.7 | Package manager. | Install, remove, and update; dependency resolution; offline mode. `[HW]` |
| P7.8 | User account, login, and lock screen. | Create user; login; lock/unlock; wrong password rejected. `[HW]` |
| P7.9 | Time, locale, timezone, and NTP. | Time sync; RTC fallback; locale applied. `[HW]` |
| P7.10 | First-boot wizard and minimal apps: launcher, settings, files, terminal. | Fresh flash reaches usable home; 8-hour smoke test with no crash. `[HW]` |

**Phase 7 gate:** the device boots to a usable touch shell and survives an 8-hour smoke test.

---

### Phase 8 — Core hardware enablement (P8.1–P8.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P8.1 | Display, brightness, color, and HDR. | Brightness slider works; no flicker; color test; power measured. `[HW]` |
| P8.2 | GPU acceleration. | `glmark2` runs; UI at 60 fps; no artifacts; power measured. `[HW]` |
| P8.3 | Touch controller and gestures. | Multi-touch, edge, palm rejection, and glove test. `[HW]` |
| P8.4 | USB roles, charging, OTG, ADB, and fastboot. | USB-C roles switch; data works; charging works; no damage. `[HW]` |
| P8.5 | Battery gauge and thermal throttling. | Charge curve; temperature; suspend; 0–100% test; safety. `[HW]` |
| P8.6 | Power management. | 24 h standby; wake on call or alarm; power budget met. `[HW]` |
| P8.7 | Thermal stress. | CPU/GPU stress; no shutdown; throttling; skin temperature within limit. `[HW]` |
| P8.8 | Buttons, LEDs, and haptics. | Every button works; haptic patterns; no stuck motor. `[HW]` |
| P8.9 | Storage performance and health. | `fio` baseline; TRIM; eMMC/UFS health; no corruption after 100 reboots. `[HW]` |
| P8.10 | Factory reset and data wipe. | Wipe removes data; encryption keys destroyed; recovery attempt fails. `[HW]` |

**Phase 8 gate:** core hardware is daily-driver stable; power and thermal budgets measured.

---

### Phase 9 — Connectivity (P9.1–P9.12)

| ID | Step and substeps | Completion test |
|---|---|---|
| P9.1 | Wi-Fi station: WPA2/WPA3, hidden, enterprise. | Connect to 10 APs; WPA3 and EAP tested; reconnect works. `[HW]` |
| P9.2 | Wi-Fi MAC randomization. | MAC changes per network; no persistent identifier leak. `[HW]` |
| P9.3 | Wi-Fi hotspot and tethering. | AP mode; DHCP; NAT; client isolation; IPv6. `[HW]` |
| P9.4 | Bluetooth: pairing, audio, and HID. | 10 devices; A2DP/HFP; reconnect; power measurement. `[HW]` |
| P9.5 | BLE privacy and MAC rotation. | Address rotation; scanner cannot track; test report. `[HW]` |
| P9.6 | Modem bring-up. | Modem detected; SIM read; signal; operator; data. `[HW]` |
| P9.7 | Cellular data, APN, IPv4/IPv6, and roaming. | 3 carriers; speed; roaming; captive portal. `[HW]` |
| P9.8 | SMS and MMS. | 100 SMS; MMS; group; Unicode; storage. `[HW]` |
| P9.9 | Voice calls: CS fallback, VoLTE, and VoWiFi. | 100 calls; audio; handover; emergency; logs. `[HW/EXT]` |
| P9.10 | IMS, VoLTE, and VoWiFi configuration. | Carrier lab; IMS registration; call quality; fallback. `[EXT]` |
| P9.11 | GNSS and NFC. | GPS fix and toggle; NFC read and HCE; no background access. `[HW]` |
| P9.12 | Connectivity privacy audit. | Packet capture shows no unsolicited traffic; IMEI/IMSI exposure audit. `[HW]` |

**Phase 9 gate:** calls, SMS, data, Wi-Fi, and Bluetooth work on the reference device. If VoLTE is not certified, say so; do not claim it.

---

### Phase 10 — Audio, camera, sensors, biometrics (P10.1–P10.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P10.1 | Audio playback and capture. | Speaker, headphones, mic, and call audio; no echo. `[HW]` |
| P10.2 | Audio routing and policy. | Headset detection; BT audio; VoIP; volume. `[HW]` |
| P10.3 | Camera capture. | Photo/video; focus; exposure; 4K; no green frames. `[HW]` |
| P10.4 | Camera privacy. | LED indicator; hardware kill; permission denial; audit log. `[HW]` |
| P10.5 | Sensors: accelerometer, gyro, magnetometer, ALS, and proximity. | Readings; auto-rotate; screen-off on call; compass. `[HW]` |
| P10.6 | Sensor privacy. | No background access; synthetic data only when allowed; audit. `[HW]` |
| P10.7 | Haptics and vibration. | Patterns; intensity; no stuck. `[HW]` |
| P10.8 | Fingerprint and face biometrics. | Enroll; unlock; spoof test; fallback; secure storage. `[HW]` |
| P10.9 | Biometric data protection. | No raw biometrics; TEE/secure element; revocation. `[HW]` |
| P10.10 | Audio and camera latency and power. | Audio under 100 ms; camera under 1 s; power measured. `[HW]` |

**Phase 10 gate:** multimedia and sensors are usable; privacy indicators are real, not simulated.

---

### Phase 11 — Security architecture (P11.1–P11.12)

| ID | Step and substeps | Completion test |
|---|---|---|
| P11.1 | Security architecture document. | External review; every asset and threat mapped. `[EXT]` |
| P11.2 | Kernel hardening. | `kconfig-hardened-check`; exploit mitigations; sandbox escape test. `[HW]` |
| P11.3 | Application sandboxing. | App cannot read another app’s data; portals prompt; test report. `[HW]` |
| P11.4 | Permission model. | Runtime prompts; deny/allow; audit log. `[HW]` |
| P11.5 | Privilege separation for daemons. | No root daemons; capabilities minimized; exploit test. `[HW]` |
| P11.6 | Key management. | TPM/secure element; disk encryption; app keys; revocation. `[HW]` |
| P11.7 | Secure and verified boot. | Tamper test; unsigned boot fails; key rotation. `[HW]` |
| P11.8 | Update security. | Malicious update rejected; anti-rollback; freeze attack test. `[HW]` |
| P11.9 | Memory safety. | Fuzz targets; static analysis; no crashes. `[CI]` |
| P11.10 | Exploit mitigations. | `checksec`; ASLR/PIE/RELRO/canaries/CFI; bypass tests. `[HW]` |
| P11.11 | Egress firewall. | Default deny; kill switch; packet capture. `[HW]` |
| P11.12 | Audit logging and intrusion detection. | Tamper-evident logs; alert test; no secrets. `[HW]` |

**Phase 11 gate:** security model is implemented and tested; external audit scheduled. Do not use “defense-grade” before the audit.

---

### Phase 12 — Privacy architecture (P12.1–P12.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P12.1 | Data-flow inventory. | Every network flow documented; no undeclared flow. `[ART]` |
| P12.2 | No telemetry, ads, or unique IDs. | Static and dynamic scan; network capture; no identifiers. `[CI/HW]` |
| P12.3 | DNS privacy. | DoT/DoH; no leaks; captive portal handling. `[HW]` |
| P12.4 | Per-app egress policy. | Default deny; allowlist; leak test. `[HW]` |
| P12.5 | Tor and VPN integration. | Traffic routed; DNS; IPv6; kill switch. `[HW]` |
| P12.6 | MAC, IMEI, and IMSI exposure audit. | Rotation; no persistent ID; baseband audit. `[HW]` |
| P12.7 | Sensor and camera indicators. | Hardware kill; LED; permission; audit. `[HW]` |
| P12.8 | Location privacy. | Coarse/fine; deny; no Wi-Fi scan leak. `[HW]` |
| P12.9 | Tracker blocking and privacy score. | Blocklists; scoring; update; false-positive test. `[CI]` |
| P12.10 | Independent privacy audit. | External audit; findings closed; public report. `[EXT]` |

**Phase 12 gate:** privacy claims are backed by packet captures and an external audit.

---

### Phase 13 — Data protection (P13.1–P13.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P13.1 | Full-disk or file-based encryption. | Boot requires unlock; data inaccessible at rest; performance measured. `[HW]` |
| P13.2 | Hardware-backed keys. | TPM/SE; brute-force resistance; key rotation. `[HW]` |
| P13.3 | Lock screen and authentication. | PIN/password/biometric; rate limiting; wipe after attempts. `[HW]` |
| P13.4 | Duress and decoy profiles, only if legally safe. | Plausible deniability; no data leak; legal review. `[EXT]` |
| P13.5 | Backup and restore. | Encrypted; integrity; no cloud by default. `[HW]` |
| P13.6 | Secure delete and factory reset. | Recovery attempt fails; keys destroyed. `[HW]` |
| P13.7 | App data isolation and scoped storage. | Cross-app access denied; permissions enforced. `[HW]` |
| P13.8 | Secrets management. | Keyring; no plaintext; hardware-backed. `[HW]` |
| P13.9 | USB and anti-forensics. | Locked USB blocked; brute-force test; cold-boot test. `[HW]` |
| P13.10 | Data export and portability. | Contacts and photos export; standard formats; no lock-in. `[HW]` |

**Phase 13 gate:** stolen-device and forensic tests fail to recover user data.

---

### Phase 14 — ARGUS trust spine (P14.1–P14.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P14.1 | Define ledger scope, schema, and privacy impact. | DPIA; no sensitive payloads; schema approved. `[ART]` |
| P14.2 | Integrate with boot, auth, network, and updates. | Events recorded; no gaps; replay test. `[HW]` |
| P14.3 | Measure performance. | Under 5% CPU; under 50 MB RAM; no battery regression. `[HW]` |
| P14.4 | Tamper-evidence verification. | Tamper test; verifier detects; independent check. `[CI]` |
| P14.5 | Key and epoch rotation. | Forward secrecy; compromise test; rotation. `[CI]` |
| P14.6 | Privacy-preserving proofs. | No metadata leakage; audit. `[EXT]` |
| P14.7 | Export and third-party verifier. | Bundle exported; verifier passes; reproducible. `[CI]` |
| P14.8 | Incident response integration. | Anomaly alert; playbook; drill. `[HW]` |
| P14.9 | Legal and compliance review. | DPIA; retention; lawful basis. `[EXT]` |
| P14.10 | External audit of ARGUS. | Audit report; findings closed. `[EXT]` |

**Phase 14 gate:** ARGUS is integrated and audited; no claim that it logs “every packet” unless proven.

---

### Phase 15 — UI/UX and core apps (P15.1–P15.12)

| ID | Step and substeps | Completion test |
|---|---|---|
| P15.1 | Design system and UX principles. | Tokens; accessibility; user testing. `[ART]` |
| P15.2 | Shell, launcher, app grid, and search. | Launch apps; search; gestures; performance. `[HW]` |
| P15.3 | Settings app. | All settings functional; search; no dead ends. `[HW]` |
| P15.4 | Phone app. | Call lifecycle; emergency; SIM; Bluetooth; accessibility. `[HW]` |
| P15.5 | Messaging app. | SMS/MMS; group; attachments; encryption if offered. `[HW]` |
| P15.6 | Camera app. | Photo/video; permission; privacy indicator. `[HW]` |
| P15.7 | Gallery. | Import/view/edit/share; no cloud. `[HW]` |
| P15.8 | Browser. | Privacy settings; tracker blocking; sandbox; updates. `[HW]` |
| P15.9 | Files. | Browse/copy/permissions/USB; no data loss. `[HW]` |
| P15.10 | Keyboard/OSK. | Layouts; privacy; accessibility. `[HW]` |
| P15.11 | Notifications and quick settings. | Delivery; lock-screen privacy; DND; actions. `[HW]` |
| P15.12 | Usability testing. | 20 users; task success; SUS score; issues fixed. `[EXT]` |

**Phase 15 gate:** a non-technical user can make a call, send a message, take a photo, and change settings without a terminal.

---

### Phase 16 — Android app compatibility (P16.1–P16.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P16.1 | Strategy ADR: Waydroid vs native vs both. | Prototype; compatibility matrix; ADR accepted. `[ART]` |
| P16.2 | Waydroid bring-up. | Container boots; install APK; run 20 apps. `[HW]` |
| P16.3 | Binder, gralloc, audio, and camera integration. | Graphics, camera, audio, and sensors work; no crash. `[HW]` |
| P16.4 | GPU acceleration and video decode. | 60 fps UI; video; games; power measured. `[HW]` |
| P16.5 | Network isolation for Android apps. | Per-app firewall; no host access; DNS; leak test. `[HW]` |
| P16.6 | File sharing and intents. | Share files; open links; permissions; no escape. `[HW]` |
| P16.7 | Container hardening. | Escape test; seccomp; SELinux; no root. `[HW]` |
| P16.8 | Remove PIF/Play Integrity spoofing from production. | `rg pif` finds no production path; apps fail honestly with user warning. `[CI]` |
| P16.9 | Open attestation alternative. | RATS verifier; app integration; no spoofing. `[HW]` |
| P16.10 | Compatibility and performance suite. | Top 100 apps; pass/fail; overhead; battery. `[HW]` |

**Phase 16 gate:** Android compatibility is honest and isolated. If an app requires proprietary attestation, it fails; you do not lie to it.

---

### Phase 17 — App store and distribution (P17.1–P17.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P17.1 | Store policy and inclusion criteria. | Policy published; legal review; FOSS-only or clearly labeled non-free. `[ART]` |
| P17.2 | F-Droid fork and index. | Index builds; signed; app install and update. `[HW]` |
| P17.3 | Reproducible app builds. | Rebuild 20 apps; hash matches; deterministic build log. `[CI]` |
| P17.4 | Privacy scoring v2. | Scoring; trackers; permissions; explainability; false-positive test. `[CI]` |
| P17.5 | Malware scanning and manual review. | Malware samples detected; review process documented. `[CI]` |
| P17.6 | Signing and key custody. | 3-of-5 multisig; HSM or air-gap; rotation; revocation. `[ART]` |
| P17.7 | Update metadata and anti-rollback. | Signed metadata; rollback rejected; freeze attack test. `[HW]` |
| P17.8 | Mirrors and availability. | 3 mirrors; consistency; Tor access; failover test. `[EXT]` |
| P17.9 | Developer onboarding and SDK. | Docs; sample app; CI; signing instructions; 5 external developers complete. `[ART]` |
| P17.10 | Store audit. | External review of supply chain and policy; findings closed. `[EXT]` |

**Phase 17 gate:** users can install and update vetted apps without Google, and every app has a reproducible build or an explicit trust caveat.

---

### Phase 18 — Update system (P18.1–P18.8)

| ID | Step and substeps | Completion test |
|---|---|---|
| P18.1 | OTA architecture. a) A/B. b) Recovery. c) Delta. | Update on device; rollback; power-loss test. `[HW]` |
| P18.2 | Signed metadata and verification. | Tampered update rejected; key rotation tested. `[HW]` |
| P18.3 | Delta updates and bandwidth. | 10 updates; size and time measured; no corruption. `[HW]` |
| P18.4 | Rollback protection and anti-downgrade. | Downgrade rejected; rollback index verified. `[HW]` |
| P18.5 | Staged rollout without telemetry. | Canary rollout; opt-in crash reports; no tracking. `[HW]` |
| P18.6 | Update server and mirrors. | Availability; consistency; TLS; no user logging. `[EXT]` |
| P18.7 | End-of-life policy. | EOL notice; final signed update; archive preserved. `[ART]` |
| P18.8 | Emergency security updates. | 72-hour patch drill; signed; tested; published. `[ART]` |

**Phase 18 gate:** a signed update can be delivered, verified, applied, and rolled back without bricking the device.

---

### Phase 19 — Telephony certification and regulatory (P19.1–P19.8)

| ID | Step and substeps | Completion test |
|---|---|---|
| P19.1 | Carrier certification plan. | Lab entry; test cases; carrier contacts. `[EXT]` |
| P19.2 | Emergency calling (911/112). | Coordinated PSAP test; location; fallback; logs. `[EXT]` |
| P19.3 | VoLTE and VoWiFi certification. | Carrier IMS registration; handover; E911; logs. `[EXT]` |
| P19.4 | Radio, EMC, and SAR certification. | Lab reports; CE/FCC equivalents; no unresolved failure. `[EXT]` |
| P19.5 | Battery and charging safety certification. | UN38.3; IEC 62368; thermal report. `[EXT]` |
| P19.6 | Accessibility compliance. | EAA/ADA review; screen reader; hearing aid; motor access. `[EXT]` |
| P19.7 | Privacy and regulatory compliance. | DPIA; GDPR/CCPA review; data-subject rights process. `[EXT]` |
| P19.8 | Warranty and support. | RMA process; spare parts; public repair guides. `[ART]` |

**Phase 19 gate:** the device can legally be sold or distributed in the target market, including emergency calling. If not, it is not a phone product.

---

### Phase 20 — Testing and audit (P20.1–P20.12)

| ID | Step and substeps | Completion test |
|---|---|---|
| P20.1 | Test strategy and pyramid. | Test plan; coverage targets; owners. `[ART]` |
| P20.2 | Unit tests on real code. | Critical coverage above 70%; mutation testing report. `[CI]` |
| P20.3 | QEMU integration tests. | Boot, services, network, and storage tests pass. `[CI]` |
| P20.4 | Hardware-in-the-loop tests. | Real device; automated; 100 cycles. `[HW]` |
| P20.5 | End-to-end user journeys. | Calls, SMS, photos, updates, and recovery pass. `[HW]` |
| P20.6 | Fuzzing with coverage guidance. | 24 hours per target; no crashes; coverage report. `[CI]` |
| P20.7 | Static analysis and code review. | clang-tidy and Coverity; zero critical findings. `[CI]` |
| P20.8 | Dependency and supply-chain scanning. | SBOM; CVE scan; no critical unpatched issue. `[CI]` |
| P20.9 | Penetration testing. | External pen test; findings closed. `[EXT]` |
| P20.10 | Privacy audit. | External audit; no undeclared flows. `[EXT]` |
| P20.11 | Cryptography review. | External review; no custom crypto. `[EXT]` |
| P20.12 | Soak and reliability testing. | 7-day soak; no leak; no crash; battery stable. `[HW]` |

**Phase 20 gate:** external audit and hardware soak pass; no release with open critical findings.

---

### Phase 21 — Reproducibility and supply chain (P21.1–P21.8)

| ID | Step and substeps | Completion test |
|---|---|---|
| P21.1 | Full OS reproducible build. | Two independent builds byte-identical for all artifacts. `[CI]` |
| P21.2 | Independent rebuild by an external party. | Third-party attestation; public verification ledger row. `[EXT]` |
| P21.3 | Source availability for every component. | No missing source; build scripts; licenses; source archive. `[ART]` |
| P21.4 | Binary blob policy and isolation. | Blob inventory; legal review; user consent; isolated from free components. `[EXT]` |
| P21.5 | Toolchain reproducibility. | Pinned toolchain; hash; offline build. `[CI]` |
| P21.6 | Build-environment attestation. | Container digest; provenance; signed. `[ART]` |
| P21.7 | Release-artifact transparency. | Hashes; signatures; SBOM; diffoscope report. `[ART]` |
| P21.8 | Long-term source archival. | Source archive in Software Heritage or equivalent; 10-year retention. `[EXT]` |

**Phase 21 gate:** a stranger can rebuild the release and verify the hashes without trusting project infrastructure.

---

### Phase 22 — Release engineering, pilot, and support (P22.1–P22.10)

| ID | Step and substeps | Completion test |
|---|---|---|
| P22.1 | Release checklist and versioning. | Checklist; semantic versioning; changelog. `[ART]` |
| P22.2 | Beta pilot with 50 users. | Recruitment; informed consent; feedback; crash reports. `[EXT]` |
| P22.3 | Installer and flashing tool. | 20 users flash successfully; brick rate recorded; recovery works. `[HW]` |
| P22.4 | Documentation and support. | Docs; FAQ; forum; response-time SLA. `[ART]` |
| P22.5 | Telemetry-free crash reporting. | Opt-in; local-first; no PII; user preview. `[HW]` |
| P22.6 | Community governance in practice. | Contributors; maintainers; elections; meeting minutes. `[ART]` |
| P22.7 | Security response team. | On-call; SLA; CVE process; drill completed. `[ART]` |
| P22.8 | Distribution legal compliance. | Licenses; export control; privacy; trademark; redistribution rights. `[EXT]` |
| P22.9 | v1.0 release criteria. | All gates pass; external audit; signed release. `[ART]` |
| P22.10 | Post-release review. | Retrospective; metrics; fixes scheduled. `[ART]` |

**Phase 22 gate:** v1.0 is signed, reproducible, supported, and legally distributable.

---

### Phase 23 — Ecosystem, developers, and long-term (P23.1–P23.8)

| ID | Step and substeps | Completion test |
|---|---|---|
| P23.1 | Developer documentation and SDK. | Sample app; docs; CI; 10 external developers build apps. `[ART]` |
| P23.2 | Native app toolkit. | GTK/Qt/Flutter; 10 apps; touch performance. `[HW]` |
| P23.3 | PWA support. | Install; offline; notifications; uninstall. `[HW]` |
| P23.4 | Android app developer outreach. | 20 apps tested; compatibility report; no spoofing. `[EXT]` |
| P23.5 | Hardware partner program. | 2 partners; certification; no veto power. `[EXT]` |
| P23.6 | Education and community. | Workshops; documentation; contributor growth. `[ART]` |
| P23.7 | Long-term governance and succession. | Board; bylaws; key custody; succession plan. `[EXT]` |
| P23.8 | Vision and technology watch. | Roadmap; RISC-V; post-quantum; annual review. `[ART]` |

**Phase 23 gate:** the project can survive its founders and continue to ship without a single point of control.

---

## 3. Phase gates and ordering

| Gate | After phase | Go criteria | No-go action |
|---|---|---|---|
| G0 | Phase 0 | Claims truthful; failing tests fixed or quarantined; arch and boot guards active. | Stop feature work and fix evidence. |
| G1 | Phase 4 | Two reference devices recoverable; kernel source; blob licenses reviewed. | Do not promise support; choose different hardware. |
| G2 | Phase 7 | Cold boot to touch shell on real hardware; 8-hour smoke pass. | Pivot architecture or hardware. |
| G3 | Phase 10 | Calls, SMS, data, Wi-Fi, BT, audio, camera, suspend work. | Device is a tablet or dev board, not a phone. |
| G4 | Phase 14 | Security and privacy baseline tested; external audit scheduled. | No “secure” or “private” marketing. |
| G5 | Phase 18 | OTA, store, and Android compatibility work; PIF removed. | No v1.0; stay beta. |
| G6 | Phase 20 | External audit and 7-day soak pass. | No release. |
| G7 | Phase 22 | v1.0 signed, reproducible, supported, legal. | Stay beta and state limitations. |

**Critical path:** P4 hardware → P6 boot → P7 userspace → P9 telephony → P11/P12 security/privacy → P18 updates → P20 audit → P22 release.

---

## 4. Timeline and staffing reality

- **1–3 people:** 3–4 years to a credible v0.1 on one device; 6–8+ years to v1.0; likely underfunded. A one-person “Android successor” is not credible as a secure daily-driver phone.
- **10–20 full-time people:** 18–30 months to v0.1; 4–5 years to v1.0; estimated $20–50M.
- **50–100 people plus partners:** 2–3 years to v0.1; 4–6 years to a mature ecosystem; estimated $100M+.
- **Largest risks:** baseband firmware and VoLTE certification, bootloader locks, app ecosystem, security audit, supply-chain compromise, legal/trademark, funding, and maintainer burnout.

These are planning estimates, not promises. Hardware certification and carrier testing can slip by quarters.

---

## 5. First 30 days

1. Tag `demo-0.1`; write `STATUS.md`; archive fake images.
2. Run `make check`; record the failure; fix or quarantine Wi-Fi.
3. Add architecture and bootability guards.
4. Decide Path A, B, or C; write ADR-001.
5. Choose one reference device; buy it.
6. Remove PIF from production paths.
7. Replace mock-as-proof tests with unit tests and a HIL plan.
8. Build an ARM64 cross-toolchain and boot a hello-world initramfs in QEMU.
9. Write threat model v1 and data-flow diagram.
10. Start legal entity or fiscal-host process and funding plan.

---

## 6. Decisions required before coding

1. **Architecture:** Path A (native Linux), Path B (hardened AOSP), or Path C (both)?
2. **Reference device:** which exact model, and is its bootloader unlockable and recoverable?
3. **Android apps:** mandatory for v1, or optional container after v1?
4. **Legal/funding:** foundation, fiscal host, or informal project? Who holds keys?
5. **Market:** which countries and carriers must certify emergency calling and VoLTE?
6. **Blob tolerance:** Tier B/C with proprietary firmware, or wait for open hardware?
7. **Name:** keep TALOS/LibreMobile or rename before trademark work?

No plan survives contact with hardware. Update this plan at every gate; never silently weaken a test.
