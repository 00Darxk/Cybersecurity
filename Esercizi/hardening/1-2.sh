#!/bin/bash

YOURUSER=$1
COMMANDPATH=$2
INCLUDEDIR="@includedir /etc/sudoers.d"
SUDOERSDIR="/etc/sudoers"

if ! sudo grep -q "^$INCLUDEDIR" "$SUDOERSDIR"; then
    echo "$INCLUDEDIR" | sudo tee -a "$SUDOERSDIR"
fi

if ( ! [ -z "${YOURUSER}" ] && ! [ -z "${COMMANDPATH}" ] ); then
    echo "$YOURUSER ALL=(ALL) NOPASSWD: $COMMANDPATH" | sudo tee "$SUDOERSDIR.d/00_$YOURUSER" > /dev/null
    sudo chmod 440 "$SUDOERSDIR.d/00_$YOURUSER"
fi


