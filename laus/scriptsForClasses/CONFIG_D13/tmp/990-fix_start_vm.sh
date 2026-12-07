#!/bin/bash

file="/opt/vms/startVM.sh"
if ! [ -f $file".original" ];
then
	cp $file $file".original"
fi
updatetime=$(date +%Y%m%d-%T)
newfile=$file".laus."$updatetime
cp $file $newfile

## replace string in file
sed '/MACHINE_WORK_DIR=\/tmp\/${USER}_vms/ s/MACHINE_WORK_DIR=\/tmp\/${USER}_vms/MACHINE_WORK_DIR=\/vms\/${USER}/' -i $file
