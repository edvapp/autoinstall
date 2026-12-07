#!/bin/bash
set -e

########################################
# KONFIGURATION
########################################

PRINTER_NAME="Auto-Printer"
PRINTER_LOCATION="Automatisch installiert"

# Verbindung fest auf localhost setzen
PRINTER_CONNECTION="socket://localhost"

########################################
# TREIBER INSTALLIEREN (falls nötig)
########################################

if ! dpkg -l | grep -q "printer-driver-hpcups"; then
    apt-get update
    apt-get -y install printer-driver-hpcups
fi

########################################
# PASSENDEN TREIBER SUCHEN
########################################

PRINTER_MODEL="hp-laserjet_p2055dn-pcl3.ppd"
PRINTER_DRIVER="drv:///hpcups.drv/${PRINTER_MODEL}"

########################################
# EXISTIERENDEN DRUCKER ENTFERNEN
########################################

if lpstat -p "$PRINTER_NAME" &>/dev/null; then
    lpadmin -x "$PRINTER_NAME"
fi

########################################
# DRUCKER INSTALLIEREN
########################################

lpadmin -p "$PRINTER_NAME" \
        -E \
        -v "$PRINTER_CONNECTION" \
        -m "$PRINTER_DRIVER" \
        -L "$PRINTER_LOCATION"

########################################
# A4 ALS STANDARDFORMAT SETZEN
########################################

lpadmin -p "$PRINTER_NAME" -o PageSize=A4
lpoptions -p "$PRINTER_NAME" -o PageSize=A4

########################################
# ALS STANDARD SETZEN
########################################

lpadmin -d "$PRINTER_NAME"

echo "Drucker erfolgreich installiert (A4 gesetzt, localhost verwendet)."
