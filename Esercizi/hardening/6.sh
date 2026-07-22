#!/bin/bash

sudo dpkg -i libpam-pwquality

echo "password required pam_quality.so minlen=8 ucredit=-1 lcredit=-1 ocredit=-1" | sudo tee -a /etc/pam.d/common-password