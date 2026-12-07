#!/bin/bash

# block english dictionaries
chown root:root /usr/share/hunspell/en*
chmod 640 /usr/share/hunspell/en*

# block english thesaurus
chown root:root /usr/share/mythes/th_en_*
chmod 640 /usr/share/mythes/th_en_*


