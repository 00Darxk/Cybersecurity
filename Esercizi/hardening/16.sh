#!/bin/bash

# Clean old rules
sudo iptables -F INPUT

# Loopback and already existing connection
sudo iptables -A INPUT -i lo -j ACCEPT
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# SSH only from 1.2.3.4
sudo iptables -A INPUT -p tcp --dport 22 -s 1.2.3.4 -j ACCEPT

# Webserver from every IP
sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
# sudo iptables -A INPUT -p tcp -m multiport --dports 80,443 -j ACCEPT

# Then drop everything
sudo iptables -P INPUT DROP