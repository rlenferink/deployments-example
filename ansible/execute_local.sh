#!/bin/bash

REPO_ROOT="$(git rev-parse --show-toplevel)"

export SYSTEMD_CONTAINER_FILES_DIR="${REPO_ROOT}/systemd-container-files"

_VAULT_ARG=""
if [[ -f "vault-password" ]]; then
  _VAULT_ARG="--vault-password-file ./vault-password"
fi

ansible-playbook -i inventories/system playbook.yml ${_VAULT_ARG} $@
