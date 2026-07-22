#!/bin/bash

YOURUSER=$1
COMMANDPATH=$2

if ( ! [ -z "${YOURUSER}" ] && ! [ -z "${COMMANDPATH}" ] ); then
    echo "$YOURUSER ALL=(ALL) NOPASSWD: $COMMANDPATH ^[^-]*$" | sudo tee -a /etc/sudoers
fi
