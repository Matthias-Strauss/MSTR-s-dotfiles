#!/usr/bin/env bash
# shellcheck shell=bash
set -euo pipefail
BOOTSTRAP_DRY_RUN=0
BOOTSTRAP_NONINTERACTIVE=0
TEMP_FILES=()
log() { printf '==> %s\n' "$*"; }
die() { printf 'bootstrap: %s\n' "$*" >&2; exit "${2:-1}"; }
usage_error() { die "$1" 2; }
trap cleanup EXIT
cleanup() { local f; for f in "${TEMP_FILES[@]}"; do rm -f -- "$f"; done; }
run() { if (( BOOTSTRAP_DRY_RUN )); then printf 'DRY-RUN: '; printf '%q ' "$@"; printf '\n'; else "$@"; fi; }
run_as_root() { if (( BOOTSTRAP_DRY_RUN )); then printf 'DRY-RUN: sudo '; printf '%q ' "$@"; printf '\n'; else sudo "$@"; fi; }
component_known() { [[ -n ${COMPONENT_DEPS[$1]+x} ]]; }
expand_components() {
  local -A seen=(); local -a queue=("$@"); local c dep
  while ((${#queue[@]})); do c=${queue[0]}; queue=("${queue[@]:1}"); component_known "$c" || usage_error "unknown component: $c"; [[ ${seen[$c]+x} ]] && continue; seen[$c]=1
    for dep in ${COMPONENT_DEPS[$c]}; do queue+=("$dep"); done
  done
  RESOLVED_COMPONENTS=(); for c in "${COMPONENT_ORDER[@]}"; do [[ ${seen[$c]+x} ]] && RESOLVED_COMPONENTS+=("$c"); done
  return 0
}
contains_component() { local c; for c in "${RESOLVED_COMPONENTS[@]}"; do [[ $c == "$1" ]] && return 0; done; return 1; }
manifest_union() { local kind=$1 c f; for c in "${RESOLVED_COMPONENTS[@]}"; do f="$REPO_ROOT/packages/$kind/$c.txt"; if [[ -f $f ]]; then sed -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$f"; fi; done | LC_ALL=C sort -u; }
invoke_phase() { local phase=$1 c handler; for c in "${RESOLVED_COMPONENTS[@]}"; do handler="$REPO_ROOT/bootstrap/components/$c.sh"; if [[ -x $handler ]]; then "$handler" "$phase"; fi; done; }
require_preflight() {
  [[ $EUID -ne 0 ]] || die 'run as a normal sudo-capable user'
  [[ -r /etc/os-release ]] && . /etc/os-release && [[ ${ID:-} == cachyos ]] || die 'requires CachyOS (ID=cachyos)'
  command -v bash >/dev/null || die 'missing bash'; command -v pacman >/dev/null || die 'missing pacman'; command -v sudo >/dev/null || die 'missing sudo'
  [[ -w $HOME ]] || die "HOME is not writable: $HOME"
  pacman -Qq >/dev/null 2>&1 || die 'package repositories are unavailable'
}
install_packages() { local manager=$1; shift; local -a args=(-S --needed -); if (( BOOTSTRAP_NONINTERACTIVE )); then args+=(--noconfirm); fi; if (( BOOTSTRAP_DRY_RUN )); then printf 'DRY-RUN: %s packages: ' "$manager"; cat; else "$manager" "${args[@]}"; fi; }
install_if_changed() { local src=$1 dst=$2 mode=$3 owner=${4:-root:root}; if [[ -f $dst ]] && cmp -s "$src" "$dst" && [[ $(stat -c '%a:%U:%G' "$dst") == "$mode:${owner/:/:}" ]]; then log "unchanged $dst"; else run_as_root install -D -m "$mode" -o "${owner%%:*}" -g "${owner##*:}" "$src" "$dst"; fi; }
