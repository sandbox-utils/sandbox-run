#!/bin/sh
set -eu

. "${0%/*}/.init.sh"

# Can open raw sockets when capabilities allow.
# In effect, this tests the new netns is created inside the new userns and not vice-versa.
CAPS=+NET_ADMIN,NET_RAW \
    sandbox-run python3 -c 'import socket; socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(3))'
