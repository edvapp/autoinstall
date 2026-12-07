#!/bin/bash

# create 
# desktop-file : /etc/xdg/autostart/app-create_links_for_examinees.desktop
# with link to 
# shell-script : /usr/local/sbin/create_links_for_examinees.sh
echo "[Desktop Entry]
Version=1.0
Type=Application
Name=Examinee Desktop Links
Name[de]=Skript zum Erstellen der Desktop Links für Examinee Benutzer
Exec=/usr/local/sbin/create_links_for_examinees.sh
Terminal=false
X-GNOME-Autostart-Phase=Applications
NoDisplay=true
" > /etc/xdg/autostart/app-create_links_for_examinees.desktop

# copy shell script to: /usr/local/sbin/create_links_for_examinees.sh
cp files/create_links_for_examinees.sh /usr/local/sbin/create_links_for_examinees.sh

chmod a+x /usr/local/sbin/create_links_for_examinees.sh

