#!/bin/bash

USERNAME=$1

grub-mkpasswd-pbkdf2
read -p "enter copyed hash: " HASEDPASSWORD

if ( ! [ -z "${USERNAME}" ] && ! [ -z "${HASEDPASSWORD}" ] ); then
    sudo tee -a "/etc/grub.d/40_custom" "password $USER $HASEDPASSWORD"
fi