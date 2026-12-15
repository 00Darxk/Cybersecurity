#!/bin/bash

printf 'set superusers="%s"\npassword %s %s\n' "$1" "$1" "$2" | sudo tee -a /etc/grub.d/40_custom > /dev/null
sudo sed -i '/^CLASS=/ s/"$/ --unrestricted"/' /etc/grub.d/10_linux
sudo update-grub