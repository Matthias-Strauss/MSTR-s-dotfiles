#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in
 pre-home)
  state="$HOME/.local/state/noctalia/settings.toml"
  if [[ -e $state ]]; then log "preserving existing Noctalia state: $state"; else run mkdir -p "${state%/*}"; run chezmoi execute-template "$REPO_ROOT/bootstrap/seeds/noctalia-settings.toml.tmpl" | { if ((BOOTSTRAP_DRY_RUN)); then cat >/dev/null; else cat >"$state"; fi; }; fi ;;
 post-home)
  for app in neovim lazygit; do
   case $app in neovim) contains_component neovim || continue;; lazygit) contains_component neovim || continue;; esac
   template="$HOME/.local/state/noctalia/community-templates/$app/apply.sh"
   [[ -f $template ]] && run bash "$template"
  done
  log 'deferred: sign in to Noctalia, then run chezmoi apply to reconcile catalogs/plugins'
  contains_component assistant && log 'Noctalia follow-up: add the Pulse widget in Settings'
  contains_component containers && log 'Noctalia follow-up: add the Mini Docker widget in Settings'
  contains_component applications && log 'Noctalia follow-up: enable selected application templates in Settings'
 ;;
 validate|pre-aur) ;;
 *) exit 2;; esac
