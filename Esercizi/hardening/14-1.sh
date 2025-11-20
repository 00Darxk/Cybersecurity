#!/bin/bash

USERNAME=$1
sudo useradd $USERNAME -K PASS_MAX_DAYS=1