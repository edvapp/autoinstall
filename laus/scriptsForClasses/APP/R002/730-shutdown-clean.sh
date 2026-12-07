#! /bin/bash


echo "#!/bin/bash

pkill -TERM -u $USER
sleep 2
shutdown now" > /usr/local/bin/shutdown-clean.sh


chmod a+x /usr/local/bin/shutdown-clean.sh


PROFIL_DIR="/etc/dconf/profile"
PROFIL_FILE="user"

DATABASE_DIR="/etc/dconf/db"
SYSTEM_DB="defaults"
SYSTEM_DB_SUBDIR=${SYSTEM_DB}.d

if [ ! -f ${PROFIL_DIR}/${PROFIL_FILE} ];
then
echo "user-db:user
system-db:$SYSTEM_DB
" > ${PROFIL_DIR}/${PROFIL_FILE}
fi

if [ ! -d ${DATABASE_DIR}/${SYSTEM_DB_SUBDIR} ];
then
    mkdir -p ${DATABASE_DIR}/${SYSTEM_DB_SUBDIR}
fi

FILE="org.gnome.settings-daemon.plugins.media-keys.shutdown-clean"

echo "
[org/gnome/settings-daemon/plugins/media-keys]
custom-keybindings=['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']

[org/gnome/settings-daemon/plugins/media-keys/custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/]
name='Shutdown Clean'
command='/usr/local/bin/shutdown-clean.sh'
binding='<Ctrl><Alt>s'
" > ${DATABASE_DIR}/${SYSTEM_DB_SUBDIR}/${FILE}

dconf update

