#!/bin/bash

read -rsp "Password: " P; echo
H=$(printf '%s\n%s\n' "$P" "$P" | grub-mkpasswd-pbkdf2 | awk '/grub\.pbkdf2/ {print $NF}')
printf 'set superusers="%s"\npassword_pbkdf2 %s %s\n' "$1" "$1" "$H" | sudo tee -a /etc/grub.d/40_custom > /dev/null
sudo sed -i '/^CLASS=/ s/"$/ --unrestricted"/' /etc/grub.d/10_linux
sudo update-grub