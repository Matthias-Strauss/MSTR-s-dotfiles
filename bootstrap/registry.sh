#!/usr/bin/env bash
# shellcheck shell=bash
COMPONENT_ORDER=(core system-tools desktop noctalia applications development neovim containers assistant greeter laptop-power display-ddc amd-graphics native-build-tuning limine-btrfs)
declare -A COMPONENT_DEPS=(
  [core]='' [system-tools]='' [desktop]='core' [noctalia]='desktop' [applications]='desktop'
  [development]='core' [neovim]='development' [containers]='core' [assistant]='development'
  [greeter]='noctalia' [laptop-power]='desktop' [display-ddc]='noctalia' [amd-graphics]='desktop'
  [native-build-tuning]='development' [limine-btrfs]='system-tools'
)
declare -A PROFILE_COMPONENTS=(
  [minimal]='core'
  [portable-desktop]='core desktop noctalia'
  [developer]='core desktop noctalia development neovim containers'
  [workstation]='core system-tools desktop noctalia applications development neovim containers assistant greeter'
)
declare -A COMPONENT_EFFECTS=(
 [core]='shell, Git, chezmoi, and package prerequisites' [system-tools]='filesystem and recovery tools'
 [desktop]='Hyprland desktop and shared graphics stack' [noctalia]='Noctalia shell and portable seed'
 [applications]='optional desktop applications' [development]='language toolchains'
 [neovim]='AstroNvim and Neovim configuration' [containers]='rootless Podman socket'
 [assistant]='OMP tooling and local models' [greeter]='greetd and Noctalia greeter'
 [laptop-power]='laptop firmware and power policy' [display-ddc]='DDC/CI tooling'
 [amd-graphics]='AMD graphics stack' [native-build-tuning]='host-native makepkg tuning'
 [limine-btrfs]='Limine Btrfs boot configuration'
)
