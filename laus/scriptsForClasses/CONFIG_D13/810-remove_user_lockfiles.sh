#!/bin/bash

# create 
# desktop-file : /etc/xdg/autostart/app-remove_user_lockfiles.desktop
# with link to 
# shell-script : /usr/local/bin/remove_user_lockfiles.sh
echo "[Desktop Entry]
Version=1.0
Type=Application
Name=Remove User Lockfiles
Name[de]=Skript zum Löschen von Lockfiles im Homeverzeichnis
Exec=/usr/local/bin/remove_user_lockfiles.sh
Terminal=false
X-GNOME-Autostart-Phase=Applications
NoDisplay=true
" > /etc/xdg/autostart/app-remove_user_lockfiles.desktop

# copy shell script to: /usr/local/bin/remove_user_lockfiles.sh
cp files/remove_user_lockfiles.sh /usr/local/bin/remove_user_lockfiles.sh

chmod a+x /usr/local/bin/remove_user_lockfiles.sh

