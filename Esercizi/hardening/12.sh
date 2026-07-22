#!/bin/bash

USERNAME=$1
if ( ! [ -z "${USERNAME}" ] ); then
    SEARCHPAT="/home/$USERNAME"
    sudo find $SEARCHPATH -type f -perm -a=w
fi
