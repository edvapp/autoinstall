! /bin/bash

## NEXT-EXAM Teacher and Student Desktopfile to start AppImage

DESKTOPFILEPATH=/usr/share/applications

echo "[Desktop Entry]
Version=1.0
Type=Application
Terminal=false
Icon=/opt/Next-Exam/Next-Exam_logo.png
Exec=/opt/Next-Exam/Next-Exam-Teacher
Categories=Application
Comment=Starts Next-Exam-Teacher
Comment[de]= Startet Next-Exam-Teacher
GenericName=Next-Exam-Teacher
GenericName[de]=Next-Exam-Teacher
Name=Next-Exam-Teacher
Name[de]=Next-Exam-Teacher
StartupNotify=true
StartupWMClass=next-exam-teacher
" > ${DESKTOPFILEPATH}/NEXT-EXAM-Teacher.desktop

echo "[Desktop Entry]
Version=1.0
Type=Application
Terminal=false
Icon=/opt/Next-Exam/Next-Exam_logo.png
Exec=/opt/Next-Exam/Next-Exam-Student
Categories=Application
Comment=Starts Next-Exam-Student
Comment[de]= Startet Next-Exam-Student
GenericName=Next-Exam-Student
GenericName[de]=Next-Exam-Student
Name=Next-Exam-Student
Name[de]=Next-Exam-Student
StartupNotify=true
StartupWMClass=next-exam-student
" > ${DESKTOPFILEPATH}/NEXT-EXAM-Student.desktop



