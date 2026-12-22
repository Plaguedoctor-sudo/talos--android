# Phase 6 — Boot chain and kernel

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P06
**Gate:** cold boot to a shell on real hardware; recovery works; tamper detection works.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P6.1 | Bootloader unlock policy per device. | Unlock and restore stock on each device; risks documented. `[HW]` | BLOCKED | operator | records/evidence/P6.1-20261201T064330Z.log |
| [ ] | P6.2 | Build boot image: kernel, DTB, and initramfs. | Flash or `fastboot boot`; serial log shows kernel version; device reaches init. `[HW]` | BLOCKED | operator | records/evidence/P6.2-20261201T064330Z.log |
| [ ] | P6.3 | Initramfs: decrypt root, mount, switch_root, recovery. | Encrypted root boots with correct passphrase; wrong passphrase fails; recovery shell works. `[HW]` | BLOCKED | operator | records/evidence/P6.3-20261201T064330Z.log |
| [ ] | P6.4 | Kernel hardening. a) SELinux/AppArmor. b) seccomp. c) KASLR. d) stack protector. e) CFI. f) module signing. | `kconfig-hardened-check` passes; boot succeeds; hardening report signed. `[HW]` | BLOCKED | operator | records/evidence/P6.4-20261201T064330Z.log |
| [ ] | P6.5 | Device tree and drivers. a) Display. b) Touch. c) Storage. d) USB. e) Charging. | Each function works; `dmesg` has no critical errors. `[HW]` | BLOCKED | operator | records/evidence/P6.5-20261201T064330Z.log |
| [ ] | P6.6 | Vendor HAL compatibility if using Halium/libhybris. | Binder, hwbinder, gralloc, and camera HAL work; Waydroid boots. `[HW]` | BLOCKED | operator | records/evidence/P6.6-20261201T064330Z.log |
| [ ] | P6.7 | Verified boot and AVB. a) Own keys. b) vbmeta. c) dm-verity. d) rollback index. | Tampered system image fails to boot; signed image boots; rollback protection works. `[HW]` | BLOCKED | operator | records/evidence/P6.7-20261201T064330Z.log |
| [ ] | P6.8 | Recovery mode. a) Factory reset. b) OTA sideload. c) Shell. d) Wipe. | Recovery tests pass; encrypted data wipe verified; no bypass. `[HW]` | BLOCKED | operator | records/evidence/P6.8-20261201T064330Z.log |
| [ ] | P6.9 | A/B fallback and bootcount. | Corrupt one slot; device boots other slot; 10/10 cycles. `[HW]` | BLOCKED | operator | records/evidence/P6.9-20261201T064330Z.log |
| [ ] | P6.10 | Suspend, resume, and wake sources. | 100 suspend cycles; wake on call, alarm, and button; no lost interrupts; power measured. `[HW]` | BLOCKED | operator | records/evidence/P6.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
