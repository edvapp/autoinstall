#!/bin/bash

file="/etc/gdm3/greeter.dconf-defaults"
if ! [ -f $file".original" ];
then
    cp $file $file".original"
fi
updatetime=$(date +%Y%m%d-%T)
newfile=$file".laus."$updatetime
cp $file $newfile

## Hide Accessibility menu in GDM, because zooming, freezes screens on 
## some PCs with X11 and beamers
##
## so we add option 
##
## [org/gnome/desktop/a11y]
## always-show-universal-access-status=false
if ! grep "always-show-universal-access-status=false" $file;
then
echo "
[org/gnome/desktop/a11y]
always-show-universal-access-status=false
" >> $file
fi


