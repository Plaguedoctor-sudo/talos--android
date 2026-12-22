#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later
# QEMU ARM64 firmware boot bring-up smoke check (U-Boot + AAVMF UEFI).
# Note: verifies emulator + firmware serial bring-up; full OS kernel/rootfs tests remain P20.3.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

QEMU_BIN="$(command -v qemu-system-aarch64 || true)"
if [ -z "$QEMU_BIN" ] && [ -x "$REPO_ROOT/.deps/tools-bin/qemu-system-aarch64" ]; then
    QEMU_BIN="$REPO_ROOT/.deps/tools-bin/qemu-system-aarch64"
fi
if [ -z "$QEMU_BIN" ]; then
    echo "ERROR: qemu-system-aarch64 not found in PATH or .deps/tools-bin/" >&2
    exit 1
fi

UBOOT_BIN=""
for p in \
    "/usr/lib/u-boot/qemu_arm64/u-boot.bin" \
    "$REPO_ROOT/.deps/tools-root/usr/lib/u-boot/qemu_arm64/u-boot.bin"; do
    if [ -r "$p" ]; then UBOOT_BIN="$p"; break; fi
done

UEFI_FD=""
for p in \
    "/usr/share/qemu-efi-aarch64/QEMU_EFI.fd" \
    "$REPO_ROOT/.deps/tools-root/usr/share/qemu-efi-aarch64/QEMU_EFI.fd"; do
    if [ -r "$p" ]; then UEFI_FD="$p"; break; fi
done

[ -n "$UBOOT_BIN" ] || { echo "ERROR: qemu_arm64 u-boot.bin not found" >&2; exit 1; }
[ -n "$UEFI_FD" ] || { echo "ERROR: QEMU_EFI.fd not found" >&2; exit 1; }

OUT_DIR="${QEMU_OUT_DIR:-$REPO_ROOT/out/qemu}"
mkdir -p "$OUT_DIR"

echo "=== QEMU ARM64 Firmware Bring-Up Smoke Check ==="
echo "QEMU: $("$QEMU_BIN" --version | head -n 1)"

python3 - "$QEMU_BIN" "$UBOOT_BIN" "$UEFI_FD" "$OUT_DIR" <<'PY'
import pathlib, subprocess, sys

qemu, uboot, uefi, out_dir = sys.argv[1], sys.argv[2], sys.argv[3], pathlib.Path(sys.argv[4])

checks = [
    ("uboot", uboot, b"\nversion\n", "U-Boot", out_dir / "uboot-serial.log"),
    ("uefi", uefi, b"\n", "UEFI firmware", out_dir / "uefi-serial.log"),
]

for name, bios, stdin_data, marker, log_path in checks:
    try:
        res = subprocess.run(
            [
                qemu,
                "-machine", "virt",
                "-cpu", "cortex-a53",
                "-m", "256",
                "-nographic",
                "-nic", "none",
                "-bios", bios,
            ],
            input=stdin_data,
            capture_output=True,
            timeout=5,
        )
        out = (res.stdout or b"") + b"\n" + (res.stderr or b"")
    except subprocess.TimeoutExpired as exc:
        out = (exc.stdout or b"") + b"\n" + (exc.stderr or b"")
    text = out.decode("utf-8", errors="replace")
    log_path.write_text(text, encoding="utf-8")
    if marker not in text:
        print(f"FAIL [{name}]: marker {marker!r} missing from {log_path}", file=sys.stderr)
        print(text[:500], file=sys.stderr)
        sys.exit(1)
    first_match = [ln.strip() for ln in text.splitlines() if marker in ln][0]
    print(f"PASS [{name}]: {first_match} (log: {log_path})")
PY
