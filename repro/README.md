# TALOS / LibreMobile OS — Reproducible Builds & Attestation

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> **Objective:** Guarantee that any independent third party can compile TALOS / LibreMobile OS from source and arrive at the exact same bit-for-bit binary artifacts (`.img`, `.tar.xz`, and native C daemons), with cryptographic proof via machine-verifiable attestation JSON records.

---

## 1. Prerequisites

To reproduce and verify TALOS / LibreMobile OS builds identically across Linux distributions, you need only:

- **Docker** (Docker Engine or compatible runtime) installed and running
- **~500 MB** free disk space for the pinned `debian:bookworm-slim` container image and toolchain layers
- **Git** (to clone the repository and resolve commit metadata)

> **Why Docker, not Nix:** The previous Nix configuration was removed (`C.3`) because its lockfile pinned a nonexistent upstream `nixpkgs` revision with a synthetic `narHash`, and CI validates only one hermetic environment. The digest-pinned Debian bookworm container ([`repro/Dockerfile`](Dockerfile)) is the single supported, CI-verified hermetic build path. Nix support may return in the future only alongside CI coverage proving cross-environment equivalence.

> **Do not use host toolchains:** Compiling directly on a host OS (`gcc`, `glibc`, `e2fsprogs`) produces binaries and ext4 filesystem images that diverge across Linux distributions (for example, Ubuntu 22.04 vs. Ubuntu 24.04). Always execute reproduction and verification inside the pinned container below.

---

## 2. Third-Party Rebuild in Two Commands (Pinned Docker Container)

Every build step — native C daemons, Project Treble ext4 image assembly, `.tar.xz` device bundles, metadata, and `SHA256SUMS.txt` — runs inside the `debian:bookworm-slim@sha256:e67eeead736ff7bbe258ef088bff683635c561b1fcfefad0806c1df4ab49ce0e` container defined in [`repro/Dockerfile`](Dockerfile):

```bash
# 1. Fresh clone
git clone https://github.com/Plaguedoctor-sudo/talos--android.git
cd talos--android

# 2. Build the pinned hermetic container image (talos-repro:latest)
make reproducible-docker
# (Without make on host: docker build -f repro/Dockerfile -t talos-repro:latest .)

# 3. Execute dual-build reproducibility verification inside the container
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$PWD:/workspace" -w /workspace \
  --entrypoint /bin/bash talos-repro:latest -c "make reproducible"

# 4. Verify Build A outputs against the generated attestation inside the container
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$PWD:/workspace" -w /workspace \
  --entrypoint /bin/bash talos-repro:latest \
  -c "python3 repro/verify-attestation.py repro/attestation-\$(git rev-parse HEAD).json out/a"
```

> **Rootless Podman note:** If your `docker` CLI is rootless Podman (`Emulate Docker CLI using podman`), omit `-u "$(id -u):$(id -g)"` (or pass `--userns=keep-id`) so the container keeps write permissions on the bind-mounted `/workspace` directory.

When auditing a published release commit `<release-sha>` rather than `HEAD`, check out `<release-sha>` cleanly first and pass `repro/attestation-<release-sha>.json` to `repro/verify-attestation.py` inside step 4.

> **Historical attestation note:** [`attestation-cce901dfa964d9ffe3f1d85186c7cb4173c61570.json`](attestation-cce901dfa964d9ffe3f1d85186c7cb4173c61570.json) predates the container migration (`adcd4f8`) and was generated under an Ubuntu 24.04 host toolchain. Its commit is unreachable; the file is retained only as a historical ledger record. The current signed attestation from the pinned Debian bookworm Docker build is [`attestation-62561843aa9e08c14415d0e0f0a963b269ae1a90.json`](attestation-62561843aa9e08c14415d0e0f0a963b269ae1a90.json) with detached signature [`attestation-62561843aa9e08c14415d0e0f0a963b269ae1a90.json.sig`](attestation-62561843aa9e08c14415d0e0f0a963b269ae1a90.json.sig). Gate `C.2` in [`docs/TASK9-SCOPE.md`](../docs/TASK9-SCOPE.md) records the regeneration and signing.

---

## 3. Deterministic Build Pillars

Inside the pinned container, TALOS achieves bit-for-bit reproducibility through three strict technical guardrails implemented in [`scripts/repro-build.sh`](../scripts/repro-build.sh):

1. **Epoch & Locale Pinning**:
   - `SOURCE_DATE_EPOCH` is derived from the latest git commit timestamp (`git log -1 --format=%ct`).
   - `TZ=UTC` and `LC_ALL=C` are forced globally across all sub-processes.
   - `E2FSPROGS_FAKE_TIME` binds ext4 metadata creation timestamps.

2. **C Toolchain Determinism**:
   - `-ffile-prefix-map=$PWD=.` and `-fdebug-prefix-map=$PWD=.` strip host working directory paths from ELF debug tables and symbol strings.
   - `-Wl,--build-id=sha1` ensures deterministic cryptographic linker build IDs.

3. **Archive & Filesystem Normalization**:
   - `tar`: Packaged with `--sort=name --mtime=@$SOURCE_DATE_EPOCH --owner=0 --group=0 --numeric-owner` to normalize directory ordering, UIDs, and timestamps.
   - `ext4`: Formatted with `-E hash_seed=$SEED,root_owner=0:0,lazy_itable_init=0` and `-U $UUID` derived deterministically from `SOURCE_DATE_EPOCH`.
   - Inode metadata (`ctime` and sub-second extra fields) are normalized post-creation to ensure path and host invariant hashes.

---

## 4. Verifying an Attestation Record

Executing `make reproducible` inside the `talos-repro:latest` container builds `out/a` and `out/b` from independent paths, asserts byte-for-byte equality via `diff -r`, and writes `repro/attestation-<git-sha>.json`.

To audit the container build directory (`out/a`) against an attestation record using the container runtime:

```bash
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$PWD:/workspace" -w /workspace \
  --entrypoint /bin/bash talos-repro:latest \
  -c "python3 repro/verify-attestation.py repro/attestation-<git-sha>.json out/a"
```

### Attestation Schema
The attestation JSON follows this schema:
```json
{
  "$schema": "https://talos.os/schemas/repro-attestation-v1.json",
  "git_sha": "62561843aa9e08c14415d0e0f0a963b269ae1a90",
  "source_date_epoch": 1795753521,
  "build_env_hash": "2f6c8d7e0031ab9...",
  "build_environment": {
    "gcc": "gcc (Debian 12.2.0-14) 12.2.0",
    "make": "GNU Make 4.3",
    "mke2fs": "mke2fs 1.47.0 (5-Feb-2023)",
    "node": "v18.19.0",
    "python3": "Python 3.11.2"
  },
  "diff_result": "IDENTICAL",
  "artifacts_verified_count": 20,
  "per_artifact_sha256": {
    "images/libredroid-mobile-arm64-treble.img": "4be9363e8a7fd056...",
    "daemons/lrd-telephonyd": "8e082f674c3e2532..."
  }
}
```

---

## 5. Published Artifact Verification Table

Artifacts audited and matched bit-for-bit:

| Category | Artifact Path | Description |
| :--- | :--- | :--- |
| **System Image** | `images/libredroid-mobile-arm64-treble.img` | Generic System Image (GSI ext4) for ARM64 Treble devices |
| **Release Rootfs** | `release/libremobile-arm64-generic.img` | Bit-for-bit copy staged for bare-metal flashers |
| **Device Packages** | `release/libremobile-1.0-rc-vidofnir.tar.xz` | Halium/GKI release tarball for OnePlus / Dimensity |
| **Device Packages** | `release/libremobile-1.0-rc-OP5DA6L1.tar.xz` | Halium/GKI release tarball for Snapdragon 8 Gen devices |
| **Telephony** | `daemons/lrd-telephonyd` & `lrd-telephony` | Native VoLTE/VoNR, SIM PIN, SMS cellular daemons |
| **Bluetooth** | `daemons/lrd-bluetoothd` & `lrd-bluetooth` | BlueZ D-Bus, A2DP, and BLE anti-tracking MAC rotator |
| **Wi-Fi** | `daemons/lrd-wifid` & `lrd-wifi` | WPA3 station & mobile hotspot AP tethering daemons |
| **Firewall** | `daemons/lrd-firewalld` & `lrd-firewall` | Defense-grade egress firewall & panic cutoff |
| **Sensors** | `daemons/lrd-sensord` | Linux IIO motion & orientation matrix controller |
| **Power** | `daemons/lrd-wakelockd` | Pouch-cell wakelock & S2Idle sleep governor |
| **Metadata** | `release/verity-table.json` | dm-verity cryptographic verification parameters |
| **Manifest** | `SHA256SUMS.txt` | Complete cryptographic hash digest index |

---

## 6. Third-Party Independent Verification

An attestation is only meaningful when verified by an entity independent of the maintainers on separate infrastructure. CI validates cross-distribution hermeticity via [`.github/workflows/repro.yml`](../.github/workflows/repro.yml) (`ubuntu-22.04` and `ubuntu-24.04` running inside [`repro/Dockerfile`](Dockerfile), asserted identical by `cross-runner-assert`).

### Public Verification Ledger
Independent verifiers who successfully reproduce the binary artifacts are encouraged to log their results in the public ledger:
- **[`repro/THIRD-PARTY-VERIFICATIONS.md`](THIRD-PARTY-VERIFICATIONS.md)**

A ledger entry labeled `UNSIGNED SELF-CHECK` is not a trust signal — it is only a consistency check by the project's own CI. Cite only `INDEPENDENT VERIFICATION` entries verified against signed attestations.

### Reporting Hash Discrepancies
If your containerized build produces non-identical artifact digests, submit a detailed discrepancy report using the structured issue template:
- **[`.github/ISSUE_TEMPLATE/repro-mismatch.yml`](../.github/ISSUE_TEMPLATE/repro-mismatch.yml)**
