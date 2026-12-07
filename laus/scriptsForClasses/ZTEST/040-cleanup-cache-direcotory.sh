#!/bin/bash

# Basis-Verzeichnis, in dem sich die Home-Verzeichnisse befinden
HOME_BASE="/home/users/701076/v/TEST/"

# Sicherstellen, dass das Skript mit root-Rechten läuft
if [[ $EUID -ne 0 ]]; then
   echo "Dieses Skript muss als root ausgeführt werden!" 
   exit 1
fi

# Durchlaufe alle Home-Verzeichnisse
for user_home in "$HOME_BASE"/*; do
    if [ -d "$user_home/.cache" ]; then
        echo "Lösche alte Cache-Dateien für: $user_home"
        find "$user_home/.cache" -type f -mtime +3 -delete
    fi
done

echo "Cache-Bereinigung abgeschlossen."
