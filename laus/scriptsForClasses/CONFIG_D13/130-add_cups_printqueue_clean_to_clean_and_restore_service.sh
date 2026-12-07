#!/bin/bash

if [ -f /usr/local/sbin/clean_and_restore.sh ];
then
	echo "
# CLEAN:
echo \"clean cups printqueue from orphaned print-jobs\"
cancel -a -x

" >> /usr/local/sbin/clean_and_restore.sh
else
	echo "file /usr/local/sbin/clean_and_restore.sh NOT found => exit 1"
	exit 1
fi
