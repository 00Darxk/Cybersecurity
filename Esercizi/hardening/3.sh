#!/bin/bash

SEARCHPATH=$1
if [ -z "${SEARCHPATH}" ]; then
    SEARCHPATH="/"
fi

sudo find $SEARCHPATH -executable -type f -perm -u=s