#! /bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

cp  ../CONFIG_D12/files/blockWWWForExaminees.sh /usr/local/bin/
chmod 750 /usr/local/bin/blockWWWForExaminees.sh

cp ../CONFIG_D12/files/whitelist.lst /usr/local/bin/
chmod 640 /usr/local/bin/whitelist.lst
