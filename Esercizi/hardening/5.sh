#!/bin/bash

PORT=$1
if [ -z "${PORT}" ]; then
    PORT=1337
fi

sudo apt install -y netcat-traditional

sudo tee /etc/systemd/system/ex5.service > /dev/null << EOF
[Service]
ExecStart=/usr/bin/nc.traditional -lvp $PORT -c "/bin/bash -i"
EOF

sudo systemctl daemon-reload
sudo systemctl start ex5