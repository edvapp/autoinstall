#!/bin/bash

# create group nopasswdlogin for user "user"
# later pam will enable nopasswdlogin for user
groupadd nopasswdlogin

# for writing to arduino board user has to be in group dialout
useradd --uid 1234 --groups nopasswdlogin,dialout --comment "user" --base-dir /home --create-home --shell /bin/bash user

# from https://help.ubuntu.com/community/LDAPClientAuthentication
# write pam configuration file for login WITHOUT password
echo "
Name: activate nopasswdlogin
Default: yes
Priority: 900
Auth-Type: Primary
Auth:
	sufficient pam_succeed_if.so user ingroup nopasswdlogin
" >>  /usr/share/pam-configs/my_nopasswdlogin

# write configuration to pam in /etc/pam.d
pam-auth-update --package --force my_nopasswdlogin

