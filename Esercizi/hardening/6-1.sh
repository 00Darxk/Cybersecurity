#!/bin/bash

PAMFILE="/etc/pam.d/common-password"
OPTIONS="minlen=8 ucredit=-1 lcredit=-1 ocredit=-1"

sudo apt install -y libpam-pwquality

sudo sed -i "/pam_pwquality.so/ s/retry=3\$/retry=3 $OPTIONS/" "$PAMFILE"

grep "pam_pwquality.so" "$PAMFILE"