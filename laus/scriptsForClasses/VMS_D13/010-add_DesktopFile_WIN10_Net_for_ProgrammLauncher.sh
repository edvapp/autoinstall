#!/bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

# create desktop file in: 
# /usr/share/applications
# Windows 10 in a VirtualBox Machine
DESKTOPFILE=win10_net.desktop
DESKTOPFILEPATH=/usr/share/applications

echo "[Desktop Entry]
Version=1.0
Type=Application
Terminal=true
Icon=/home/shares/optProgs/vms/win10.png
Exec=/home/shares/optProgs/vms/startVM10.sh /home/shares/optProgs/vms/win10.vdi
Categories=Application
Comment=Startet Windows 10 in einer VirtualBox Maschine
Comment[de]=Starts Windows 10 in a VirtualBox Machine
GenericName=Windows 10 Net
GenericName[de]=Windows 10 Net
Name=Windows 10 Net
Name[de]=Windows 10 Net
StartupNotify=true
" > $DESKTOPFILEPATH/$DESKTOPFILE

