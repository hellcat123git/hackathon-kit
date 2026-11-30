#!/usr/bin/env bash
# Stop: if code changed since the last commit and status/<role>.md wasn't touched in 30 min,
# block once (exit 2) so Claude updates the status file and runs tests.
# Exits 0 when stop_hook_active is true (Claude is already continuing because of a Stop hook),
# which prevents an infinite loop. Solo mode (HK_ROLE unset) never blocks.
set -euo pipefail
. "$(dirname "$0")/lib.sh"
hk_read_input

[ "$(hk_get '.stop_hook_active')" = "true" ] && exit 0
role="${HK_ROLE:-}"
case "$role" in frontend | backend) ;; *) exit 0 ;; esac

root="$(hk_root)"
cd "$root" 2>/dev/null || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0

# changed or untracked files, excluding docs/status/markdown
code_changed="$(git status --porcelain --untracked-files=all 2>/dev/null | cut -c4- | sed 's/.* -> //' |
  grep -Ev '^(status/|docs/)|\.md$' | head -n 1 || true)"
[ -z "$code_changed" ] && exit 0

status="status/$role.md"
if [ -f "$status" ] && [ -n "$(find "$status" -mmin -30 2>/dev/null)" ]; then
  exit 0
fi
hk_block "Code changed since the last commit (e.g. $code_changed) but $status is older than 30 min. Update status/$role.md and run the test-runner before stopping."
