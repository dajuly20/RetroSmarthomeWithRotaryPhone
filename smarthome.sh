#!/bin/bash

# i live in ~ and in /usr/bin

# Load config written by entrypoint (works when called from Asterisk SHELL())
[ -f /etc/smarthome.env ] && source /etc/smarthome.env

: "${PUSH_URI:=http://localhost:1880/rotary}"

wall "Do hot wer $@ g'waehlt!"
wget -qO- "${PUSH_URI}?digits=$@"
