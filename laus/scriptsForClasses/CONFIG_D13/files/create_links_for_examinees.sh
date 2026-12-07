#!/bin/bash

if [[ ${USER} == examinee* ]];
then
	## we extract SCHOOLNUMBER from username examinee_701036_001
	SCHOOL_NUMBER=${USER:9:6}
	if [ ! -d ${HOME}/Abgabe_$USER ];
	then
		ln -s /home/users/${SCHOOL_NUMBER}/e/examinees/${USER} ${HOME}/Abgabe_${USER}
	fi

	if [ ! -d ${HOME}/Abgabe_Vorlagen ];
	then
		ln -s /home/users/${SCHOOL_NUMBER}/e/examinees/Vorlagen/ ${HOME}/Abgabe_Vorlagen
	fi

	if [ ! -d ${HOME}/Dokumente/Abgabe_${USER} ];
	then
		ln -s /home/users/${SCHOOL_NUMBER}/e/examinees/${USER} ${HOME}/Dokumente/Abgabe_${USER}
	fi

	if [ ! -d ${HOME}/Dokumente/Vorlagen ];
	then
		ln -s /home/users/${SCHOOL_NUMBER}/e/examinees/Vorlagen/ ${HOME}/Dokumente/Vorlagen
	fi	
fi

