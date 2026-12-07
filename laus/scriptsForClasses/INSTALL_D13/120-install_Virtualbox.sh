#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

# Extrakt File 
# with
# FILENAME
# from
# SOURCE_PATH
# to 
# DESTINATION_PATH

# Source Laus-Settings
. /etc/default/laus-setup

SOURCE_PATH=${MOUNT_PATH_ON_CLIENT}/xBigFiles

apt-get -y install ${SOURCE_PATH}/Virtualbox-7.2/virtualbox-7.2.deb

## Block kvm modules, which make problems with virtualbox 7.2 with Debian 13
echo "# blacklist kvm modules
blacklist kvm
blacklist kvm_intel
blacklist kvm_amd
" > /etc/modprobe.d/kvm-blacklist.conf
