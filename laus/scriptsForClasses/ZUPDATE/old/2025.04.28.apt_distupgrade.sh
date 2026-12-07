#! /bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

# autoremove old stuff (kernels filling /boot)
# before dist-upgrade to ensure, that we do not 
# fill /boot over size
apt-get -y autoremove

# update and upgrade
apt-get update
apt-get -y dist-upgrade

# autoremove old stuff (kernels filling /boot)
apt-get -y autoremove


