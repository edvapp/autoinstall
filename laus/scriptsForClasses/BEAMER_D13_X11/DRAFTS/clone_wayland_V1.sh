#!/bin/bash

# Erste zwei Monitore ermitteln
MON1=$(gdctl show | grep "Monitor " | head -1 | awk '{print $2}')
MON2=$(gdctl show | grep "Monitor " | head -2 | tail -1 | awk '{print $2}')

# Abbrechen falls weniger als zwei Monitore vorhanden
[ -z "$MON1" ] || [ -z "$MON2" ] && exit 0

# Gemeinsame Modi ermitteln und größte Auflösung auswählen
MODE=$(
comm -12 \
  <(gdctl show --modes | awk -v m="$MON1" '
      $0 ~ "Monitor "m {f=1;next}
      f && /Preferences:/ {exit}
      f && /@[0-9]/ {gsub(/[│├└─ ]/,""); print}
    ' | sort) \
  <(gdctl show --modes | awk -v m="$MON2" '
      $0 ~ "Monitor "m {f=1;next}
      f && /Preferences:/ {exit}
      f && /@[0-9]/ {gsub(/[│├└─ ]/,""); print}
    ' | sort) \
| while read M; do
      R=${M%@*}
      X=${R%x*}
      Y=${R#*x}
      echo "$((X*Y)) $M"
  done \
| sort -nr \
| head -1 \
| cut -d' ' -f2
)

# Spiegelung aktivieren
gdctl set -P \
  -L \
  -M "$MON1" --mode "$MODE" \
  -M "$MON2" --mode "$MODE" \
  --primary
