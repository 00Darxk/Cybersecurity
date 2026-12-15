#!/bin/bash

# Clean old rules
sudo iptables -F INPUT
sudo iptables -F OUTPUT

# Loopback
sudo iptables -A INPUT -i lo -j ACCEPT
sudo iptables -A OUTPUT -o lo -j ACCEPT

# Webserver
sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
# sudo iptables -A INPUT -p tcp -m multiport --dports 80,443 -j ACCEPT

# Webserver's answers (already established connections)
sudo iptables -A OUTPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# If connected through SSH
# sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT

# Then drop everything
sudo iptables -P INPUT DROP
sudo iptables -P OUTPUT DROP