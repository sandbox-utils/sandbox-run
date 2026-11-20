#!/bin/sh
set -eu

. "${0%/*}/.init.sh"

ln -s "$(command -v sandbox-run)" npm
PATH="$(pwd):$PATH"

npm --version 2>&1 | grep -q 'sandbox-run'
npm --help | grep -q 'install'

ln -s "$(command -v sandbox-run)" sandbox-run
mkdir newroot_sbx_exe_outside
cd newroot_sbx_exe_outside
sandbox-run sh -c true
