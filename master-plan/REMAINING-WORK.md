# Remaining Work Register

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> Generated from `TRACKER.csv` by `master-plan/scripts/generate-remaining-work.py`.
> Do not hand-edit this file; update tracker notes and regenerate.

## Summary

- Total steps: 234 — DONE: 33 — remaining: 201.
- Partial progress recorded: 23 (still BLOCKED; completion tests not fully met).
- By blocker class: HW 124, EXT 36, ART 32, CI 8, other 1.
- Attached device `R9ZX805CYKX` (SM-M145F) is bootloader-locked with AVB green;
  it can run cross-built AArch64 daemons over ADB but cannot boot a TALOS image.

## Partial progress (completion test not yet fully met)

| ID | Phase | Evidence | Remaining action |
| :--- | :---: | :--- | :--- |
| P1.3 | 1 | `records/evidence/P1.3-license-matrix-20261201T131834Z.log` | legal review, signed approval, upstream license text archive and per-blob license evidence. |
| P1.5 | 1 | `records/evidence/telemetry-scan-20261201T131732Z.log` | publish privacy policy, obtain legal review and capture network traffic from a TALOS-booted device. |
| P1.8 | 1 | `records/evidence/P5.9-ci-matrix-20261201T131652Z.log` | activate DCO bot, name two maintainers per critical subsystem and approve CONTRIBUTING. |
| P2.7 | 2 | `records/evidence/device-probe-20261201T131623Z.log` | measure boot time, idle RAM and standby drain on an unlocked reference device running TALOS. |
| P4.1 | 4 | `records/evidence/device-probe-20261201T131623Z.log` | confirm bootloader unlock on the mainline-friendly device and add both matrix entries with lab reports. |
| P4.2 | 4 | `records/evidence/device-probe-20261201T131623Z.log` | build a lab with serial console, remote power and isolated network. |
| P4.3 | 4 | `records/evidence/device-probe-20261201T131623Z.log` | obtain an unlocked device, recovery image and complete an EDL/fastboot unbrick drill. |
| P4.7 | 4 | `records/evidence/device-probe-20261201T131623Z.log` | acquire SIM cards, Wi-Fi AP, BT peripherals and GPS simulator and run the fixture suite under TALOS. |
| P5.8 | 5 | `records/evidence/P21.5-toolchain-repro-20261201T124720Z.log` | add package build definitions with pinned versions and rebuild every shipped package offline. |
| P8.4 | 8 | `records/evidence/P20.4-hil-device-100cycles-20261201T124720Z.log` | test USB-C role switching, OTG and fastboot on an unlocked device. |
| P8.5 | 8 | `records/evidence/device-probe-20261201T131623Z.log` | measure battery gauge accuracy and thermal throttling under TALOS on a reference device. |
| P9.4 | 9 | `records/evidence/device-probe-20261201T131623Z.log` | pair BT audio/HID devices and verify profiles under TALOS. |
| P9.6 | 9 | `records/evidence/device-probe-20261201T131623Z.log` | bring up ModemManager/QMI under a TALOS image and verify real call/SMS/data. |
| P10.5 | 10 | `records/evidence/device-probe-20261201T131623Z.log` | validate IIO readings, auto-rotate, proximity blanking and compass under TALOS. |
| P11.6 | 11 | `records/evidence/device-probe-20261201T131623Z.log` | implement and test SE/TPM-backed key generation, storage, rotation and destruction under TALOS. |
| P11.11 | 11 | `records/evidence/P20.4-hil-device-100cycles-20261201T124720Z.log` | deploy default-deny nftables ruleset and prove it with packet capture on TALOS. |
| P12.2 | 12 | `records/evidence/telemetry-scan-20261201T131732Z.log` | packet capture on a TALOS-booted device and IMEI/IMSI baseband exposure audit. |
| P12.3 | 12 | `records/evidence/telemetry-scan-20261201T131732Z.log` | run DoT/DoH leak test and captive-portal handling test on a TALOS image. |
| P12.6 | 12 | `records/evidence/telemetry-scan-20261201T131732Z.log` | test MAC rotation per network and audit baseband IMEI/IMSI exposure. |
| P13.2 | 13 | `records/evidence/device-probe-20261201T131623Z.log` | generate SE/TPM-backed keys, prove brute-force resistance and rotate keys under TALOS. |
| P20.1 | 20 | `records/evidence/P5.9-ci-matrix-20261201T131652Z.log` | approve and sign a test plan with coverage targets and named owners. |
| P20.6 | 20 | `records/evidence/P20.6-fuzz-coverage-20261201T133010Z.log` | 24 hours per target with a consolidated coverage report and no crashes before this step can be DONE. |
| P21.3 | 21 | `records/evidence/P5.3-20261201T103819Z.log` | publish a complete source archive with licenses for every component and verify no missing source. |

## Hardware / HIL (locked device or missing lab) (109)

| ID | Step | Next action |
| :--- | :--- | :--- |
| P3.2 | ADR-002: base distribution. a) postmarketOS/Alpine. b) Droidian/Debian. c) AOSP. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.3 | ADR-003: init and system manager. a) systemd. b) OpenRC. c) Android init. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.4 | ADR-004: compositor and UI stack. a) Phosh. b) Plasma Mobile. c) GNOME. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.5 | ADR-005: Android app strategy. a) Waydroid. b) Native only. c) Hybrid. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.6 | ADR-006: security model. a) SELinux/AppArmor. b) seccomp. c) Flatpak/portals. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.7 | ADR-007: update model. a) A/B. b) Delta. c) Rollback. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.8 | ADR-008: attestation. a) RATS/TPM. b) No attestation. c) Hybrid. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.9 | ADR-009: telephony stack. a) ModemManager. b) oFono. c) Custom. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P3.10 | ADR-010: app distribution. a) F-Droid fork. b) Own store. c) Both. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P4.5 | Firmware update strategy. a) Modem. b) Wi-Fi/BT. c) GPU. d) TEE. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.1 | Bootloader unlock policy per device. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.2 | Build boot image: kernel, DTB, and initramfs. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.3 | Initramfs: decrypt root, mount, switch_root, recovery. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.4 | Kernel hardening. a) SELinux/AppArmor. b) seccomp. c) KASLR. d) stack protector. e) CFI. f) module signing. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.5 | Device tree and drivers. a) Display. b) Touch. c) Storage. d) USB. e) Charging. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.6 | Vendor HAL compatibility if using Halium/libhybris. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.7 | Verified boot and AVB. a) Own keys. b) vbmeta. c) dm-verity. d) rollback index. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.8 | Recovery mode. a) Factory reset. b) OTA sideload. c) Shell. d) Wipe. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.9 | A/B fallback and bootcount. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P6.10 | Suspend, resume, and wake sources. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.1 | Init and service supervision. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.2 | Console and DRM output. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.3 | Wayland compositor. a) Phosh/Plasma/GNOME. b) Touch. c) Rotation. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.4 | Input: touchscreen, buttons, keyboard, stylus. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.5 | Storage and encryption. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.6 | Networking basics. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.7 | Package manager. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.8 | User account, login, and lock screen. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.9 | Time, locale, timezone, and NTP. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P7.10 | First-boot wizard and minimal apps: launcher, settings, files, terminal. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.1 | Display, brightness, color, and HDR. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.2 | GPU acceleration. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.3 | Touch controller and gestures. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.6 | Power management. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.7 | Thermal stress. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.8 | Buttons, LEDs, and haptics. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.9 | Storage performance and health. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P8.10 | Factory reset and data wipe. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.1 | Wi-Fi station: WPA2/WPA3, hidden, enterprise. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.2 | Wi-Fi MAC randomization. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.3 | Wi-Fi hotspot and tethering. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.5 | BLE privacy and MAC rotation. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.7 | Cellular data, APN, IPv4/IPv6, and roaming. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.8 | SMS and MMS. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.11 | GNSS and NFC. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P9.12 | Connectivity privacy audit. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.1 | Audio playback and capture. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.2 | Audio routing and policy. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.3 | Camera capture. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.4 | Camera privacy. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.6 | Sensor privacy. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.7 | Haptics and vibration. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.8 | Fingerprint and face biometrics. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.9 | Biometric data protection. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P10.10 | Audio and camera latency and power. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.2 | Kernel hardening. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.3 | Application sandboxing. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.4 | Permission model. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.5 | Privilege separation for daemons. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.7 | Secure and verified boot. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.8 | Update security. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.10 | Exploit mitigations. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P11.12 | Audit logging and intrusion detection. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P12.4 | Per-app egress policy. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P12.5 | Tor and VPN integration. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P12.7 | Sensor and camera indicators. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P12.8 | Location privacy. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.1 | Full-disk or file-based encryption. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.3 | Lock screen and authentication. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.5 | Backup and restore. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.6 | Secure delete and factory reset. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.7 | App data isolation and scoped storage. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.8 | Secrets management. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.9 | USB and anti-forensics. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P13.10 | Data export and portability. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P14.2 | Integrate with boot, auth, network, and updates. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P14.3 | Measure performance. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P14.8 | Incident response integration. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.2 | Shell, launcher, app grid, and search. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.3 | Settings app. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.4 | Phone app. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.5 | Messaging app. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.6 | Camera app. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.7 | Gallery. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.8 | Browser. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.9 | Files. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.10 | Keyboard/OSK. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P15.11 | Notifications and quick settings. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.2 | Waydroid bring-up. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.3 | Binder, gralloc, audio, and camera integration. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.4 | GPU acceleration and video decode. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.5 | Network isolation for Android apps. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.6 | File sharing and intents. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.7 | Container hardening. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.9 | Open attestation alternative. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P16.10 | Compatibility and performance suite. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P17.2 | F-Droid fork and index. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P17.7 | Update metadata and anti-rollback. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P18.1 | OTA architecture. a) A/B. b) Recovery. c) Delta. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P18.2 | Signed metadata and verification. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P18.3 | Delta updates and bandwidth. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P18.4 | Rollback protection and anti-downgrade. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P18.5 | Staged rollout without telemetry. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P20.5 | End-to-end user journeys. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P20.12 | Soak and reliability testing. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P22.3 | Installer and flashing tool. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P22.5 | Telemetry-free crash reporting. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P23.2 | Native app toolkit. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |
| P23.3 | PWA support. | Run on an unlocked reference device with a TALOS image; the attached device is bootloader-locked. |

## External party (auditor, regulator, carrier, legal) (36)

| ID | Step | Next action |
| :--- | :--- | :--- |
| P1.1 | Incorporate a legal entity or sign a fiscal-host agreement. a) Bank account. b) Signatories. c) Asset ownership. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P1.2 | Adopt bylaws with anti-monopoly clauses. a) No single-entity veto. b) Conflict-of-interest policy. c) Board seat cap. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P1.4 | Trademark search, registration, and domain ownership. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P1.7 | Funding plan without adtech or surveillance. a) 24-month budget. b) Grants. c) Donations. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P2.3 | Threat model: STRIDE plus privacy harms. a) Assets. b) Adversaries. c) Trust boundaries. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P2.6 | Regulatory, emergency, and accessibility matrix. a) Per-country rules. b) E911/112. c) WCAG 2.2 AA. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P4.4 | Vendor blob inventory and licenses. a) Source. b) License. c) Hash. d) Redistribution rights. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P9.10 | IMS, VoLTE, and VoWiFi configuration. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P11.1 | Security architecture document. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P12.10 | Independent privacy audit. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P13.4 | Duress and decoy profiles, only if legally safe. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P14.6 | Privacy-preserving proofs. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P14.9 | Legal and compliance review. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P14.10 | External audit of ARGUS. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P15.12 | Usability testing. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P17.8 | Mirrors and availability. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P17.10 | Store audit. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P18.6 | Update server and mirrors. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P19.1 | Carrier certification plan. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P19.2 | Emergency calling (911/112). | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P19.3 | VoLTE and VoWiFi certification. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P19.4 | Radio, EMC, and SAR certification. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P19.5 | Battery and charging safety certification. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P19.6 | Accessibility compliance. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P19.7 | Privacy and regulatory compliance. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P20.9 | Penetration testing. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P20.10 | Privacy audit. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P20.11 | Cryptography review. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P21.2 | Independent rebuild by an external party. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P21.4 | Binary blob policy and isolation. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P21.8 | Long-term source archival. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P22.2 | Beta pilot with 50 users. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P22.8 | Distribution legal compliance. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P23.4 | Android app developer outreach. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P23.5 | Hardware partner program. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |
| P23.7 | Long-term governance and succession. | Obtain a signed report or approval from an external party; no in-repo action can satisfy this step. |

## Artifact / human sign-off (30)

| ID | Step | Next action |
| :--- | :--- | :--- |
| P1.6 | Security disclosure and CVE process. a) PGP key. b) 90-day policy. c) Safe harbor. | Produce the required artifact and obtain named human sign-off. |
| P2.1 | Define the primary user and jobs-to-be-done. a) 10 interviews. b) Persona. c) Acceptance criteria. | Produce the required artifact and obtain named human sign-off. |
| P2.2 | Define v0.1 scope and non-goals. a) One device. b) Core phone functions. c) Explicit exclusions. | Produce the required artifact and obtain named human sign-off. |
| P2.4 | Privacy principles and data-flow diagram. a) Data minimization. b) Local-first. c) No undeclared flows. | Produce the required artifact and obtain named human sign-off. |
| P2.5 | Security requirements. a) Secure boot. b) Encryption. c) Sandbox. d) Updates. e) Attestation. | Produce the required artifact and obtain named human sign-off. |
| P2.8 | Release criteria and metrics. a) Go/no-go checklist. b) Dashboard. | Produce the required artifact and obtain named human sign-off. |
| P5.4 | Deterministic builds for kernel, boot, rootfs, and apps. | Produce the required artifact and obtain named human sign-off. |
| P5.6 | Signed artifacts and provenance. a) Cosign. b) in-toto/SLSA. | Produce the required artifact and obtain named human sign-off. |
| P5.10 | Release signing ceremony. a) 3-of-5 multisig. b) HSM or air-gap. c) Witnesses. | Produce the required artifact and obtain named human sign-off. |
| P12.1 | Data-flow inventory. | Produce the required artifact and obtain named human sign-off. |
| P14.1 | Define ledger scope, schema, and privacy impact. | Produce the required artifact and obtain named human sign-off. |
| P15.1 | Design system and UX principles. | Produce the required artifact and obtain named human sign-off. |
| P16.1 | Strategy ADR: Waydroid vs native vs both. | Produce the required artifact and obtain named human sign-off. |
| P17.1 | Store policy and inclusion criteria. | Produce the required artifact and obtain named human sign-off. |
| P17.6 | Signing and key custody. | Produce the required artifact and obtain named human sign-off. |
| P17.9 | Developer onboarding and SDK. | Produce the required artifact and obtain named human sign-off. |
| P18.7 | End-of-life policy. | Produce the required artifact and obtain named human sign-off. |
| P18.8 | Emergency security updates. | Produce the required artifact and obtain named human sign-off. |
| P19.8 | Warranty and support. | Produce the required artifact and obtain named human sign-off. |
| P21.6 | Build-environment attestation. | Produce the required artifact and obtain named human sign-off. |
| P21.7 | Release-artifact transparency. | Produce the required artifact and obtain named human sign-off. |
| P22.1 | Release checklist and versioning. | Produce the required artifact and obtain named human sign-off. |
| P22.4 | Documentation and support. | Produce the required artifact and obtain named human sign-off. |
| P22.6 | Community governance in practice. | Produce the required artifact and obtain named human sign-off. |
| P22.7 | Security response team. | Produce the required artifact and obtain named human sign-off. |
| P22.9 | v1.0 release criteria. | Produce the required artifact and obtain named human sign-off. |
| P22.10 | Post-release review. | Produce the required artifact and obtain named human sign-off. |
| P23.1 | Developer documentation and SDK. | Produce the required artifact and obtain named human sign-off. |
| P23.6 | Education and community. | Produce the required artifact and obtain named human sign-off. |
| P23.8 | Vision and technology watch. | Produce the required artifact and obtain named human sign-off. |

## CI / tooling (2)

| ID | Step | Next action |
| :--- | :--- | :--- |
| P17.3 | Reproducible app builds. | Implement and verify the missing CI gate or build input. |
| P20.7 | Static analysis and code review. | Implement and verify the missing CI gate or build input. |

## Immediate next actions

1. Unlock a mainline-friendly reference device; almost every `[HW]` step is gated on booting a TALOS image.
2. Engage an external auditor and legal entity for the 36 `[EXT]` steps; none can be closed in-repo.
3. Finish the CI gates: 24 h/target fuzz campaign, Coverity run, full-OS byte-identical build, package rebuilds.
4. Convert the 17 partial rows into DONE only after their full completion tests pass.
