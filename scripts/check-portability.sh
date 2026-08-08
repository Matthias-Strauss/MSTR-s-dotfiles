#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
[[ ${1:-} == '' || ${1:-} == --history ]] || { echo 'usage: check-portability.sh [--history]' >&2; exit 2; }
status=0
report() { printf 'portability: %s\n' "$1" >&2; status=1; }
while IFS= read -r -d '' path; do
 case $path in .git/*|.claude/*|dot_ssh/*|dot_gnupg/*|dot_aws/*|dot_kube/*|dot_config/gh/*|dot_config/nchat/*|private_dot_netrc|private_dot_npmrc|private_dot_pypirc) report "unsafe source path: $path";; esac
 if [[ -f $path && $path != scripts/check-portability.sh ]] && LC_ALL=C grep -E -q '/home/[^/[:space:]]+|[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}|(id_rsa|credentials|\.netrc|\.npmrc|\.pypirc)' "$path"; then report "portable content violation: $path"; fi
done < <(git ls-files --cached --others --exclude-standard -z)
command -v gitleaks >/dev/null || { report 'gitleaks is required'; exit "$status"; }
gitleaks dir --redact --no-banner . >/dev/null || { report 'gitleaks current-tree finding'; }
if [[ ${1:-} == --history ]]; then
 if ! gitleaks git --redact --no-banner >/dev/null; then printf '%s\n' 'history: redacted gitleaks finding (advisory; rotate before export acknowledgement)' >&2; fi
fi
exit "$status"
