! /bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

## NEXT-EXAM Teacher and Student AppImage in xBigFiles-folder

# rsync Virtual Machines Directory
rsync -a -u $MOUNT_PATH_ON_CLIENT/xBigFiles/Next-Exam /opt

chown -R root:root /opt/Next-Exam/*

chmod 755 /opt/Next-Exam/*

