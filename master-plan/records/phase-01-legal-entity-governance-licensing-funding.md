# Phase 1 — Legal entity, governance, licensing, funding

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P01
**Gate:** legal entity or fiscal host exists; no prohibited funding; licenses clean; disclosure process live.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [ ] | P1.1 | Incorporate a legal entity or sign a fiscal-host agreement. a) Bank account. b) Signatories. c) Asset ownership. | Registration or fiscal-host agreement signed; bank account active; assets assigned in writing. `[EXT]` | BLOCKED | operator | records/evidence/P1.1-20261201T064033Z.log |
| [ ] | P1.2 | Adopt bylaws with anti-monopoly clauses. a) No single-entity veto. b) Conflict-of-interest policy. c) Board seat cap. | Signed bylaws; lawyer review; no clause permits a single entity to block releases. `[EXT]` | BLOCKED | operator | records/evidence/P1.2-20261201T064033Z.log |
| [ ] | P1.3 | License audit and compatibility matrix. a) GPL/LGPL/Apache/MIT. b) REUSE. c) SBOM. | `reuse lint` exits 0; license matrix approved; no incompatible combination. `[CI]` | BLOCKED | operator | records/evidence/P1.3-license-matrix-20261201T131834Z.log |
| [ ] | P1.4 | Trademark search, registration, and domain ownership. | Search opinion; application filed; `TRADEMARK.md` approved; domains controlled by the foundation. `[EXT]` | BLOCKED | operator | records/evidence/P1.4-20261201T064033Z.log |
| [ ] | P1.5 | Privacy and telemetry policy. a) No telemetry by default. b) Data retention. c) User rights. | `scripts/telemetry-scan.sh` finds zero analytics endpoints; policy published; legal review. `[CI]` | BLOCKED | operator | records/evidence/telemetry-scan-20261201T131732Z.log |
| [ ] | P1.6 | Security disclosure and CVE process. a) PGP key. b) 90-day policy. c) Safe harbor. | `SECURITY.md` published; PGP key verified; tabletop disclosure exercise completed. `[ART]` | BLOCKED | operator | records/evidence/P1.6-20261201T064033Z.log |
| [ ] | P1.7 | Funding plan without adtech or surveillance. a) 24-month budget. b) Grants. c) Donations. | Board-approved budget; committed funding or grant pipeline; prohibited-source declaration signed. `[EXT]` | BLOCKED | operator | records/evidence/P1.7-20261201T064033Z.log |
| [ ] | P1.8 | Contributor DCO and maintainer ladder. a) Two maintainers per critical subsystem. b) Review SLA. | DCO bot active; `MAINTAINERS.md` lists two maintainers per critical area; CONTRIBUTING approved. `[CI]` | BLOCKED | operator | records/evidence/P5.9-ci-matrix-20261201T131652Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
