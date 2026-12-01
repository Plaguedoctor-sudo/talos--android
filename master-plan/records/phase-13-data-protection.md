# Phase 13 — Data protection

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P13
**Gate:** stolen-device and forensic tests fail to recover user data.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P13.1 | Full-disk or file-based encryption. | Boot requires unlock; data inaccessible at rest; performance measured. `[HW]` | BLOCKED | operator | records/evidence/P13.1-20261201T064330Z.log |
| [ ] | P13.2 | Hardware-backed keys. | TPM/SE; brute-force resistance; key rotation. `[HW]` | BLOCKED | operator | records/evidence/device-probe-20261201T131623Z.log |
| [ ] | P13.3 | Lock screen and authentication. | PIN/password/biometric; rate limiting; wipe after attempts. `[HW]` | BLOCKED | operator | records/evidence/P13.3-20261201T064330Z.log |
| [ ] | P13.4 | Duress and decoy profiles, only if legally safe. | Plausible deniability; no data leak; legal review. `[EXT]` | BLOCKED | operator | records/evidence/P13.4-20261201T064330Z.log |
| [ ] | P13.5 | Backup and restore. | Encrypted; integrity; no cloud by default. `[HW]` | BLOCKED | operator | records/evidence/P13.5-20261201T064330Z.log |
| [ ] | P13.6 | Secure delete and factory reset. | Recovery attempt fails; keys destroyed. `[HW]` | BLOCKED | operator | records/evidence/P13.6-20261201T064330Z.log |
| [ ] | P13.7 | App data isolation and scoped storage. | Cross-app access denied; permissions enforced. `[HW]` | BLOCKED | operator | records/evidence/P13.7-20261201T064330Z.log |
| [ ] | P13.8 | Secrets management. | Keyring; no plaintext; hardware-backed. `[HW]` | BLOCKED | operator | records/evidence/P13.8-20261201T064330Z.log |
| [ ] | P13.9 | USB and anti-forensics. | Locked USB blocked; brute-force test; cold-boot test. `[HW]` | BLOCKED | operator | records/evidence/P13.9-20261201T064330Z.log |
| [ ] | P13.10 | Data export and portability. | Contacts and photos export; standard formats; no lock-in. `[HW]` | BLOCKED | operator | records/evidence/P13.10-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
