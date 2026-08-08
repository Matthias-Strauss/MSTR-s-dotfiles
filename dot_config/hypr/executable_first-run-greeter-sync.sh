#!/usr/bin/env bash
# One-time: push wallpaper/palette/monitor layout into noctalia-greeter right
# after a fresh setup, so the login screen isn't stuck on defaults before you
# ever touch Noctalia's theme settings. Requires confirming one polkit
# password prompt (org.noctalia.greeter.apply-appearance is auth_admin by
# design, no caching -- see chezmoi repo notes). After this first sync,
# Noctalia's own "Auto-Sync Greeter" setting keeps it current (each of those
# syncs will also prompt for a password, same reason).
set -euo pipefail

marker="$HOME/.local/state/noctalia-greeter-synced"
[ -e "$marker" ] && exit 0

for _ in $(seq 1 20); do
    noctalia msg status >/dev/null 2>&1 && break
    sleep 0.5
done

if noctalia msg greeter-sync; then
    mkdir -p "$(dirname "$marker")"
    touch "$marker"
fi
