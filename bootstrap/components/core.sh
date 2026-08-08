#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in
  pre-aur) mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/paru"; run install -Dm644 "$REPO_ROOT/dot_config/paru/paru.conf" "${XDG_CONFIG_HOME:-$HOME/.config}/paru/paru.conf" ;;
  validate|pre-home|post-home) ;;
  *) exit 2 ;;
esac
