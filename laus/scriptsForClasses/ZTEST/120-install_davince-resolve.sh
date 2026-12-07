#!/bin/bash

# SOURCE: https://github.com/flolu/davinci-resolve-linux?tab=readme-ov-file#installation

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

apt-get -y install ${SOURCE_PATH}/davinci-resolve/davinci-resolve.deb

