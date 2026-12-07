#!/bin/bash

# Install joplin for documentation
# SOURCE: https://joplinapp.org/help/install/
wget -O /tmp/Joplin_install_and_update.sh https://raw.githubusercontent.com/laurent22/joplin/dev/Joplin_install_and_update.sh
cd /tmp
/bin/bash Joplin_install_and_update.sh --allow-root
