#!/bin/bash
# SOURCE: ENTWURF


apt-get -y install libfuse2
apt-get -y install software-properties-common
add-apt-repository ppa:appimagelauncher-team/stable
apt-get -y update
apt-get -y install appimagelauncher

