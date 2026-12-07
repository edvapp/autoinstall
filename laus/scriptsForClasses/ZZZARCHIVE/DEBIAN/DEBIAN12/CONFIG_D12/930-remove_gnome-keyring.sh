#! /bin/bash

. /etc/default/laus-setup

## remove gnome-keyring due to legitimation-errors in chrome-based browsers
## tested password-manager in chromium -> works fine without gnome-keyring
## if necessary - install gnome-keyring manually

apt purge -y gnome-keyring seahorse
apt autoremove -y
