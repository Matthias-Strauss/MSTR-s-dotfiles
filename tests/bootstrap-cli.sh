#!/usr/bin/env bash
set -euo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
run() { "$ROOT/bootstrap.sh" "$@"; }
run --list | grep -F 'portable-desktop: core desktop noctalia' >/dev/null
run --profile minimal --dry-run | grep -F 'components: core' >/dev/null
run --profile developer --dry-run | grep -F 'components: core desktop noctalia development neovim containers' >/dev/null
run --components assistant --dry-run | grep -F 'components: core development assistant' >/dev/null
if run --non-interactive --dry-run >/dev/null 2>&1; then exit 1; fi
if run --profile portable-desktop --exclude core --dry-run >/dev/null 2>&1; then exit 1; fi
if run --profile nope --dry-run >/dev/null 2>&1; then exit 1; fi
if run --components greeter --greeter-width 1920 --dry-run >/dev/null 2>&1; then exit 1; fi
