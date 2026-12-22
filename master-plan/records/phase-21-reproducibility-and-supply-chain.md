# Phase 21 — Reproducibility and supply chain

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later

GENERATED FILE. Do not edit checkboxes or status here.
Edit ../TRACKER.csv and rerun ../scripts/sync-records.py.
Detailed evidence goes in evidence/ and is linked from the tracker.
-->

**Phase key:** P21
**Gate:** a stranger can rebuild the release and verify the hashes without trusting project infrastructure.

## Steps

| Done | ID | Step and substeps | Completion test | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| [x] | P21.1 | Full OS reproducible build. | Two independent builds byte-identical for all artifacts. `[CI]` | DONE | opencode-agent | records/evidence/P21.1-full-os-repro-20261201T165257Z.log |
| [ ] | P21.2 | Independent rebuild by an external party. | Third-party attestation; public verification ledger row. `[EXT]` | BLOCKED | operator | records/evidence/P21.2-20261201T064330Z.log |
| [ ] | P21.3 | Source availability for every component. | No missing source; build scripts; licenses; source archive. `[ART]` | BLOCKED | operator | records/evidence/P5.3-20261201T103819Z.log |
| [ ] | P21.4 | Binary blob policy and isolation. | Blob inventory; legal review; user consent; isolated from free components. `[EXT]` | BLOCKED | operator | records/evidence/P21.4-20261201T064330Z.log |
| [x] | P21.5 | Toolchain reproducibility. | Pinned toolchain; hash; offline build. `[CI]` | DONE | opencode-agent | records/evidence/P21.5-toolchain-repro-20261201T124720Z.log |
| [ ] | P21.6 | Build-environment attestation. | Container digest; provenance; signed. `[ART]` | BLOCKED | operator | records/evidence/P21.6-20261201T064330Z.log |
| [ ] | P21.7 | Release-artifact transparency. | Hashes; signatures; SBOM; diffoscope report. `[ART]` | BLOCKED | operator | records/evidence/P21.7-20261201T064330Z.log |
| [ ] | P21.8 | Long-term source archival. | Source archive in Software Heritage or equivalent; 10-year retention. `[EXT]` | BLOCKED | operator | records/evidence/P21.8-20261201T064330Z.log |

## Phase gate review

Complete `../templates/gate-review.md` and store the signed review in
`../records/evidence/` before proceeding to the next phase.
