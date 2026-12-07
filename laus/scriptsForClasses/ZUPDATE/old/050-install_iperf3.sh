#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

## net-tools:  This includes arp, ifconfig, netstat,
##             rarp, nameif and route. Additionally, this package contains utilities
##             relating to particular network hardware types (plipconfig, slattach,
##             mii-tool) and advanced aspects of IP configuration (iptunnel, ipmaddr).
## mc: Midnight - Commander
## htop: HTop Konsole Systemmonitor
## btop: BTop Konsole Systemmonitor (newer)
## tree: Tree Konsole Filetree Viewer
## git: Version Control
## gitk: GUI tool to view git-history
## exfat-fuse: add exfat - filesystem
## rsync: to sync user.save with user and vm's
## curl: needed to install Brave browser
## libfuse2 has to be installed for executing appimages
## SOURCE: https://life-edu.eu/next-exam/
## inxi: show hardware-overview
## hwinfo: -"-
## iperf3: for system-network-performance testing
apt-get -y install net-tools mc htop btop tree git gitk exfat-fuse rsync curl libfuse2 inxi hwinfo iperf3
