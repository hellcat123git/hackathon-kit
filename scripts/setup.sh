#!/usr/bin/env bash
# One-command setup per person (SYSTEM_PLAN §16).
# Usage: scripts/setup.sh [--role frontend|backend] [--owner 0|1] [--third-party yes|no]
set -euo pipefail

cd "$(dirname "$0")/.."
ROLE="" OWNER="" THIRD=""
while [ $# -gt 0 ]; do
  case "$1" in
    --role) ROLE="${2:?}"; shift ;;
    --owner) OWNER="${2:?}"; shift ;;
    --third-party) THIRD="${2:?}"; shift ;;
    -h|--help) sed -n '2,3p' "$0"; exit 0 ;;
    *) echo "unknown flag: $1" >&2; exit 1 ;;
  esac
  shift
done

ok() { echo "  ok    $1"; }
warn() { echo "  WARN  $1"; }
FAIL=0
fail() { echo "  FAIL  $1"; FAIL=1; }

echo "== Prerequisites"
for c in git jq claude; do
  if command -v "$c" >/dev/null 2>&1; then ok "$c"; else fail "$c not found"; fi
done
if command -v gh >/dev/null 2>&1; then
  if gh auth status >/dev/null 2>&1; then ok "gh (logged in)"; else fail "gh not logged in: run 'gh auth login'"; fi
else fail "gh not found (https://cli.github.com)"; fi
if command -v node >/dev/null 2>&1 && command -v npx >/dev/null 2>&1; then ok "node $(node --version)/npx"; else fail "node/npx not found (needed for mock, types, MCP servers)"; fi
command -v pnpm >/dev/null 2>&1 && ok "pnpm" || warn "pnpm not found (optional)"
command -v uv >/dev/null 2>&1 && ok "uv" || warn "uv not found (optional; needed for a Python backend)"
[ "$FAIL" = 0 ] || { echo "Fix the FAIL items above, then re-run."; exit 1; }

echo "== Personal settings (.claude/settings.local.json)"
LOCAL=.claude/settings.local.json EXAMPLE=.claude/settings.local.json.example
if [ -f "$LOCAL" ]; then
  ok "$LOCAL exists, leaving it alone (role: $(jq -r '.env.HK_ROLE // "?"' "$LOCAL"))"
else
  [ -f "$EXAMPLE" ] || { echo "missing $EXAMPLE" >&2; exit 1; }
  while [[ "$ROLE" != frontend && "$ROLE" != backend ]]; do
    [ -t 0 ] || { echo "pass --role frontend|backend" >&2; exit 1; }
    read -r -p "  Your lane (frontend|backend): " ROLE
  done
  while [[ "$OWNER" != 0 && "$OWNER" != 1 ]]; do
    [ -t 0 ] || { echo "pass --owner 0|1" >&2; exit 1; }
    read -r -p "  Are you the contract owner? (1=yes, 0=no): " OWNER
  done
  jq --arg r "$ROLE" --arg o "$OWNER" '.env.HK_ROLE=$r | .env.HK_CONTRACT_OWNER=$o' "$EXAMPLE" >"$LOCAL"
  ok "wrote $LOCAL (HK_ROLE=$ROLE, HK_CONTRACT_OWNER=$OWNER)"
fi

echo "== Hooks"
chmod +x .claude/hooks/*.sh .claude/statusline.sh 2>/dev/null || warn "some hook/statusline files missing"
if [ -f tests/hooks.test.sh ]; then
  bash tests/hooks.test.sh || { echo "hook tests failed" >&2; exit 1; }
else warn "tests/hooks.test.sh not found, skipped"; fi

echo "== Third-party tools (ponytail, superpowers, impeccable, rtk)"
if [ -z "$THIRD" ] && [ -t 0 ]; then read -r -p "  Run scripts/install-third-party.sh now? [y/N] " THIRD; fi
if [[ "$THIRD" =~ ^[Yy] ]]; then bash scripts/install-third-party.sh; else echo "  skipped (run 'make install-third-party' later)"; fi

if grep -q 'graphify hook-guard' .claude/settings.json 2>/dev/null && ! command -v graphify >/dev/null 2>&1; then
  warn "this repo uses graphify but the CLI is missing: uv tool install graphifyy"
fi

cat <<'EOF'
== Next steps
  1. Restart Claude Code in this folder, run /mcp: playwright and context7 should connect.
  2. At kickoff, one person runs /kickoff (fills TIMELINE, DEMO, HK_FREEZE_AT).
  3. Start a session with /sync; see docs/COORDINATION.md for the lane protocol.
  4. make help  lists mock, types, check, demo-check, hooks-test.
EOF
