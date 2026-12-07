#!/bin/bash
#set -euo pipefail

# Immer noninteractive
#export DEBIAN_FRONTEND=noninteractive

# Paketlisten aktualisieren (falls nötig)
#apt-get update -y || true

#apt-get -y remove nfs-common

# Schritt 1: Unvollständige Konfiguration abschließen
DEBIAN_FRONTEND=noninteractive dpkg --configure -a

#apt-get -y install nfs-common

# Schritt 2: Kaputte Abhängigkeiten reparieren
#apt-get -f install -y || true

# Schritt 3: Noch einmal sicherheitshalber konfigurieren
#DEBIAN_FRONTEND=noninteractive dpkg --configure -a || true
