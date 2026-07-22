#!/bin/bash

YOURUSER=$1
COMMANDPATH=$2
INCUDEDIR="@includedir /etc/sudoers.d"
SUDOERSDIR="/etc/sudoers"

if [ ! -z $(grep "$INCLUDEDIR" "$SUDOERSDIR" ) ]; then 
    echo "$INCLUDEDIR" | sudo tee -a "$SUDOERSDIR"
fi

if ( ! [ -z "${YOURUSER}" ] && ! [ -z "${COMMANDPATH}" ] ); then
    sudo echo "$YOURUSER ALL=(ALL) NOPASSWD: $COMMANDPATH" > "$SUDOERSDIR.d/00_$YOURUSER"
fi


