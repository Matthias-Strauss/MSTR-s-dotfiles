#!/usr/bin/env bash
set -euo pipefail
usage() { echo 'usage: export-public-repo.sh DEST [--acknowledge-private-history]' >&2; exit 2; }
[[ $# -ge 1 && $# -le 2 ]] || usage
DEST=$1; ACK=${2:-}; [[ -z $ACK || $ACK == --acknowledge-private-history ]] || usage
[[ ! -e $DEST ]] || { echo "destination exists: $DEST" >&2; exit 1; }
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd); cd "$ROOT"
./scripts/check-portability.sh
if ! gitleaks git --redact --no-banner >/dev/null; then
 [[ $ACK == --acknowledge-private-history ]] || { echo 'history contains a redacted secret finding; rotate it and pass --acknowledge-private-history' >&2; exit 1; }
fi
mkdir -p "$DEST"
cleanup_export() { rm -rf -- "$DEST"; }
trap cleanup_export ERR
while IFS= read -r -d '' path; do
 [[ -e $path || -L $path ]] || continue
 mkdir -p "$DEST/$(dirname "$path")"
 cp -a -- "$path" "$DEST/$path"
done < <(git ls-files --cached --others --exclude-standard -z)
(
 cd "$DEST"
 git init -b main
 gitleaks dir --redact --no-banner .
)
trap - ERR
printf 'Created uncommitted public export at %s\n' "$DEST"
