#!/bin/bash

## Script to disable/enable USB-sticks on examinee login/logout

## EXPLANATION:
#  Installscript to add a hooked_script = ${HOOKED_SCRIPT} to
#  GDM PreSession default run script, called on LOGIN
#  GDM PostSession default run script, called on LOGOUT
#
#  hooked_script shall react on parameters start/stop
#  so
#  >>hooked_script start
#  will be called on gui-session login
#  and
#  >>hooked_script stop
#  will be called gui-session logout
#
#  for logic of hoocked_script look at ${HOOKED_SCRIPT}
#  here in directory files or in /usr/local/sbin/${HOOKED_SCRIPT}
#  in an allready installed machine
#
#  ATTENTION:
#  on shutdown PostSession run script is NOT EXECUTED so:
#  persistant changes have to be reverted in script:
#  /usr/local/sbin/clean_and_restore.sh
#  which is installed from laus-script: 120-install_clean_and_restore_service.sh

# hocked_script for this
HOOKED_SCRIPT="block_usb_sticks_for_examinees.sh"

#  ADDITIONAL actions in /usr/local/sbin/clean_and_restore.sh
#  to restore standard:
#  actions: see endo of this script

# PreSession
CONF_DIR_PRE="/etc/gdm3/PreSession"
CONF_FILE_PRE="Default"
# PostSession
CONF_DIR_POST="/etc/gdm3/PostSession"
CONF_FILE_POST="Default"

# Copy hoocked-script to /usr/local/sbin
cp  files/${HOOKED_SCRIPT} /usr/local/sbin/
chmod 750 /usr/local/sbin/${HOOKED_SCRIPT}

# Add hook $HOOKED_SCRIPT to file ${CONF_DIR_PRE}/${CONF_FILE_PRE}
echo "
# Hook to /usr/local/sbin/${HOOKED_SCRIPT}
/bin/bash /usr/local/sbin/${HOOKED_SCRIPT} start
" >> ${CONF_DIR_PRE}/${CONF_FILE_PRE}

# disable exit 0 in ${CONF_DIR_POST}/${CONF_FILE_POST} 
# before adding own hook
sed -e "{
    /exit 0/ s/^exit 0/#exit 0/
}" -i ${CONF_DIR_POST}/${CONF_FILE_POST}

# Add hook $HOOKED_SCRIPT to file ${CONF_DIR_POST}/${CONF_FILE_POST}
echo "
# Hook to /usr/local/sbin/${HOOKED_SCRIPT}
/bin/bash /usr/local/sbin/${HOOKED_SCRIPT} stop
" >> ${CONF_DIR_POST}/${CONF_FILE_POST}

#  ADDITIONAL actions in /usr/local/sbin/clean_and_restore.sh
if [ -f /usr/local/sbin/clean_and_restore.sh ];
then
    echo "
# RESTORE:
echo \"reset /media to global readable, if it was blocked for examinees\"
chmod -v 755 /media

" >> /usr/local/sbin/clean_and_restore.sh
else
    echo "file /usr/local/sbin/clean_and_restore.sh NOT found => exit 1"
    exit 1
fi

