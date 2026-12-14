#!/bin/bash

# Clean old rules
sudo iptables -F INPUT

# Loopback and already existing connection
sudo iptables -A INPUT -i lo -j ACCEPT
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# SSH only from every ip
sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT

# Then drop everything
sudo iptables -P INPUT DROP