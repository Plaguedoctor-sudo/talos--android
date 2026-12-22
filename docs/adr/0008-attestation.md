# ADR-0008: Remote Attestation Architecture

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

## Metadata

| Field | Value |
|-------|-------|
| ADR ID | `0008` |
| Title | Attestation: IETF RATS (RFC 9334) and EAT (RFC 9711) Hybrid Hardware/Honest Fallback |
| Owner | Project Operator / ARGUS Core WG |
| Status | `PROPOSED` |
| Date | `2026-12-01` |
| Deciders | Project Operator, ARGUS Core WG |

## 1. Context and Problem Statement

After removing Play Integrity spoofing (`P16.8`), TALOS requires a transparent, open standard for integrity verification when hardware roots of trust exist, and honest failure reporting when they do not.

## 2. Decision Drivers

1. Open standards (`RFC 9334` RATS, `RFC 9711` EAT) implemented in `attestation/rats-verifier/`.
2. Strict honesty: never forge device fingerprints or bootloader state (`P16.8`, `ATTESTATION.md`).

## 3. Considered Options

- **Option 1 (Proposed): Hybrid Open RATS/TPM/TEE Attestation + Honest Failure** — Emits real TPM/TEE quotes where hardware keys exist; otherwise reports real unlocked/unattested verdict via `lrd-attestation-warning.sh`.
- **Option 2 (Rejected): No Attestation Support** — Discards the existing RATS verifier infrastructure (`attestation/rats-verifier`) and leaves compliant relying parties without an open alternative.
- **Option 3 (Rejected): Proprietary Spoofing (PIF)** — Unacceptable legal/security liability; purged in `P16.8`.

## 4. Decision Outcome

**Proposed Option:** **Hybrid IETF RATS/EAT attestation with honest unattested failure**. Promotion to `ACCEPTED` is gated on **`P3.8` (`[HW]`)**: capturing a non-synthetic hardware TPM/TEE quote on a reference device and verifying it with `attestation/rats-verifier`.

## 5. Links

- [ATTESTATION.md](file:///home/alpha/android/ATTESTATION.md)
- [attestation/rats-verifier/README.md](file:///home/alpha/android/attestation/rats-verifier/README.md)
- [master-plan/DECISIONS.md](file:///home/alpha/android/master-plan/DECISIONS.md) (`D-008`)
