#!/bin/bash

if [ -f /usr/local/sbin/clean_and_restore.sh ];
then
	if ! grep "rm -R /tmp" /usr/local/sbin/clean_and_restore.sh ;
	then
		echo "
# CLEAN:
echo \"clean directory /tmp from orphaned user files and directories\"
rm -R /tmp/*
rm -R /tmp/.*

" >> /usr/local/sbin/clean_and_restore.sh
	else
		echo "/usr/local/sbin/clean_and_restore.sh already OK!"
	fi
else
	echo "file /usr/local/sbin/clean_and_restore.sh NOT found => exit 1"
	exit 1
fi
