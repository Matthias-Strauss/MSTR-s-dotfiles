#!/usr/bin/env bash
set -euo pipefail
source "${REPO_ROOT:?}/bootstrap/lib.sh"
case ${1:?phase required} in
 validate)
  [[ $(findmnt -no FSTYPE /) == btrfs ]] || die 'limine-btrfs requires a Btrfs root filesystem'
  [[ $(findmnt -no OPTIONS /) == *'subvol=/@'* ]] || die 'limine-btrfs requires / mounted from subvolume /@'
  [[ $(findmnt -no FSTYPE /boot) == vfat ]] || die 'limine-btrfs requires /boot mounted as vfat ESP'
  LIMINE_ROOT_UUID=$(findmnt -no UUID /); [[ -n $LIMINE_ROOT_UUID ]] || die 'limine-btrfs requires a root UUID'; export LIMINE_ROOT_UUID;;
 post-home)
  rendered=$(make_temp); chezmoi execute-template "$REPO_ROOT/system/etc/default/limine.tmpl" >"$rendered"; install_if_changed "$rendered" /etc/default/limine 644;;
 pre-aur|pre-home);; *) exit 2;; esac
