#!/bin/bash

# create script disable_screensaver.sh in /usr/local/bin
# to disable screensaver for gegogebra exam situations
# this script is not hooked to examinee - login,
# like 510-examinee_create_links.sh
# because shall also be used with user - login

echo "#!/bin/bash 

gsettings set org.gnome.desktop.session idle-delay 0

" > /usr/local/bin/disable_screensaver.sh


chmod a+x /usr/local/bin/disable_screensaver.sh

