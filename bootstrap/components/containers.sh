#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in
 post-home) if systemctl --user show-environment >/dev/null 2>&1; then run systemctl --user enable --now podman.socket; else log 'deferred: systemctl --user enable --now podman.socket'; fi;;
 validate|pre-aur|pre-home);; *) exit 2;; esac
