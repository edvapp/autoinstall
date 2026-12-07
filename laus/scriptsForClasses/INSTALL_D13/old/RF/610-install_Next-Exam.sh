! /bin/bash

# Source Laus-Settings
. /etc/default/laus-setup

## INSTALL & UPDATE - Script
## for NEXT-EXAM Teacher and Student AppImage in xBigFiles-folder
## TODO, TO USE FOR UPDATE:
## 1. get new Next-Exam AppImage
## 2. remove old softlink in xBigFiles 
## 3. ln -s Nex-Exam-Teacher/Student to new AppImage
## 4. run script with differnt name (e.g 2025.09.11-update_Next_Exam.sh)

apt install libfuse2 -y

rsync -a -u $MOUNT_PATH_ON_CLIENT/xBigFiles/Next-Exam /opt

chown -R root:root /opt/Next-Exam/*

chmod 755 /opt/Next-Exam/*

