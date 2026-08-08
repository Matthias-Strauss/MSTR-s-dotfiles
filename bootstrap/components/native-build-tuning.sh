#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in pre-aur) install_if_changed "$REPO_ROOT/system/etc/makepkg.conf" /etc/makepkg.conf 644;; validate|pre-home|post-home);; *) exit 2;; esac
