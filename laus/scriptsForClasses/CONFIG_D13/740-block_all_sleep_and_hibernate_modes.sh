#!/bin/bash


mkdir -p /etc/systemd/sleep.conf.d/

echo "[Sleep]
AllowSuspend=no
AllowHibernation=no
AllowSuspendThenHibernate=no
AllowHybridSleep=no
" > /etc/systemd/sleep.conf.d/nosuspend.conf
