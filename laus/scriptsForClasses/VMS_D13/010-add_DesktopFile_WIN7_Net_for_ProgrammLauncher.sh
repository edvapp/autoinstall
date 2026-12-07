#!/bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

# create desktop file in: 
# /usr/share/applications
# Windows 7 in a VirtualBox Machine
DESKTOPFILE=win7.desktop
DESKTOPFILEPATH=/usr/share/applications

echo "[Desktop Entry]
Version=1.0
Type=Application
Terminal=true
Icon=/home/shares/optProgs/vms/win7.png
Exec=/home/shares/optProgs/vms/startVM7.sh /home/shares/optProgs/vms/win7.vdi
Categories=Application
Comment=Startet Windows 7 in einer VirtualBox Maschine
Comment[de]=Starts Windows 7 in a VirtualBox Machine
GenericName=Windows 7 Net
GenericName[de]=Windows 7 Net
Name=Windows 7 Net
Name[de]=Windows 7 Net
StartupNotify=true
" > $DESKTOPFILEPATH/$DESKTOPFILE

