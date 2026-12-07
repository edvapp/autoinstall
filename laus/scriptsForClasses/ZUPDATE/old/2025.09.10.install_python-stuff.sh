#! /bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

#apt-get -f install -y
#dpkg --configure -a

# autoremove old stuff (kernels filling /boot)
# before dist-upgrade to ensure, that we do not 
# fill /boot over size
apt-get -y autoremove

# update and upgrade
#apt-get update
#apt-get -y dist-upgrade

## Python - Programming Stuff
#apt-get -y install python3-pip python3-pygame

# autoremove old stuff (kernels filling /boot)
#apt-get -y autoremove
