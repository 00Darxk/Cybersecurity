#!/bin/bash

USERNAME=$1
if [ -n "${USERNAME}" ]; then
    SEARCHPATH="/home/$USERNAME"
    sudo find "$SEARCHPATH" -type f -perm -a=w
fi