#!/bin/bash

## Samba / Winbind boot fix for Debian 13
## we have to ensure, that winbindd starts after network is online

mkdir -p /etc/systemd/system/winbind.service.d

echo "[Unit]
After=network-online.target
Wants=network-online.target
" > /etc/systemd/system/winbind.service.d/override.conf
