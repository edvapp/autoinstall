#!/bin/bash

# we use rmdir /media/*
# because rmdir only deletes directory. IF EMPTY
# so no forgotten removable device with data will be deleted

if [ -f /usr/local/sbin/clean_and_restore.sh ];
then
	echo "
# CLEAN:
echo \"clean directory /media from orphaned user-name mount points\"
rmdir /media/*

" >> /usr/local/sbin/clean_and_restore.sh
else
	echo "file /usr/local/sbin/clean_and_restore.sh NOT found => exit 1"
	exit 1
fi
