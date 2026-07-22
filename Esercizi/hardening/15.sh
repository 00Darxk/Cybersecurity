#!/bin/bash

sudo iptables -A input -p tcp -dport 22 -j ACCEPT
sudo iptables -P input DROP