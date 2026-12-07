#!/bin/bash

# create script disable_screensaver.sh in /usr/local/bin
# to disable screensaver for gegogebra exam situations

echo "#!/bin/bash 

gsettings set org.gnome.desktop.session idle-delay 0

" > /usr/local/bin/disable_screensaver.sh


chmod a+x /usr/local/bin/disable_screensaver.sh

