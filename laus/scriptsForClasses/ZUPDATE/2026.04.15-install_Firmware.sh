#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

# update and upgrade
# apt-get update
# apt-get -y dist-upgrade

# autoremove old stuff (kernels filling /boot)
# apt-get -y autoremove


# firmware for various drivers in linux-kernel
apt-get -y install firmware-linux-free

# firmware for intel - graphics
apt-get -y install firmware-intel-graphics

# firmware for intel - wlan
apt-get -y install firmware-iwlwifi

# firmware for realtek - lan/wlan
apt-get -y install firmware-realtek

# firmware for realtek - bluetooth
apt-get -y install firmware-rtl8723cs-bt

# firmware for various drivers in linux-kernel
apt-get -y install firmware-misc-nonfree

# firmware for various drivers in linux-kernel
# firmware-linux-nonfree 
# -> firmware-amd-graphics 
# -> firmware-misc-nonfree 
apt-get -y install firmware-linux-nonfree
