#!/bin/bash

LOCK_FILE_LIST=".config/libreoffice/4/.lock 
                .config/chromium/Singleton* 
                .config/BraveSoftware/Brave-Browser/Singleton* 
                .config/google-chrome/Singleton*"
                
if [[ "${HOME}" == /home/users/* ]];
then
	echo "remove lock files for ${USER} in ${HOME}"
	cd ${HOME}
	for file in ${LOCK_FILE_LIST};
	do
		rm -v ${file}
	done
else
	echo "skipped lock file deletet"
fi

