#!/bin/bash

CONF="/etc/security/pwquality.conf"

declare -A OPTS=( [minlen]=8 [ucredit]=-1 [lcredit]=-1 [ocredit]=-1 )

sudo apt install -y libpam-pwquality

for KEY in "${!OPTS[@]}"; do
    sudo sed -i -E "s/^#? *$KEY *=.*/$KEY = ${OPTS[$KEY]}/" "$CONF"
    grep -qE "^$KEY *=" "$CONF" || echo "$KEY = ${OPTS[$KEY]}" | sudo tee -a "$CONF" > /dev/null
done

grep -E "^($(IFS='|'; echo "${!OPTS[*]}"))[ =]" "$CONF"