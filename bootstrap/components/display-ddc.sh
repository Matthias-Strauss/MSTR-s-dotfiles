#!/usr/bin/env bash
set -euo pipefail
case ${1:?phase required} in post-home) printf '%s\n' 'Noctalia follow-up: enable DDC/CI brightness control in Settings if your external display supports it.';; validate|pre-aur|pre-home);; *) exit 2;; esac
