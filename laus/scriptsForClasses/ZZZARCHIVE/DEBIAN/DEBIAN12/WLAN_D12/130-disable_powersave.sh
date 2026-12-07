#!/bin/bash

############################################
## Check for and install 'iw' if missing   #
############################################

if ! command -v iw >/dev/null 2>&1; then
    echo "Installing required package: iw"
    apt-get update -qq
    apt-get install -y iw
fi

############################################
## Disable WLAN powersave persistently     #
############################################

MODPROBE_FILE="/etc/modprobe.d/iwlwifi.conf"

# Write module option to disable WLAN powersave on boot
echo "options iwlwifi power_save=0" > "$MODPROBE_FILE"

# Detect first wireless interface
WLAN_IFACE=$(iw dev | awk '/Interface/ {print $2; exit}')

# Disable WLAN powersave immediately, if interface is found
if [ -n "$WLAN_IFACE" ]; then
    iw dev "$WLAN_IFACE" set power_save off 2>/dev/null
fi
