#!/bin/bash
# SOURCE: https://software.opensuse.org/download.html?project=home%3Ajstaf&package=onedriver

# Source Laus-Settings
# Extrakt File 
# with
# FILENAME
# from
# SOURCE_PATH
# to 
# DESTINATION_PATH

# Source Laus-Settings
. /etc/default/laus-setup

SOURCE_PATH=$MOUNT_PATH_ON_CLIENT/xBigFiles

if [ ! "$(ls /usr/bin/onedriver)" == "/usr/bin/onedriver" ];
then
	echo "Install Onedriver"
	dpkg -i $SOURCE_PATH/onedriver.deb || apt-get -y -f install
else
	echo "Onedriver already installed"
fi

