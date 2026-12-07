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

# Attentions: two versions:
# OLD: VBoxManage extpack uninstall "Oracle VM VirtualBox Extension Pack"
# NEW => 7.2.2: VBoxManage extpack uninstall "Oracle VirtualBox Extension Pack"
# Get licence-key from Konsole
# >> VBoxmanage extpack install Oracle_VM_VirtualBox_Extension_Pack-....
VBoxManage extpack install ${SOURCE_PATH}/Virtualbox-7.2/Oracle_VirtualBox_Extension_Pack-7.2.2.vbox-extpack --replace --accept-license=eb31505e56e9b4d0fbca139104da41ac6f6b98f8e78968bdf01b1f3da3c4f9ae

