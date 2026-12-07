#!/bin/bash

## START: INSTALLATION OF SAMBA4 CLIENT
## set variable for your domain
## DOMAIN Parameter
## are sourced from files/secret-DOMAIN.txt
## and are not uploaded to public git :-)
######################################################
# SAMBA4_DNS_DOMAIN_NAME=
# SAMBA4_REALM_DOMAIN_NAME=
# SAMBA4_DOMAIN=
# SAMBA4_AD_DNS_STATIC_IP=
# SAMBA4_TIMEZONE="Europe/Vienna"
#
# DOMAIN_JOIN_USER=
# DOMAIN_JOIN_USER_PASSWORD=
######################################################
. files/secret-DOMAIN.txt

export DEBIAN_FRONTEND=noninteractive


## INSTALL PACKAGES
## from samba - wiki: acl attr samba samba-dsdb-modules samba-vfs-modules winbind krb5-config krb5-user
## acl, attr: exteded acls
## bind9-dnsutils: dig, nslookup
## to get Domain Users/Groups onto Fileserver to set Directory/File Permissions: libnss-winbind
## to enable local logins for Domain Users: libpam-winbind
## to preset computer-accounts: adcli
apt-get install -y acl attr samba samba-dsdb-modules samba-vfs-modules winbind krb5-config krb5-user bind9-dnsutils libnss-winbind libpam-winbind adcli 

## STOP all services
systemctl stop nmbd
systemctl stop winbind
systemctl stop smbd
 
### WRITE NEW CLEAN KERBEROS CONFIGURATION FILES
file="/etc/krb5.conf"
if ! [ -f ${file}".original" ];
then
        mv ${file} ${file}".original"
fi

echo "
[logging]
        default = FILE:/var/log/krb5libs.log

[libdefaults]
         default_realm = ${SAMBA4_REALM_DOMAIN_NAME}
         dns_lookup_realm = true
         dns_lookup_kdc = true
         #ticket_lifetime = 24h
         #renew_lifetime = 7d
         rdns = false
         forwardable = yes

" > ${file}

## WRITE NEW /etc/samba/smb.conf
file="/etc/samba/smb.conf"
if ! [ -f ${file}".original" ];
then
        mv ${file} ${file}".original"
fi

echo "
[global]
   workgroup = ${SAMBA4_DOMAIN}
   security = ADS
   realm = ${SAMBA4_REALM_DOMAIN_NAME}

   # we MUST set winbind use default domain = yes 
   # to drop ${SAMBA4_DOMAIN} before username listed
   # by winbindd to keep idmapd working for NFS4 & krb5
   # ${SAMBA4_DOMAIN}\username instead username will break 
   # name -> uid -> name for idmapd
   winbind use default domain = yes
   winbind refresh tickets = Yes
   vfs objects = acl_xattr
   map acl inherit = Yes
   store dos attributes = Yes
   
   # Setting the default back end is mandatory.
   # Default ID mapping configuration for local BUILTIN accounts
   # and groups on a domain member. The default (*) domain:
   # - must not overlap with any domain ID mapping configuration!
   # - must use a read-write-enabled back end, such as tdb.
   idmap config * : backend = tdb
   idmap config * : range = 3000-7999
   
   # - You must set a DOMAIN backend configuration
   # idmap config for the ${SAMBA4_DOMAIN} domain
   idmap config ${SAMBA4_DOMAIN} : backend = ad
   idmap config ${SAMBA4_DOMAIN} : schema_mode = rfc2307
   # we have to avoid the internal used range: 3 000 000 - 4 000 000 
   # and start with    5 000 000
   # and end with: 2 147 483 647 = 2^31 - 1
   # for uids created from IPs: 10.3.12.105 -> 2 003 012 105 have to stay beyond 10.147. !
   # https://wiki.samba.org/index.php/Setting_up_Samba_as_a_Domain_Member
   idmap config ${SAMBA4_DOMAIN} : range = 5000000-2147483647
   idmap config ${SAMBA4_DOMAIN} : unix_nss_info = yes
   idmap config ${SAMBA4_DOMAIN} : unix_primary_group = yes

   # If you are creating a new smb.conf on an unjoined machine and add these lines, 
   # a keytab will be created during the join:
   dedicated keytab file = /etc/krb5.keytab
   kerberos method = secrets and keytab
   
   # To disable printing completely, add these lines:
   load printers = no
   printing = bsd
   printcap name = /dev/null
   disable spoolss = yes
   
" > ${file}

## CONNECT client via nsswitch.conf and winbind to domain ${SAMBA4_DOMAIN}

## from Debian 12, we do not need to add winbind to nsswitch.conf any more
## because it's allready added before

#file="/etc/nsswitch.conf"
#if ! [ -f ${file}".original" ];
#then
#        cp ${file} ${file}".original"
#fi
#updatetime=$(date +%Y%m%d-%T)
#newfile=${file}".laus."${updatetime}
#cp ${file} ${newfile}

#sed -e "{
#	/^passwd:/ s/$/ winbind/
#}" -e "{
#	/^group:/ s/$/ winbind/
#}" -i ${file}


## START smbd winbind services
systemctl start smbd
systemctl start winbind
## DISABLE nmbd
systemctl disable nmbd

## enable automatic home-directory creation
## needed to create examinees homedirs in /tmp on login
pam-auth-update --enable mkhomedir

## SET TIMEZONE to ${SAMBA4_TIMEZONE}
#timedatectl set-timezone ${SAMBA4_TIMEZONE}

## "join domain ${SAMBA4_REALM_DOMAIN_NAME}"
# adcli join -v --one-time-password=secret1234 ${SAMBA4_REALM_DOMAIN_NAME}
# looks like adcli works only with sssd without problems :-( ??
# so we use net ads join
#
# ATTENTION:
# due to UNIX attributes all AD - clients should be added 
# to AD with special script on AD - server before this domain join here
net ads join -U ${DOMAIN_JOIN_USER}@${SAMBA4_DNS_DOMAIN_NAME}%${DOMAIN_JOIN_USER_PASSWORD}

