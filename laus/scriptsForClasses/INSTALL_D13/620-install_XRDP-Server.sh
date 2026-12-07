#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

# SOURCE: https://itslinuxfoss.com/install-xrdp-server-remote-desktop-debian-12/

## Install the XRDP
apt-get -y install xrdp 

## Restart the XRDP
systemctl restart xrdp
