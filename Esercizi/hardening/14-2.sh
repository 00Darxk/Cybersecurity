#!/bin/bash

sed -i 's/#PASS_MAX_DAYS/PASS_MAX_DAYS' /etc/login.defs
sed -i -E '/PASS_MAX_DAYS/ s/-?[0-9]+/1/' /etc/login.defs