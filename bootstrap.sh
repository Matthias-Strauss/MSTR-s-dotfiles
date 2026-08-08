#!/usr/bin/env bash
# Portable CachyOS dotfiles bootstrap entry point.
set -euo pipefail
REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
source "$REPO_ROOT/bootstrap/lib.sh"
source "$REPO_ROOT/bootstrap/registry.sh"
PROFILE=; COMPONENT_ARGS=(); EXCLUDE_ARGS=(); GIT_NAME=; GIT_EMAIL=; KEYBOARD_LAYOUT=; GREETER_WIDTH=; GREETER_HEIGHT=; GREETER_SCALE=; LIST=0; SELECTION_GIVEN=0; PERSONALIZATION_GIVEN=0
split_ids() { local raw=$1 x; IFS=, read -r -a _parts <<<"$raw"; for x in "${_parts[@]}"; do [[ -n $x ]] || usage_error 'empty component name'; printf '%s\n' "$x"; done; }
help() { cat <<'EOF'
Usage: ./bootstrap.sh [options]
  --profile NAME                 minimal, portable-desktop, developer, workstation
  --components ID[,ID...]        repeatable additive component selection
  --exclude ID[,ID...]           repeatable exclusion after expansion
  --non-interactive --dry-run --list --help
  --git-name VALUE --git-email VALUE --keyboard-layout VALUE
  --greeter-width INT --greeter-height INT --greeter-scale NUMBER
EOF
}
while (($#)); do case $1 in
 --profile) PROFILE=${2:-}; [[ -n $PROFILE ]] || usage_error 'missing --profile value'; SELECTION_GIVEN=1; shift 2;;
 --components) [[ -n ${2:-} ]] || usage_error 'missing --components value'; while IFS= read -r x; do COMPONENT_ARGS+=("$x"); done < <(split_ids "$2"); SELECTION_GIVEN=1; shift 2;;
 --exclude) [[ -n ${2:-} ]] || usage_error 'missing --exclude value'; while IFS= read -r x; do EXCLUDE_ARGS+=("$x"); done < <(split_ids "$2"); SELECTION_GIVEN=1; shift 2;;
 --non-interactive) BOOTSTRAP_NONINTERACTIVE=1; shift;; --dry-run) BOOTSTRAP_DRY_RUN=1; shift;; --list) LIST=1; shift;; --help) help; exit 0;;
 --git-name) GIT_NAME=${2:-}; PERSONALIZATION_GIVEN=1; shift 2;; --git-email) GIT_EMAIL=${2:-}; PERSONALIZATION_GIVEN=1; shift 2;; --keyboard-layout) KEYBOARD_LAYOUT=${2:-}; PERSONALIZATION_GIVEN=1; shift 2;;
 --greeter-width) GREETER_WIDTH=${2:-}; PERSONALIZATION_GIVEN=1; shift 2;; --greeter-height) GREETER_HEIGHT=${2:-}; PERSONALIZATION_GIVEN=1; shift 2;; --greeter-scale) GREETER_SCALE=${2:-}; PERSONALIZATION_GIVEN=1; shift 2;;
 *) usage_error "unknown option: $1";; esac; done
if ((LIST)); then
 for p in minimal portable-desktop developer workstation; do printf '%s: %s\n' "$p" "${PROFILE_COMPONENTS[$p]}"; done
 for c in "${COMPONENT_ORDER[@]}"; do printf '%s%s — %s\n' "$c" "${COMPONENT_DEPS[$c]:+ -> ${COMPONENT_DEPS[$c]}}" "${COMPONENT_EFFECTS[$c]}"; done; exit 0
fi
[[ -z $PROFILE || -n ${PROFILE_COMPONENTS[$PROFILE]+x} ]] || usage_error "unknown profile: $PROFILE"
for c in "${COMPONENT_ARGS[@]}" "${EXCLUDE_ARGS[@]}"; do component_known "$c" || usage_error "unknown component: $c"; done
if [[ -n $GREETER_WIDTH || -n $GREETER_HEIGHT || -n $GREETER_SCALE ]]; then [[ $GREETER_WIDTH =~ ^[0-9]+$ && $GREETER_HEIGHT =~ ^[0-9]+$ && $GREETER_SCALE =~ ^[0-9]+([.][0-9]+)?$ ]] || usage_error 'greeter geometry requires width, height, and scale'; fi
if ((BOOTSTRAP_NONINTERACTIVE)) && (( ! SELECTION_GIVEN )); then usage_error '--non-interactive requires --profile or --components'; fi
if (( ! SELECTION_GIVEN )) && [[ -t 0 ]]; then
 printf 'Select profile [1] minimal [2] portable-desktop (default) [3] developer [4] workstation: '; read -r choice; case ${choice:-2} in 1) PROFILE=minimal;;2) PROFILE=portable-desktop;;3) PROFILE=developer;;4) PROFILE=workstation;;*) usage_error 'invalid profile selection';; esac
 printf 'Additional components (comma-separated; blank for none): '; read -r add; [[ -z $add ]] || while IFS= read -r x; do COMPONENT_ARGS+=("$x"); done < <(split_ids "$add"); SELECTION_GIVEN=1
fi
if [[ -n $PROFILE ]]; then requested=( ${PROFILE_COMPONENTS[$PROFILE]} "${COMPONENT_ARGS[@]}" ); else requested=("${COMPONENT_ARGS[@]}"); PROFILE=custom; fi
((${#requested[@]})) || usage_error 'choose a profile or components'
expand_components "${requested[@]}"
for excluded in "${EXCLUDE_ARGS[@]}"; do
 for c in "${RESOLVED_COMPONENTS[@]}"; do
  [[ $c == "$excluded" ]] || continue
  for d in "${RESOLVED_COMPONENTS[@]}"; do
   if [[ " ${COMPONENT_DEPS[$d]} " == *" $excluded "* && $d != "$excluded" ]]; then
    die "cannot exclude required dependency $excluded (needed by $d)" 2
   fi
  done
 done
done
for excluded in "${EXCLUDE_ARGS[@]}"; do
 filtered=(); for c in "${RESOLVED_COMPONENTS[@]}"; do [[ $c == "$excluded" ]] || filtered+=("$c"); done
 RESOLVED_COMPONENTS=("${filtered[@]}")
done
if ((BOOTSTRAP_DRY_RUN)); then
 printf 'profile: %s\ncomponents: %s\nnative packages:\n' "$PROFILE" "${RESOLVED_COMPONENTS[*]}"; manifest_union native; printf 'AUR packages:\n'; manifest_union aur; printf 'system targets: selected component handlers only\nhome paths: chezmoi managed projection\nnetwork actions: pacman, paru, GitHub, Bun, Rust, model, Noctalia downloads\nservice changes: greetd (enable only), podman.socket (user enable/start)\n'; exit 0
fi
# All component validation occurs before bootstrap prerequisites or mutation.
invoke_phase validate
if contains_component limine-btrfs; then LIMINE_ROOT_UUID=$(findmnt -no UUID /); export LIMINE_ROOT_UUID; fi
require_preflight
bootstrap_args=(-S --needed); if (( BOOTSTRAP_NONINTERACTIVE )); then bootstrap_args+=(--noconfirm); fi
run_as_root pacman "${bootstrap_args[@]}" git chezmoi paru
if [[ $REPO_ROOT != "$(chezmoi source-path 2>/dev/null || true)" ]]; then run chezmoi init --guess-repo-url=false "$REPO_ROOT"; fi
SOURCE_ROOT=$(chezmoi source-path); REPO_ROOT=$SOURCE_ROOT
# The template records supplied values; Chezmois preserves omitted values on reruns.
export CHEZMOI_BOOTSTRAP_PROFILE=$PROFILE CHEZMOI_BOOTSTRAP_COMPONENTS="${RESOLVED_COMPONENTS[*]}" CHEZMOI_USER_GIT_NAME=$GIT_NAME CHEZMOI_USER_GIT_EMAIL=$GIT_EMAIL CHEZMOI_USER_KEYBOARD_LAYOUT=$KEYBOARD_LAYOUT CHEZMOI_GREETER_WIDTH=$GREETER_WIDTH CHEZMOI_GREETER_HEIGHT=$GREETER_HEIGHT CHEZMOI_GREETER_SCALE=$GREETER_SCALE
run chezmoi init --source "$REPO_ROOT" --prompt
manifest_union native | install_packages pacman
invoke_phase pre-aur
manifest_union aur | install_packages paru
invoke_phase pre-home
run chezmoi apply
invoke_phase post-home
cat <<'NEXT'
Bootstrap complete. Reboot manually; greetd is enabled but not started. First Noctalia greeter sync asks through polkit. `gh auth login` and OMP `/login openai-codex` remain interactive.
NEXT
