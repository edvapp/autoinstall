#! /bin/bash

. /etc/default/laus-setup

## reinstall gnome-keyring for admin-clients -> due to script 930-remove_gnome-keyring.sh

sudo apt install -y gnome-keyring seahorse
