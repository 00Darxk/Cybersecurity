#!/bin/bash

USERNAME=$1
if [ -n "${USERNAME}" ]; then
    SEARCHPATH="/home/$USERNAME"
    sudo find $SEARCHPATH -type d -perm -a=w
fi
