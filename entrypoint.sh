#!/bin/bash
set -e

# Write PUSH_URI to a file so smarthome.sh can always read it,
# even when called from Asterisk's SHELL() function.
echo "PUSH_URI=${PUSH_URI:-http://host.docker.internal:1880/rotary}" > /etc/smarthome.env

echo "Starting Asterisk..."
echo "  Push URI: ${PUSH_URI:-http://host.docker.internal:1880/rotary}"

exec asterisk -f "$@"
