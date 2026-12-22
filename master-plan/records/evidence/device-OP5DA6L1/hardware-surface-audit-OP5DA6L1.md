# Hardware Surface Audit — OnePlus OPD2304 (`OP5DA6L1`)

<!--
SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
SPDX-License-Identifier: GPL-3.0-or-later
-->

> **Captured:** 2026-12-01T10:34:00Z  
> **Device:** OnePlus `OPD2304` (OnePlus Pad Go, codename `OP5DA6L1`)  
> **USB Serial:** `WOXKUCMNQKQWUGTG` (non-root `adb shell`, `uid=2000(shell)`, SELinux `Enforcing`)

## 1. Identity & Bootloader State

- **SoC:** MediaTek `MT6789`
- **CPU ABIs:** `arm64-v8a,armeabi-v7a,armeabi`
- **OS Baseline:** Android 14 (SDK 34), Project Treble enabled (`ro.treble.enabled=true`, `ro.vndk.version=31`)
- **Kernel:** `Linux localhost 5.10.246-android12-9-o-g91bb76791cb7 #1 SMP PREEMPT Tue Oct 20 12:42:22 UTC 2026 aarch64`
- **Bootloader:** Unlocked (`ro.boot.flash.locked=0`, `ro.boot.verifiedbootstate=orange`, A/B slot `_a`, dynamic `super` partition)

## 2. Extracted Kernel Config (`kernel-config-OP5DA6L1.gz`)

- **Artifact:** `master-plan/records/evidence/device-OP5DA6L1/kernel-config-OP5DA6L1.gz`
- **SHA-256:** `606b18505a390696366cc504d75ad68bf4518324baec4f9d0eb6aeed9fb340a7`

### Key Kernel Features Observed

| Flag | Value | Impact |
|---|---|---|
| `CONFIG_ARM64` | `y` | 64-bit ARMv8 userspace supported |
| `CONFIG_ANDROID_BINDERFS` | `y` | `binder,hwbinder,vndbinder` ready for Treble/Halium |
| `CONFIG_DM_VERITY`, `CONFIG_DM_CRYPT` | `y` | Verified boot & block encryption supported |
| `CONFIG_CRYPTO_CHACHA20POLY1305` | `y` | Hardware/NEON ChaCha20-Poly1305 available |
| `CONFIG_SECCOMP`, `CONFIG_SECURITY_SELINUX` | `y` | Sandboxing & MAC active |
| `CONFIG_CFI_CLANG`, `CONFIG_LTO_CLANG`, `CONFIG_STACKPROTECTOR`, `CONFIG_RANDOMIZE_BASE` | `y` | Kernel exploit mitigations active |
| `CONFIG_CGROUPS`, `CONFIG_CGROUP_FREEZER`, `CONFIG_NET_NS`, `CONFIG_UTS_NS`, `CONFIG_VETH`, `CONFIG_BRIDGE` | `y` | Partial container networking/cgroup support |
| `CONFIG_WIREGUARD`, `CONFIG_IP_NF_IPTABLES`, `CONFIG_IP6_NF_IPTABLES` | `y` | WireGuard and legacy iptables available |
| `CONFIG_NF_TABLES` | **not set** | Stock kernel lacks `nftables`; `lrd-firewalld` falls back to simulated mode unless kernel is rebuilt or iptables backend is added |
| `CONFIG_PID_NS`, `CONFIG_USER_NS` | **not set** | Full LXC/Waydroid PID and unprivileged user namespaces require custom kernel build |
| `CONFIG_DEVTMPFS`, `CONFIG_VT` | **not set** | Pure GNU/Linux systemd/DRM TTY boot requires custom kernel build |

## 3. Hardware Nodes & Device Tree

- **IIO Sensors (`/sys/bus/iio/devices/`):** `iio:device0` (`11001000.auxadc`), `iio:device1` (`mt6366`/`mt635x-auxadc`), `iio:device2` (`mt6375@34:adc`).
- **Power Supply (`/sys/class/power_supply/`):** `battery`, `mtk-battery`, `mtk-gauge`, `mtk-master-charger`, `usb`, `ac`, `11017000.i2c:mt6375@34:chg`.
- **Network Interfaces (`ip -o link`):** `wlan0`, `wlan1`, `p2p0`, `ap0`, `ccmni0`–`ccmni20`, `ccmni-lan`, `ovnet0`–`ovnet2`.
- **Device Tree (`dtree/device.dts`):** Reconstructed 1,128 device-tree directory nodes via `mobile/adaptation/scripts/dtree-dump.sh`; raw `/sys/firmware/fdt` and leaf property reads remain restricted under non-root SELinux `u:r:shell:s0` (`adb shell` without `su`).

## 4. On-Device Static AArch64 Binary Execution

- **Log:** `master-plan/records/evidence/device-OP5DA6L1/on-device-aarch64-test-20261201T103252Z.log`
- **SHA-256:** `7b9eb5bf8f47784ea91c9b04fb5ffd42c4902f67481c178c4215b8444d302ae8`
- All 10 cross-compiled static AArch64 binaries (`lrd-telephonyd`, `lrd-telephony`, `lrd-bluetoothd`, `lrd-bluetooth`, `lrd-wifid`, `lrd-wifi`, `lrd-firewalld`, `lrd-firewall`, `lrd-sensord`, `lrd-wakelockd`) plus `lrd-attestation-warning.sh` executed natively on `OP5DA6L1` over `@libredroid/*.sock` abstract UNIX sockets under SELinux `Enforcing` (using deterministic simulated hardware fallbacks because non-root `shell` lacks `mmcli`/`bluetoothctl`/`nmcli`/`nft` and privileged sysfs write access).
