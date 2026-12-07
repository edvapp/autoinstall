#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

## inxi: show hardware-overview
## hwinfo: -"-
apt-get -y install inxi hwinfo
