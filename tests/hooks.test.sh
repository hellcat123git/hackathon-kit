#!/usr/bin/env bash
# Hook tests (plan §18). Feeds fake hook JSON to each script and checks the exit code.
# Run: bash tests/hooks.test.sh   (make hooks-test). Needs bash + jq + git.
set -uo pipefail

KIT="$(cd "$(dirname "$0")/.." && pwd)"
H="$KIT/.claude/hooks"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Throwaway project so git-aware hooks have a real repo.
P="$TMP/proj"
mkdir -p "$P/frontend" "$P/backend" "$P/status" "$P/contract" "$P/src"
(cd "$P" && git init -q && printf '.env\n.env.local\n' >.gitignore &&
  echo 'x' >tracked.txt && echo 'A=1' >.env.tracked && git add -f .gitignore tracked.txt .env.tracked &&
  git -c user.email=t@t -c user.name=t commit -qm init)

pass=0
fail=0

# check <name> <expected exit> <script> <json> [VAR=value ...]
check() {
  local name="$1" want="$2" script="$3" json="$4" got
  shift 4
  printf '%s' "$json" | env -u HK_ROLE -u HK_CONTRACT_OWNER -u HK_FREEZE_AT CLAUDE_PROJECT_DIR="$P" "$@" \
    bash "$H/$script" >"$TMP/out" 2>"$TMP/err"
  got=$?
  if [ "$got" = "$want" ]; then
    pass=$((pass + 1)); echo "PASS  $name"
  else
    fail=$((fail + 1)); echo "FAIL  $name (exit $got, want $want)"; sed 's/^/      /' "$TMP/err" | head -n 5
  fi
}

write() { jq -nc --arg f "$1" --arg c "${2:-hello}" '{hook_event_name:"PreToolUse",tool_name:"Write",tool_input:{file_path:$f,content:$c}}'; }
edit() { jq -nc --arg f "$1" --arg c "$2" '{hook_event_name:"PreToolUse",tool_name:"Edit",tool_input:{file_path:$f,old_string:"a",new_string:$c}}'; }
bashcmd() { jq -nc --arg c "$1" '{hook_event_name:"PreToolUse",tool_name:"Bash",tool_input:{command:$c}}'; }

# Fake secrets built at runtime so this file itself never contains one.
SK="sk-ant-api03-$(printf 'A%.0s' $(seq 1 40))"
AK="AKIA$(printf 'Q%.0s' $(seq 1 16))"
GH="ghp_$(printf 'x%.0s' $(seq 1 36))"

echo "== guard-lane"
check "frontend -> backend/app.py blocked" 2 guard-lane.sh "$(write "$P/backend/app.py")" HK_ROLE=frontend
check "frontend -> frontend/x.tsx allowed" 0 guard-lane.sh "$(write "$P/frontend/x.tsx")" HK_ROLE=frontend
check "frontend -> status/frontend.md allowed" 0 guard-lane.sh "$(write "$P/status/frontend.md")" HK_ROLE=frontend
check "frontend -> status/backend.md blocked" 2 guard-lane.sh "$(write "$P/status/backend.md")" HK_ROLE=frontend
check "backend -> frontend/page.tsx blocked" 2 guard-lane.sh "$(write "$P/frontend/page.tsx")" HK_ROLE=backend
check "backend -> docs/x.md allowed" 0 guard-lane.sh "$(write "$P/docs/x.md")" HK_ROLE=backend
check "frontend -> backend-notes.md (prefix only) allowed" 0 guard-lane.sh "$(write "$P/backend-notes.md")" HK_ROLE=frontend
check "relative path backend/app.py blocked" 2 guard-lane.sh "$(write "backend/app.py")" HK_ROLE=frontend
check "HK_ROLE unset (solo) allows backend/" 0 guard-lane.sh "$(write "$P/backend/app.py")"

echo "== guard-contract"
check "non-owner -> contract/openapi.yaml blocked" 2 guard-contract.sh "$(write "$P/contract/openapi.yaml")" HK_CONTRACT_OWNER=0
check "owner -> contract/openapi.yaml allowed" 0 guard-contract.sh "$(write "$P/contract/openapi.yaml")" HK_CONTRACT_OWNER=1
check "unset owner -> contract/openapi.yaml blocked" 2 guard-contract.sh "$(write "$P/contract/openapi.yaml")"
check "non-owner -> contract/CHANGELOG.md allowed" 0 guard-contract.sh "$(write "$P/contract/CHANGELOG.md")"

echo "== guard-secrets"
check "sk-ant key in src/x.ts blocked" 2 guard-secrets.sh "$(write "$P/src/x.ts" "const k = \"$SK\"")"
check "AKIA key via Edit blocked" 2 guard-secrets.sh "$(edit "$P/src/aws.py" "key = '$AK'")"
check "ghp_ token blocked" 2 guard-secrets.sh "$(write "$P/src/gh.ts" "t=$GH")"
check "private key block blocked" 2 guard-secrets.sh "$(write "$P/src/k.pem" "-----BEGIN RSA PRIVATE KEY-----")"
check ".env.example without secrets allowed" 0 guard-secrets.sh "$(write "$P/.env.example" "ANTHROPIC_API_KEY=")"
check ".env.example with a real key blocked" 2 guard-secrets.sh "$(write "$P/.env.example" "ANTHROPIC_API_KEY=$SK")"
check ".env (gitignored) with a key allowed" 0 guard-secrets.sh "$(write "$P/.env" "ANTHROPIC_API_KEY=$SK")"
check ".env.prod (not ignored) blocked" 2 guard-secrets.sh "$(write "$P/.env.prod" "A=1")"
check ".env.tracked (tracked) blocked" 2 guard-secrets.sh "$(write "$P/.env.tracked" "A=2")"
check "plain code allowed" 0 guard-secrets.sh "$(write "$P/src/ok.ts" "const task = 'sk-short'")"

echo "== guard-dangerous-bash"
check "git push --force blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git push --force")"
check "git push -f origin x blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git push -f origin fe/x")"
check "git push -uf blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git push -uf origin fe/x")"
check "git push --force-with-lease blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git push --force-with-lease origin fe/x")"
check "git push origin +fe/x blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git push origin +fe/x")"
check "git push origin demo blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git push origin demo")"
check "git push origin HEAD:demo blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git push origin HEAD:demo")"
check "git -C dir push origin demo blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git -C /tmp/x push origin demo")"
check "chained: npm test && git push origin demo blocked" 2 guard-dangerous-bash.sh "$(bashcmd "npm test && git push origin demo")"
check "git push origin fe/login allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git push origin fe/login")"
check "git push origin fe/demo-page allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git push origin fe/demo-page")"
check "git push -u origin demo-fix allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git push -u origin demo-fix")"
check "git push --follow-tags allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git push --follow-tags origin fe/x")"
check "git reset --hard blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git reset --hard")"
check "git reset --hard HEAD~1 blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git reset --hard HEAD~1")"
check "git reset --soft allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git reset --soft HEAD~1")"
check "rm -rf / blocked" 2 guard-dangerous-bash.sh "$(bashcmd "rm -rf /")"
check "rm -rf ~ blocked" 2 guard-dangerous-bash.sh "$(bashcmd "rm -rf ~")"
check "rm -fr \$HOME blocked" 2 guard-dangerous-bash.sh "$(bashcmd 'rm -fr "$HOME"')"
check "sudo rm -r -f /* blocked" 2 guard-dangerous-bash.sh "$(bashcmd "sudo rm -r -f /*")"
check "rm -rf node_modules allowed by hook (permissions.deny still blocks rm -rf)" 0 guard-dangerous-bash.sh "$(bashcmd "rm -rf node_modules")"
check "checkout demo && merge blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git checkout demo && git merge main")"
check "switch demo; merge blocked" 2 guard-dangerous-bash.sh "$(bashcmd "git switch demo; git merge --no-ff fe/x")"
check "checkout demo alone allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git checkout demo")"
check "commit message mentioning force allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git commit -m 'never use --force or reset --hard'")"
check "git status allowed" 0 guard-dangerous-bash.sh "$(bashcmd "git status")"
check "empty command allowed" 0 guard-dangerous-bash.sh '{"tool_name":"Bash","tool_input":{}}'

echo "== stop-check"
check "stop_hook_active true -> 0 (frontend, dirty tree)" 0 stop-check.sh '{"hook_event_name":"Stop","stop_hook_active":true}' HK_ROLE=frontend
echo 'x' >"$P/frontend/new.tsx"
touch -t 202001010000 "$P/status/frontend.md"
check "dirty code + stale status -> 2" 2 stop-check.sh '{"hook_event_name":"Stop","stop_hook_active":false}' HK_ROLE=frontend
touch "$P/status/frontend.md"
check "dirty code + fresh status -> 0" 0 stop-check.sh '{"hook_event_name":"Stop","stop_hook_active":false}' HK_ROLE=frontend
check "solo mode never blocks" 0 stop-check.sh '{"hook_event_name":"Stop","stop_hook_active":false}'

echo "== post-edit-check"
echo 'x = 1' >"$P/src/a.py"
echo 'const a = 1' >"$P/src/a.ts"
NOTOOL="HK_FMT_PY=hk-missing-tool-xyz --fix"
check "formatter missing -> 0 with warning" 0 post-edit-check.sh "$(write "$P/src/a.py")" "$NOTOOL" HK_CHECK_PY=hk-missing-tool-xyz
grep -q 'not installed' "$TMP/err" && { pass=$((pass + 1)); echo "PASS  missing-tool warning printed on stderr"; } ||
  { fail=$((fail + 1)); echo "FAIL  missing-tool warning printed on stderr"; }
check "failing check -> 2" 2 post-edit-check.sh "$(write "$P/src/a.ts")" HK_FMT_TS= "HK_CHECK_TS=false"
check "passing check -> 0" 0 post-edit-check.sh "$(write "$P/src/a.ts")" HK_FMT_TS= "HK_CHECK_TS=true"
seq 1 50 >"$TMP/noisy.sh"; printf '#!/bin/sh\ncat %s; exit 1\n' "$TMP/noisy.sh" >"$TMP/noisy"; chmod +x "$TMP/noisy"
check "failure output capped" 2 post-edit-check.sh "$(write "$P/src/a.ts")" HK_FMT_TS= "HK_CHECK_TS=$TMP/noisy"
[ "$(grep -c '^[0-9]' "$TMP/err")" -le 20 ] && { pass=$((pass + 1)); echo "PASS  failure output is at most 20 lines"; } ||
  { fail=$((fail + 1)); echo "FAIL  failure output is at most 20 lines"; }
check "unknown extension -> 0" 0 post-edit-check.sh "$(write "$P/tracked.txt")"

echo "== session-start / lib"
check "session-start runs (solo)" 0 session-start.sh '{"hook_event_name":"SessionStart","source":"startup"}'
grep -q 'unset' "$TMP/out" && { pass=$((pass + 1)); echo "PASS  session-start mentions HK_ROLE unset"; } ||
  { fail=$((fail + 1)); echo "FAIL  session-start mentions HK_ROLE unset"; }
printf '## Now\nbuilding login\n## Done (last 3)\nold\n## Blocked on\nnothing\n' >"$P/status/backend.md"
check "session-start runs (frontend)" 0 session-start.sh '{"hook_event_name":"SessionStart","source":"startup"}' HK_ROLE=frontend "HK_FREEZE_AT=2099-01-01T12:00:00Z"
grep -q 'building login' "$TMP/out" && ! grep -q '^old$' "$TMP/out" && { pass=$((pass + 1)); echo "PASS  session-start shows other lane's Now, hides Done"; } ||
  { fail=$((fail + 1)); echo "FAIL  session-start shows other lane's Now, hides Done"; }
e1="$(bash -c ". '$H/lib.sh'; hk_epoch 2030-01-01T00:00:00Z")"
e2="$(bash -c ". '$H/lib.sh'; hk_epoch 2030-01-01T01:00+01:00")"
[ "$e1" = 1893456000 ] && [ "$e2" = 1893456000 ] && { pass=$((pass + 1)); echo "PASS  hk_epoch parses ISO-8601 (Z and +01:00)"; } ||
  { fail=$((fail + 1)); echo "FAIL  hk_epoch parses ISO-8601 (got '$e1' '$e2')"; }

echo
echo "hooks.test: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
