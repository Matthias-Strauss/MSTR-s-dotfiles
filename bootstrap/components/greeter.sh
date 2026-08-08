#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in
 post-home)
  run_as_root /usr/share/noctalia-greeter/setup_greeter_system.sh
  install_if_changed "$REPO_ROOT/system/etc/pam.d/greetd" /etc/pam.d/greetd 644
  install_if_changed "$REPO_ROOT/system/etc/greetd/config.toml" /etc/greetd/config.toml 644
  rendered=$(make_temp); chezmoi execute-template "$REPO_ROOT/system/var/lib/noctalia-greeter/greeter.toml.tmpl" >"$rendered"
  install_if_changed "$rendered" /var/lib/noctalia-greeter/greeter.toml 644 greeter:greeter
  install_if_changed "$REPO_ROOT/system/usr/share/wayland-sessions/hyprland-uwsm-quiet.desktop" /usr/share/wayland-sessions/hyprland-uwsm-quiet.desktop 644
  run_as_root systemctl enable greetd.service;;
 validate|pre-aur|pre-home);; *) exit 2;; esac
