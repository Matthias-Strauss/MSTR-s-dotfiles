#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in
 post-home)
  command -v omp >/dev/null 2>&1 || run bun install -g @oh-my-pi/pi-coding-agent
  run omp tiny-models download lfm2-350m
  if ! omp setup speech --check >/dev/null 2>&1; then run omp setup speech; fi;;
 validate|pre-aur|pre-home);; *) exit 2;; esac
