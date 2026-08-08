#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in post-home) run rustup default stable;; validate|pre-aur|pre-home);; *) exit 2;; esac
