# Step Completion Record — <STEP_ID>

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

| Field | Value |
|---|---|
| Step ID | `<P0.0>` |
| Step title | `<short title>` |
| Owner | `<name/handle>` |
| Status | `TODO / IN_PROGRESS / BLOCKED / DONE / DEFERRED / FAILED` |
| Started (UTC) | `<YYYY-MM-DDTHH:MM:SSZ>` |
| Completed (UTC) | `<YYYY-MM-DDTHH:MM:SSZ>` |
| Test class | `UNIT / MOCK / QEMU / HIL / EXTERNAL` |
| Evidence path | `records/evidence/<file>` |
| Evidence SHA-256 | `<hash>` |
| Reproduced by | `<second person or verifier>` |
| Related ADR/issue | `<link>` |

## 1. Exact test procedure

```bash
# paste the exact command or hardware procedure
```

Environment:

- Commit:
- Build ID:
- Device/serial:
- OS/kernel:
- Tool versions:

## 2. Raw output

```text
<paste or link the raw log; do not summarize>
```

## 3. Artifact checklist

- [ ] Raw log stored.
- [ ] Command exit code recorded.
- [ ] Hash/signature recorded.
- [ ] Screenshot or serial log stored where applicable.
- [ ] Independent reproduction attempted.
- [ ] No mock output counted as hardware proof.
- [ ] Claim updated in `STATUS.md` if applicable.

## 4. Result and notes

Result: `PASS / FAIL / BLOCKED`

Notes:

- What worked:
- What failed:
- Remaining risk:
- Follow-up steps:
