#!/bin/bash

YOURUSER=$1

if ( ! [ -z "${YOURUSER}" ] ); then
    echo "$YOURUSER ALL=(ALL) NOPASSWD: /usr/bin/cat ^/var/log/([a-zA-Z0-9_][a-zA-Z0-9_.-]*/)*[a-zA-Z0-9_][a-zA-Z0-9_.-]*\$" | sudo tee -a /etc/sudoers
fi