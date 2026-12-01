# License Compatibility Matrix (validated, not signed)

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> Mechanical validation: `python3 scripts/check-license-matrix.py`.
> Human/legal approval is still pending (`P1.3` remains BLOCKED).

## Inbound license combinations

| Inbound license | Linking with GPL-3.0-or-later | Static inclusion in GPL-3.0 output | Notes |
| :--- | :---: | :---: | :--- |
| GPL-3.0-or-later | ALLOWED | ALLOWED | Same license family. |
| LGPL-2.1-or-later | ALLOWED | ALLOWED | Dynamic or static linking with relocation and source offer. |
| LGPL-3.0-or-later | ALLOWED | ALLOWED | GPL-3 converts LGPL-3 to GPL-3 for the combined work. |
| Apache-2.0 | ALLOWED | ALLOWED | Compatible with GPL-3.0; preserve NOTICE and patent grant. |
| MIT | ALLOWED | ALLOWED | Preserve copyright and permission notice. |
| BSD-2-Clause / BSD-3-Clause | ALLOWED | ALLOWED | Preserve copyright and disclaimer; no endorsement. |
| GPL-2.0-only | BLOCKED | BLOCKED | No GPL-2-only/GPL-3-only combination without dual-license. |
| Proprietary / unknown | BLOCKED | BLOCKED | Must be inventoried as a blob and isolated, never linked. |

## Gates recorded

- `python3 scripts/reuse-lint.py` — 100% inline/REUSE coverage.
- `scripts/sbom-scan.sh` — SPDX 2.3 and CycloneDX SBOMs generated.
- `python3 scripts/check-license-matrix.py` — matrix entries checked; no BLOCKED license present in shipped source paths.

Remaining: legal review and signed approval of this matrix; upstream license text archive; per-blob license evidence for Tier C devices.
