#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

## nextcloud-desktop: installs nextcloud client
## nautilus-nextcloud: enables nautilus to show status on synced directories
apt-get -y install nextcloud-desktop nautilus-nextcloud

