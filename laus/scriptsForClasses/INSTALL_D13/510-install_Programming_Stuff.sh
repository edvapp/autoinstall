#!/bin/bash

# quiet installation
export DEBIAN_FRONTEND=noninteractive

## C++ - Programming - Stuff: build-essential
## Editors: geany bluefish 
## MESA 3D Grafic Library: libgl1-mesa-dev
apt-get -y install build-essential geany bluefish libgl1-mesa-dev

## Java - Default development Kit
apt-get -y install default-jdk

## Python - Programming Stuff
apt-get -y install python-is-python3 python3-matplotlib python3-pip python3-pygame
