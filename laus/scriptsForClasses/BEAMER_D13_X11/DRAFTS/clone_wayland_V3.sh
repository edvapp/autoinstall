#!/bin/bash

# 1. Alle aktuell verbundenen Monitore ermitteln (Zeilen, die mit "Monitor:" beginnen)
monitors=($(gdctl show --modes | grep -E "^Monitor:" | awk '{print $2}'))

# Überprüfen, ob mindestens zwei Monitore angeschlossen sind
if [ ${#monitors[@]} -lt 2 ]; then
    echo "Fehler: Es müssen mindestens zwei Monitore angeschlossen sein (Gefunden: ${#monitors[@]})."
    exit 1
fi

echo "Gefundene Monitore: ${monitors[*]}"

# 2. Die höchste gemeinsame Auflösung ermitteln
# Wir extrahieren für jeden Monitor die "Modes", sortieren sie und suchen die Schnittmenge.
common_mode=""

# Temporäre Dateien für die Modi der ersten beiden Monitore
tmp_m1=$(mktemp)
tmp_m2=$(mktemp)

# Modi für Monitor 1 extrahieren (sucht den Block nach dem Monitornamen bis zum nächsten Monitor)
gdctl show --modes | sed -n "/Monitor: ${monitors[0]}/,/Monitor:/p" | grep -E "^\s+[0-aligned|0-9x]+" | awk '{print $1}' | sort -V > "$tmp_m1"

# Modi für Monitor 2 extrahieren
gdctl show --modes | sed -n "/Monitor: ${monitors[1]}/,/Monitor:/p" | grep -E "^\s+[0-aligned|0-9x]+" | awk '{print $1}' | sort -V > "$tmp_m2"

# Höchste gemeinsame Auflösung (Schnittmenge) finden, numerisch umgekehrt sortieren und die erste nehmen
common_mode=$(comm -12 "$tmp_m1" "$tmp_m2" | sort -t'x' -k1,1nr -k2,2nr | head -n 1)

# Temporäre Dateien aufräumen
rm -f "$tmp_m1" "$tmp_m2"

if [ -z "$common_mode" ]; then
    echo "Fehler: Keine gemeinsame Auflösung zwischen ${monitors[0]} und ${monitors[1]} gefunden."
    exit 1
fi

echo "Höchste gemeinsame Auflösung: $common_mode"

# 3. Den passenden Refresh-Rate-String (Modus) für beide Monitore finden
# GNOME benötigt oft den exakten String inklusive Frequenz (z.B. 1920x1080@60.000)
mode_m1=$(gdctl show --modes | sed -n "/Monitor: ${monitors[0]}/,/Monitor:/p" | grep "$common_mode" | head -n 1 | awk '{print $1}')
mode_m2=$(gdctl show --modes | sed -n "/Monitor: ${monitors[1]}/,/Monitor:/p" | grep "$common_mode" | head -n 1 | awk '{print $1}')

echo "Verwende Modus für ${monitors[0]}: $mode_m1"
echo "Verwende Modus für ${monitors[1]}: $mode_m2"

# 4. Befehl zum Spiegeln (Logical Monitor) zusammenbauen und ausführen
echo "Spiegelung wird eingerichtet..."
gdctl set -L -p -M "${monitors[0]}" -m "$mode_m1" -M "${monitors[1]}" -m "$mode_m2"

if [ $? -eq 0 ]; then
    echo "Erfolgreich gespiegelt!"
else
    echo "Fehler beim Setzen der Auflösung."
fi
