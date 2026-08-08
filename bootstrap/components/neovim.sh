#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in
 pre-home)
  target="$HOME/.config/nvim"
  if [[ ! -e $target ]] || [[ -z $(find "$target" -mindepth 1 -maxdepth 1 -print -quit 2>/dev/null) ]]; then run mkdir -p "${target%/*}"; run git clone --depth 1 https://github.com/AstroNvim/template "$target"; run rm -rf "$target/.git"
  elif [[ ! -d $target/lua/plugins ]]; then die "refusing to replace non-empty unrelated Neovim directory: $target"; fi ;;
 post-home) run nvim --headless '+Lazy! sync' +qa ;;
 validate|pre-aur) ;; *) exit 2;; esac
