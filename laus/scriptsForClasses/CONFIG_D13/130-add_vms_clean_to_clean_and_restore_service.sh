#!/bin/bash

if [ -f /usr/local/sbin/clean_and_restore.sh ];
then
	echo "
# CLEAN:
echo \"clean directory /vms from orphaned user files and directories\"
rm -fR /vms/*
rm -fR /vms/.*

" >> /usr/local/sbin/clean_and_restore.sh
else
	echo "file /usr/local/sbin/clean_and_restore.sh NOT found => exit 1"
	exit 1
fi
