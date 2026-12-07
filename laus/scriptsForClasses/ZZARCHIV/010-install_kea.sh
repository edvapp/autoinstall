#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

## kea dhcp server
apt-get -y install kea-dhcp4-server

## stop & disable kea server
systemctl stop kea-dhcp4-server.service
systemctl disable kea-dhcp4-server.service

## make kea usable for all users
cp -v /usr/sbin/kea-dhcp4 /usr/bin

