#!/bin/sh
set -eu

. "${0%/*}/.init.sh"

RO_BIND='/etc/shad* /etc/issue*' \
    sandbox-run sh -c 'test -f /etc/shadow; test -f /etc/issue; test ! -w /etc/issue'
