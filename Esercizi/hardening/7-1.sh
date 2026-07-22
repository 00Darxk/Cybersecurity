#!/bin/bash

USERNAME=$1
PASSWORD=$2

if ( ! [ -z "${USERNAME}" ] && ! [ -z "${PASSWORD}" ] ); then
    sudo tee -a "/etc/grub.d/40_custom" "password $USER $PASSWORD"
fi