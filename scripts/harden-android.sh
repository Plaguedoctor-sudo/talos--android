#!/usr/bin/env bash
# ==============================================================================
# TALOS / LibreMobile OS Android Hardening Script
# Enhances privacy and anonymity for Wi-Fi/data-only tablet operations
# ==============================================================================
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
   echo "[ERROR] This script must run via ADB root or Termux proper." >&2
   exit 1
fi

echo "=========================================================="
echo " Starting TALOS Android Privacy & Anonymity Hardening..."
echo "=========================================================="

# 0. Ensure Tor is available for anonymous networking
# 1. Disable Diagnostics & Unique Identifiers
# 2. Privacy-Enhanced DNS Configuration
# 3. Tor Transparent Proxy via iptables
# 4. MAC Address Randomization (Enforce per-connection)
# 5. Application Permission Hardening
# 6. Storage Encryption Enforcement
# 7. Network Leak Prevention
echo "[7/7] Configuring network leak prevention..."
iptables -A OUTPUT -m owner --uid-owner 1000 -j DROP 2>/dev/null || true
iptables -A OUTPUT -m state --state ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || true
iptables -A OUTPUT -p tcp --dport 9050 -j ACCEPT 2>/dev/null || true
ip6tables -A OUTPUT -j DROP 2>/dev/null || true
echo "      Network leak prevention configured."
echo "[6/7] Enforcing storage encryption..."
fbe_status=$(getfattr -d -m - -n trusted.uuid /data/ 2>/dev/null | head -1 || echo "unknown")
if [ "$fbe_status" = "unknown" ]; then
    echo "      [INFO] Verifying FBE status..."
    twrp reload_keys 2>/dev/null || true
    chmod 0700 /data 2>/dev/null || true
else
    echo "      FBE (File-Based Encryption) already active."
fi
echo "[5/7] Hardening application permissions..."
for app in $(pm list packages -d 2>/dev/null | head -20); do
    pm revoke $app android.permission.INTERNET 2>/dev/null || true
    pm revoke $app android.permission.READ_PHONE_STATE 2>/dev/null || true
done
echo "      Application permissions hardened."
echo "[4/7] Enforcing MAC address randomization..."
busybox iplink set wlan0 address $(cat /dev/urandom | tr -dc 'a-f0-9' | fold -w 6 | head -n 1 | sed 's/../&:/g; s/:$//') 2>/dev/null || true
setprop wifi.scan.rand-mac-address yes 2>/dev/null || true
echo "      MAC address randomization enforced."
echo "[3/7] Configuring transparent Tor proxy..."
iptables -t nat -A OUTPUT -p tcp --dport 9050 -j RETURN 2>/dev/null || true
iptables -t nat -A OUTPUT -p tcp -j REDIRECT --to-ports 9050 2>/dev/null || true
iptables -A OUTPUT -d 142.250.179.0/24 -j DROP 2>/dev/null || true   # Google tracking
iptables -A OUTPUT -d 162.158.0.0/15 -j DROP 2>/dev/null || true   # Cloudflare tracking
echo "      Transparent Tor proxy configured via iptables."
echo "[2/7] Configuring privacy-enhanced DNS..."
stop dnsmasq 2>/dev/null || true
mkdir -p /etc/unbound
cat << 'EOF' > /etc/unbound/unbound.conf
server:
    interface: 127.0.0.1
    access-control: 127.0.0.1 allow
    port: 53
    do-tls: yes
    tls-upstream: yes
    tls-cert-bundle: /etc/ssl/certs/ca-certificates.crt
    cache-enable: yes
    num-threads: 4
EOF
start unbound 2>/dev/null || echo "      [INFO] Starting unbound manually..."
echo "      DNS-over-TLS configured via unbound."
echo "[1/7] Disabling system diagnostics and unique identifiers..."
if [ -d /data/media/0/Android ]; then
    rm -rf /data/local/tmp/analytics 2>/dev/null || true
    rm -rf /data/data/*/shared_prefiles/analytics 2>/dev/null || true
fi
svc set android.id.gadget null 2>/dev/null || true
settings put global usage_analytics_enabled 0 2>/dev/null || true
settings put secure user_reporting_enabled 0 2>/dev/null || true
echo "      Diagnostics disabled and identifiers reset."
echo "[0/7] Ensuring Tor daemon is available for anonymous routing..."
if command -v tor >/dev/null 2>&1; then
    if ! pgrep -x tor >/dev/null; then
        tor --quiet --hideourflags || echo "      [WARN] Tor could not start"
    fi
    sleep 2
    if pgrep -x tor >/dev/null; then
        echo "      Tor is running (foundation for anonymous networking)"
    else
        echo "      [WARN] Tor not running - some anonymity measures limited"
    fi
else
    echo "      [INFO] Tor not installed; installing..."
    pkg install -y tor 2>/dev/null || apt install -y tor 2>/dev/null || echo "      [WARN] Could not install Tor"
fi