#!/usr/bin/env bash
# Status line: <role> | <branch> | <model> | ctx <pct>% | $<cost> | <hh:mm> to freeze
# Input JSON fields used (https://code.claude.com/docs/en/statusline): model.display_name,
# workspace.current_dir, context_window.used_percentage (may be null early), cost.total_cost_usd.
# The JSON has no git branch field, so the branch comes from git. ctx is red above 60%.
set -uo pipefail
. "$(dirname "$0")/hooks/lib.sh"
in="$(cat)"

IFS=$'\x1f' read -r model dir pct cost <<EOF
$(printf '%s' "$in" | jq -r '[.model.display_name // "?", .workspace.current_dir // .cwd // ".", (.context_window.used_percentage // "" | tostring), (.cost.total_cost_usd // 0 | tostring)] | join("\u001f")' 2>/dev/null)
EOF

role="${HK_ROLE:-solo}"
branch="$(git -C "${dir:-.}" branch --show-current 2>/dev/null)"
[ -z "$branch" ] && branch="-"

ctx="ctx --"
if [ -n "${pct:-}" ]; then
  p="${pct%%.*}"
  ctx="ctx ${p}%"
  [ "$p" -gt 60 ] 2>/dev/null && ctx="\033[31m${ctx}\033[0m"
fi

line="$role | $branch | ${model:-?} | $ctx | \$$(printf '%.2f' "${cost:-0}" 2>/dev/null || echo 0)"

if [ -n "${HK_FREEZE_AT:-}" ]; then
  freeze="$(hk_epoch "$HK_FREEZE_AT")"
  if [ -n "$freeze" ]; then
    left=$(((freeze - $(date +%s)) / 60))
    if [ $left -le 0 ]; then line="$line | \033[31mFROZEN\033[0m"
    else line="$line | $(printf '%d:%02d' $((left / 60)) $((left % 60))) to freeze"; fi
  fi
fi
printf '%b\n' "$line"
