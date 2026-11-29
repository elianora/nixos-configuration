#!/bin/sh
set -eu

echo "Please enter the username you wish to add or edit secrets for:"
read USERNAME

ROOT_PATH="$( cd -- "$(dirname "$0")/../.." >/dev/null 2>&1 ; pwd -P )"
pushd $ROOT_PATH
nix-shell -p sops --run "sops users/${USERNAME}/secrets.yaml"
popd
