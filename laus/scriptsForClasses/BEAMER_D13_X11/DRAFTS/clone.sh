#!/bin/bash

## show info: gdctl show -properties
## filter for line: Monitor MonitorName Explanation: grep --only-matching 'Monitor .*'
## get MonitorName: awk '{ print $2 }
## first Monitor: head -1
## second Monitor: tail -1

## FIND SCREENS
SCREEN_1=$(gdctl show --properties | grep --only-matching 'Monitor .*' | awk '{ print $2 }' | head -1)
SCREEN_2=$(gdctl show --properties | grep --only-matching 'Monitor .*' | awk '{ print $2 }' | tail -1)
## echo "=== SCREENS ==="
## echo ${SCREEN_1}
## echo ${SCREEN_2}

## FIND MODES
## show info: gdctl show --modes
## list info for SCREEN1: sed -n "/${SCREEN_1}/,/Preferences/p"
## filter in info for modes with rates: grep --only-matching '[0-9]*x[0-9]*@[0-9]*.[0-9]*'
## drop rates from modes: grep --only-matching '[0-9]*x[0-9]*
## reduce tu unique values: uniq
MODLIST_SCREEN_1=$(gdctl show --mode | sed -n "/${SCREEN_1}/,/Preferences/p" | grep --only-matching '[0-9]*x[0-9]*@[0-9]*.[0-9]*' | grep --only-matching '[0-9]*x[0-9]*' | uniq)
MODLIST_SCREEN_2=$(gdctl show --mode | sed -n "/${SCREEN_2}/,/Preferences/p" | grep --only-matching '[0-9]*x[0-9]*@[0-9]*.[0-9]*' | grep --only-matching '[0-9]*x[0-9]*' | uniq)
## echo "=== MODELIST FORSCREENS ==="
## echo ${MODLIST_SCREEN_1}
## echo ${MODLIST_SCREEN_2}

## FIND BEST COMMON RESOLUTION
## print Modelist in lines: printf '%s\n' "$MODLIST_SCREEN_1"
## sort descending: sort -g -r
## take only double entries: uniq -d
## take biggest entry: head -1
RESOLUTION=$(
    {
        printf '%s\n' "$MODLIST_SCREEN_1"
        printf '%s\n' "$MODLIST_SCREEN_2"
    } | sort -g -r | uniq -d | head -1
)
## echo "=== RESOLUTION ==="
## echo "${RESOLUTION}"

## FIND RATES FOR BEST COMMON RESOLUTION
MODE_AND_RATE_SCREEN_1=$(gdctl show --mode | sed -n "/${SCREEN_1}/,/Preferences/p" | grep --only-matching "${RESOLUTION}@[0-9]*.[0-9]*" | head -1)
MODE_AND_RATE_SCREEN_2=$(gdctl show --mode | sed -n "/${SCREEN_2}/,/Preferences/p" | grep --only-matching "${RESOLUTION}@[0-9]*.[0-9]*" | head -1)

## echo "=== MODLIST_SCREENs ==="
## echo ${MODE_AND_RATE_SCREEN_1}
## echo ${MODE_AND_RATE_SCREEN_2}

## SET MONOTORS TO BEST COMMON RESOLUTION WITH BEST POSSIBLE RATES
gdctl set --logical-monitor --primary --monitor ${SCREEN_1} --mode ${MODE_AND_RATE_SCREEN_1} --monitor ${SCREEN_2} --mode ${MODE_AND_RATE_SCREEN_2}
