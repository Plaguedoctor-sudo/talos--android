# Master Risk Register and Kill Criteria

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> Update this file at every gate. A risk without a trigger and an owner is
> wishful thinking, not risk management.

## 1. Top risks

| ID | Risk | Likelihood | Impact | Trigger | Mitigation | Owner |
|---|---|---|---|---|---|---|
| R-01 | The project remains a non-bootable demo | High | Critical | G2 not met within 12 months of Phase 0 | One device, one boot gate, no feature work before boot | TBD |
| R-02 | No ARM64 target; x86 host binaries ship | Certain today | Critical | Any x86-64 ELF in release | Architecture guard in CI; cross-toolchain in Phase 5 | TBD |
| R-03 | Baseband firmware and VoLTE certification block phone use | High | Critical | No carrier lab access by Phase 19 | Choose a device/carrier with existing Linux support; plan fallback to data-only | TBD |
| R-04 | Bootloader lock or anti-rollback prevents recovery | Medium | Critical | Cannot restore stock after 3 attempts | Reference-device qualification; EDL/recovery procedure | TBD |
| R-05 | Android app compatibility requires proprietary spoofing | High | High | Apps fail without PIF | Honest compatibility matrix; RATS; accept failure | TBD |
| R-06 | Security claims collapse under audit | High | Critical | External audit finds critical issues | No “secure/defense-grade” claims before audit; budget remediation | TBD |
| R-07 | Reproducibility does not cover full OS | High | High | Independent rebuild mismatch | Full OS build gate; independent verifier | TBD |
| R-08 | No sustainable funding | High | Critical | Less than 12 months runway | Grants, donations, fiscal host; no adtech | TBD |
| R-09 | Legal entity/trademark failure | Medium | High | Cannot distribute under the name | Incorporate early; trademark search | TBD |
| R-10 | Supply-chain compromise | Medium | Critical | Unsigned or unreproducible artifact | 3-of-5 signing, SBOM, provenance, independent rebuild | TBD |
| R-11 | Maintainer burnout / single point of failure | High | High | Bus factor of one in a critical subsystem | Two maintainers per critical area; documented runbooks | TBD |
| R-12 | Proprietary blob licenses forbid redistribution | Medium | High | Legal review rejects image distribution | Blob isolation; user-supplied firmware; legal opinion | TBD |
| R-13 | Emergency calling fails | Medium | Critical | E911/112 test fails | Carrier/PSAP testing; fallback design; no release | TBD |
| R-14 | Battery/power worse than Android | High | High | Under 12 h standby | Power budgets; measurement rig; suspend fixes | TBD |
| R-15 | App ecosystem too small | High | High | Under 20 essential apps usable | Android container; PWA; developer outreach | TBD |
| R-16 | Update bricking | Medium | Critical | Boot failure after OTA | A/B, bootcount, rollback, staged rollout | TBD |
| R-17 | Privacy claim contradicted by hidden traffic | Medium | Critical | Packet capture finds undeclared egress | Default-deny firewall; privacy audit; no telemetry | TBD |
| R-18 | Accessibility neglected | High | High | Non-technical or disabled users cannot use device | WCAG 2.2 AA; user testing; screen reader | TBD |
| R-19 | Carrier/regulatory delays | Medium | High | Certification slips a quarter | Start early; target one carrier/country | TBD |
| R-20 | Scope creep back to “universal GSI” | High | Critical | More than one device before v0.1 | Scope gate; ADR-001; no device matrix early | TBD |

## 2. Kill criteria

Stop and re-plan if any of the following is true:

1. **Boot gate:** no cold boot to a touch shell on a real reference device within
   12 months of Phase 4 completion.
2. **Truth gate:** the project cannot produce a single bootable ARM64 artifact
   after Phase 7.
3. **Funding gate:** less than 6 months of runway with no committed grant or donor.
4. **Security gate:** external audit finds an unfixable critical issue in the
   boot chain or update system.
5. **Legal gate:** no legal path to distribute the OS or firmware blobs.
6. **Telephony gate:** emergency calling cannot be made reliable and legal in the
   target market.
7. **Safety gate:** battery/thermal behavior is unsafe or cannot be certified.
8. **Governance gate:** a single entity obtains veto power or prohibited funding.

Do not “push through” a kill criterion. Pivot the architecture, reduce scope, or
stop. A dead project with honest claims is better than a live project that lies.
