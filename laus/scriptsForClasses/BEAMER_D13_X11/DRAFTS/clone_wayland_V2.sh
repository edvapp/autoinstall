#!/bin/bash

# Erste zwei Monitore ermitteln
readarray -t MON < <(gdctl show | awk '/Monitor / {print $2; if(++n==2) exit}')

[ ${#MON[@]} -lt 2 ] && exit 0

# Modi eines Monitors aus gdctl-Ausgabe extrahieren
modes() {
    gdctl show --modes | awk -v m="$1" '
        $0 ~ "Monitor "m {f=1; next}
        f && /Preferences:/ {exit}
        f && /@[0-9]/ {gsub(/[│├└─ ]/, ""); print}
    '
}

# Höchsten gemeinsamen Modus bestimmen
MODE=$(
    comm -12 \
        <(modes "${MON[0]}" | sort) \
        <(modes "${MON[1]}" | sort) |
    awk '
        {
            split($1,a,"@")
            split(a[1],b,"x")
            print b[1]*b[2], $1
        }
    ' |
    sort -nr |
    head -1 |
    cut -d" " -f2
)

# Spiegelung aktivieren
gdctl set -P -L \
    -M "${MON[0]}" --mode "$MODE" \
    -M "${MON[1]}" --mode "$MODE" \
    --primary
