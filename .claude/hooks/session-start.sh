#!/usr/bin/env bash
# SessionStart: short briefing. Stdout is added to Claude's context, so keep it brief.
# Prints: role, branch, behind-upstream count, freeze countdown, the other lane's
# Now / Blocked on / Requests sections (<=25 lines), and contract/CHANGELOG.md lines
# added since this clone's last session (snapshot kept in .git/, never committed).
set -euo pipefail
. "$(dirname "$0")/lib.sh"
hk_read_input || true

root="$(hk_root)"
cd "$root" 2>/dev/null || exit 0

role="${HK_ROLE:-}"
case "$role" in
  frontend) other=backend ;;
  backend) other=frontend ;;
  *) other="" ;;
esac

echo "== hackathon-kit session =="
if [ -n "$other" ]; then
  echo "Role: $role (lane guard on: don't write $other/ or status/$other.md). Contract owner: ${HK_CONTRACT_OWNER:-0}"
else
  echo "Role: HK_ROLE is unset${role:+ or invalid ('$role')} -> solo mode, lane guard OFF. Set HK_ROLE=frontend|backend in .claude/settings.local.json env."
fi

if git rev-parse --git-dir >/dev/null 2>&1; then
  echo "Branch: $(git branch --show-current 2>/dev/null || echo '?')"
  # quiet fetch, capped at ~5s so a slow network never stalls the session
  GIT_TERMINAL_PROMPT=0 git fetch --quiet >/dev/null 2>&1 &
  pid=$!
  n=0
  while kill -0 "$pid" 2>/dev/null && [ $n -lt 10 ]; do sleep 0.5; n=$((n + 1)); done
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  behind="$(git rev-list --count 'HEAD..@{u}' 2>/dev/null || true)"
  if [ -n "$behind" ] && [ "$behind" != "0" ]; then
    echo "Behind upstream by $behind commit(s): run 'git pull --rebase' (or /sync)."
  fi
fi

if [ -n "${HK_FREEZE_AT:-}" ]; then
  freeze="$(hk_epoch "$HK_FREEZE_AT")"
  if [ -n "$freeze" ]; then
    left=$(((freeze - $(date +%s)) / 60))
    if [ $left -le 0 ]; then echo "FEATURE FREEZE passed ($HK_FREEZE_AT): polish and demo only."
    else echo "Freeze in $((left / 60))h$((left % 60))m ($HK_FREEZE_AT)."; fi
  fi
fi

if [ -n "$other" ] && [ -f "status/$other.md" ]; then
  echo "-- status/$other.md (Now / Blocked / Requests) --"
  awk '/^## /{keep = ($0 ~ /^## (Now|Blocked|Requests)/)} keep && NF' "status/$other.md" | head -n 25
fi

log="contract/CHANGELOG.md"
gitdir="$(git rev-parse --git-dir 2>/dev/null || true)"
if [ -f "$log" ] && [ -n "$gitdir" ]; then
  seen="$gitdir/hk-contract-changelog.seen"
  if [ -f "$seen" ]; then
    new="$(diff "$seen" "$log" 2>/dev/null | sed -n 's/^> //p' | grep -v '^[[:space:]]*$' | head -n 15 || true)"
    if [ -n "$new" ]; then
      echo "-- New contract changes since your last session --"
      printf '%s\n' "$new"
    fi
  fi
  cp "$log" "$seen" 2>/dev/null || true
fi
exit 0
