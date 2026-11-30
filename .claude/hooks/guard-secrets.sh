#!/usr/bin/env bash
# PreToolUse (Edit|Write|MultiEdit): keep secrets out of git.
# 1. Real env files (.env, .env.local, ...) may only be written if git ignores them and they are untracked.
#    Template files (.env.example/.sample/.template/.dist) are allowed, but get the content scan below.
# 2. New content (Write content, Edit new_string, MultiEdit edits[].new_string) that looks like a key
#    is blocked in any file git does not ignore.
set -euo pipefail
. "$(dirname "$0")/lib.sh"
hk_read_input

rel="$(hk_file_rel)"
[ -z "$rel" ] && exit 0
root="$(hk_root)"
base="${rel##*/}"

ignored=0
git -C "$root" check-ignore -q -- "$rel" 2>/dev/null && ignored=1
tracked=0
git -C "$root" ls-files --error-unmatch -- "$rel" >/dev/null 2>&1 && tracked=1

case "$base" in
  .env.example | .env.sample | .env.template | .env.dist | *.example) ;;
  .env | .env.*)
    if [ "$tracked" = 1 ] || [ "$ignored" = 0 ]; then
      hk_block "Blocked: $rel is an env file that git would commit (tracked or not in .gitignore). Add it to .gitignore (and 'git rm --cached $rel' if tracked), or put placeholders in .env.example."
    fi
    exit 0
    ;;
esac

# Ignored, untracked files may hold secrets (e.g. .env).
[ "$ignored" = 1 ] && [ "$tracked" = 0 ] && exit 0

content="$(printf '%s' "$HK_INPUT" | jq -r '[.tool_input.content, .tool_input.new_string, (.tool_input.edits[]?.new_string)] | map(select(. != null)) | join("\n")' 2>/dev/null || true)"
[ -z "$content" ] && exit 0

# name|ERE pattern
patterns='Anthropic/OpenAI key (sk-...)|sk-[A-Za-z0-9_-]{20,}
AWS access key (AKIA...)|AKIA[0-9A-Z]{16}
private key block|-----BEGIN [A-Z ]*PRIVATE KEY-----
GitHub token (ghp_/gho_/ghs_...)|gh[pousr]_[A-Za-z0-9]{30,}
GitHub fine-grained token|github_pat_[A-Za-z0-9_]{30,}
Slack token (xox...)|xox[abposr]-[A-Za-z0-9-]{10,}
Google API key (AIza...)|AIza[0-9A-Za-z_-]{35}
Stripe live key|[rs]k_live_[0-9A-Za-z]{20,}'

while IFS='|' read -r name re; do
  if printf '%s' "$content" | grep -Eq -- "$re"; then
    hk_block "Blocked: content for $rel looks like a secret ($name). Put it in .env (gitignored) and read it from the environment; use a placeholder in code and .env.example."
  fi
done <<EOF
$patterns
EOF
exit 0
