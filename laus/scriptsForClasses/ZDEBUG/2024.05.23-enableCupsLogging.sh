#!/bin/bash

#. /etc/default/laus-setup

cupsctl --debug-logging

systemctl restart cups
