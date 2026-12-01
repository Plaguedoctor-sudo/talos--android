#!/bin/busybox sh
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: GPL-3.0-or-later

/bin/busybox --install -s /bin
export PATH=/usr/bin:/bin:/sbin
mount -t proc proc /proc
mount -t sysfs sysfs /sys
mount -t devtmpfs devtmpfs /dev 2>/dev/null || true
mkdir -p /run/libredroid /mnt

echo "=== TALOS QEMU AArch64 OS Integration Test ==="
echo "BOOT_TEST uname=$(uname -m) release=$(uname -r)"
echo "BLOCK_DEVS:"
ls -la /dev/vd* 2>&1 || true
echo "NET_INTERFACES:"
ip link show
echo "FILESYSTEMS: $(cat /proc/filesystems | tr '\n' ' ')"

if mount -t ext4 /dev/vda /mnt 2>/dev/null; then
    echo "talos-qemu-storage-check" > /mnt/.talos-test
    stored="$(cat /mnt/.talos-test)"
    rm -f /mnt/.talos-test
    umount /mnt
    if [ "$stored" = "talos-qemu-storage-check" ]; then
        echo "STORAGE_TEST PASS: ext4 /dev/vda mount + write + read + unmount"
    else
        echo "STORAGE_TEST FAIL: readback mismatch"
    fi
else
    echo "STORAGE_TEST FAIL: ext4 mount failed"
fi

ip link set lo up
ip addr add 127.0.0.1/8 dev lo 2>/dev/null || true
ip link set eth0 up
ip addr add 10.0.2.15/24 dev eth0 2>/dev/null || true
if ping -c 1 -W 3 10.0.2.2 >/dev/null 2>&1; then
    echo "NETWORK_TEST PASS: ping 10.0.2.2 via virtio-net"
else
    echo "NETWORK_TEST FAIL: gateway 10.0.2.2 unreachable"
fi

export LRD_RUN_DIR=/run/libredroid
for daemon in lrd-telephonyd lrd-bluetoothd lrd-wifid lrd-firewalld lrd-sensord lrd-wakelockd; do
    /usr/bin/$daemon >/dev/null 2>&1 &
done
sleep 2

for sock in telephony bluetooth wifi firewall sensors power; do
    if [ -S "/run/libredroid/$sock.sock" ]; then
        echo "SOCKET_TEST PASS: $sock"
    else
        echo "SOCKET_TEST FAIL: $sock"
    fi
done

for cli in "lrd-telephony status" "lrd-bluetooth status" "lrd-wifi status" "lrd-firewall status"; do
    echo "CLI_TEST $cli: $(/usr/bin/$cli 2>&1)"
done

echo "QEMU_PROBE_DONE"
poweroff -f
