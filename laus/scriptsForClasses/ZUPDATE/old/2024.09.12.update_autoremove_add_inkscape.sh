#! /bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

# remove broken repository for geogebra
rm -v /etc/apt/sources.list.d/geogebra.list

# update and upgrade
apt-get update
apt-get -y dist-upgrade

# autoremove old stuff (kernels filling /boot)
apt-get -y autoremove

apt-get -y install inkscape

