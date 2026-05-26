#!/usr/bin/env bash
set -euo pipefail

APP_NAME="hotspot"
CONFIG_PATH="/etc/dwam-hotspot.conf"
INSTALL_PATH="/usr/local/bin/hotspot"

echo "========================================"
echo " Installing DWAM Hotspot Ultra"
echo "========================================"
echo

if [[ ! -f "./hotspot" ]]; then
  echo "Error: hotspot file not found in current directory."
  echo "Run this installer from inside the project folder."
  exit 1
fi

echo "[1/4] Installing required packages..."
sudo apt update
sudo apt install -y \
  python3 \
  network-manager \
  iw \
  dnsmasq-base \
  ieee-data \
  arp-scan \
  nmap \
  avahi-utils

echo
echo "[2/4] Installing hotspot command..."
sudo install -m 755 "./hotspot" "$INSTALL_PATH"

echo
echo "[3/4] Creating default config if missing..."
if [[ ! -f "$CONFIG_PATH" ]]; then
  sudo tee "$CONFIG_PATH" > /dev/null <<'CONF'
# DWAM Hotspot Ultra Configuration

CON_NAME="dwam-hotspot"
SSID="Dwam-Hotspot"
PASSWORD="12345678"

# Use auto for portability, or set your WiFi interface manually, example: wlp2s0
WIFI_IFACE="auto"

# bg = 2.4GHz, better compatibility
# a  = 5GHz, if supported
BAND="bg"

# Recommended channels for 2.4GHz: 1, 6, 11
CHANNEL="6"

# NetworkManager shared mode gateway
IPV4_ADDRESS="10.42.0.1/24"
CONF
  sudo chmod 644 "$CONFIG_PATH"
  echo "Created: $CONFIG_PATH"
else
  echo "Config already exists: $CONFIG_PATH"
fi

echo
echo "[4/4] Checking installation..."
if command -v hotspot >/dev/null 2>&1; then
  echo "hotspot command installed successfully."
else
  echo "Warning: hotspot command not found in PATH."
  echo "Try opening a new terminal."
fi

echo
echo "Done."
echo
echo "Usage:"
echo "  hotspot"
echo "  hotspot -start"
echo "  hotspot -stop"
echo "  hotspot -clients"
echo "  hotspot -watch"
echo "  hotspot -scan"
