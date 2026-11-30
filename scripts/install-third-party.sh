#!/usr/bin/env bash
# Install the third-party tools the kit uses (SYSTEM_PLAN §7.2) INTO ONE REPO ONLY.
# Never vendors anything, never enables a plugin globally.
#
# Usage: scripts/install-third-party.sh [--target DIR] [--dry-run] [--yes] [--only a,b] [--skip a,b] [--with graphify,rtk,rtk-hook]
#   default items : ponytail superpowers impeccable   (Claude Code plugins, repo-scoped)
#   opt-in items  : graphify                           (skill + hooks repo-scoped, CLI machine-wide)
#                   rtk rtk-hook                       (NOT repo-scoped, see below)
#                   opt-in items install only with --with or --only
#   --target DIR  repo to install into (default: the current git repo)
#   --dry-run     print the commands, run nothing
#   --yes         answer yes to every item (otherwise asked per item, default no)
#
# Scopes (claude plugin install --help; https://code.claude.com/docs/en/plugins/cli-reference):
#   project = <target>/.claude/settings.json (committed, the whole team gets it)
#   local   = <target>/.claude/settings.local.json (gitignored, this person only)
#   Claude Code still caches plugin files under ~/.claude/plugins, but they are only ENABLED in <target>.
#
# Sources (checked 2026-11-30):
#   ponytail     https://github.com/DietrichGebert/ponytail  marketplace "ponytail", plugin ponytail@ponytail
#   superpowers  https://github.com/obra/superpowers         superpowers@claude-plugins-official (anthropics/claude-plugins-official)
#   impeccable   https://github.com/pbakaus/impeccable       marketplace "impeccable", plugin impeccable@impeccable
#   graphify     https://github.com/Graphify-Labs/graphify    PyPI "graphifyy" (double y; other graphify* are unaffiliated)
#   rtk          https://github.com/rtk-ai/rtk               brew install rtk | official install.sh (NOT the crates.io "rtk")
set -euo pipefail

DRY=0 YES=0 ONLY="" SKIP="" WITH="" TARGET=""
while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY=1 ;;
    --yes|-y) YES=1 ;;
    --only) ONLY="${2:?--only needs a list}"; shift ;;
    --skip) SKIP="${2:?--skip needs a list}"; shift ;;
    --with) WITH="${2:?--with needs a list}"; shift ;;
    --target) TARGET="${2:?--target needs a dir}"; shift ;;
    -h|--help) sed -n '2,27p' "$0"; exit 0 ;;
    *) echo "unknown flag: $1" >&2; exit 1 ;;
  esac
  shift
done

TARGET="${TARGET:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
[ -d "$TARGET" ] || { echo "target not found: $TARGET" >&2; exit 1; }
cd "$TARGET"
echo "Installing into: $(pwd)  (repo-scoped; nothing is enabled globally)"

run() { echo "+ $*"; [ "$DRY" = 1 ] || "$@"; }

wanted() { # default items unless --only; opt-in items need --with or --only
  local i="$1" optin="${2:-0}"
  [[ ",$SKIP," == *",$i,"* ]] && return 1
  [ -n "$ONLY" ] && { [[ ",$ONLY," == *",$i,"* ]]; return; }
  [ "$optin" = 1 ] && { [[ ",$WITH," == *",$i,"* ]]; return; }
  return 0
}

ask() {
  [ "$DRY" = 1 ] && return 0
  [ "$YES" = 1 ] && return 0
  if [ ! -t 0 ]; then echo "  (no TTY, skipping; pass --yes to install)"; return 1; fi
  read -r -p "  $1 [y/N] " a
  [[ "$a" =~ ^[Yy] ]]
}

settings_file() { [ "$1" = local ] && echo .claude/settings.local.json || echo .claude/settings.json; }

# install_plugin <item> <plugin@marketplace> <marketplace-name> <marketplace-source> <project|local>
install_plugin() {
  local item="$1" id="$2" mname="$3" msrc="$4" scope="$5" f
  wanted "$item" || return 0
  f="$(settings_file "$scope")"
  echo "== $item ($id, scope: $scope -> $f)"
  if [ -f "$f" ] && jq -e --arg id "$id" '.enabledPlugins[$id] == true' "$f" >/dev/null 2>&1; then
    echo "  already enabled in $f, skipping"; return 0
  fi
  if ! command -v claude >/dev/null 2>&1 && [ "$DRY" = 0 ]; then echo "  claude CLI not found, skipping" >&2; return 0; fi
  ask "Install $id into this repo ($scope scope)?" || return 0
  if ! { [ -f "$f" ] && jq -e --arg m "$mname" '.extraKnownMarketplaces[$m]' "$f" >/dev/null 2>&1; }; then
    run claude plugin marketplace add "$msrc" --scope "$scope"
  fi
  run claude plugin install "$id" --scope "$scope"
}

install_plugin ponytail ponytail@ponytail ponytail DietrichGebert/ponytail project
# Plan phase only. Turn off its heavy TDD/review loops during build (see docs/COORDINATION.md).
install_plugin superpowers superpowers@claude-plugins-official claude-plugins-official anthropics/claude-plugins-official project
if wanted impeccable; then
  echo "NOTE: Impeccable is for the FRONTEND lane only (one design skill; do not also install Taste)."
  echo "      Installed at local scope: this repo, this person only. Backend person: --skip impeccable."
fi
install_plugin impeccable impeccable@impeccable impeccable pbakaus/impeccable local

if wanted graphify 1; then
  echo "== graphify (https://github.com/Graphify-Labs/graphify)"
  echo "  skill, hooks and CLAUDE.md notes go into this repo only; the 'graphify' CLI itself is machine-wide."
  echo "  every teammate needs the CLI too, because the committed hooks call it."
  if [ -f .claude/skills/graphify/SKILL.md ] && grep -q 'graphify hook-guard' .claude/settings.json 2>/dev/null; then
    echo "  already set up in this repo, skipping"
  elif ask "Set up graphify in this repo?"; then
    if ! command -v graphify >/dev/null 2>&1; then
      if command -v uv >/dev/null 2>&1; then run uv tool install graphifyy
      elif command -v pipx >/dev/null 2>&1; then run pipx install graphifyy
      else echo "  needs uv or pipx, skipping" >&2
      fi
    fi
    if command -v graphify >/dev/null 2>&1 || [ "$DRY" = 1 ]; then
      run graphify install --project
    else
      echo "  'graphify' not on PATH, not set up (try: uv tool update-shell, then rerun)" >&2
    fi
  fi
fi

if wanted rtk 1; then
  echo "== rtk (https://github.com/rtk-ai/rtk)"
  echo "  NOTE: rtk is a machine-wide CLI binary; it cannot be scoped to one repo."
  if command -v rtk >/dev/null 2>&1 && rtk gain >/dev/null 2>&1; then
    echo "  already installed (rtk gain works), skipping"
  else
    command -v rtk >/dev/null 2>&1 && echo "  WARNING: an 'rtk' is on PATH but 'rtk gain' fails: probably the unrelated crates.io package. Remove it first." >&2
    if ask "Install the rtk binary machine-wide?"; then
      if command -v brew >/dev/null 2>&1; then
        run brew install rtk
      else
        echo "+ curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh"
        [ "$DRY" = 1 ] || curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
      fi
      echo "  verify with: rtk gain   (must show the savings dashboard)"
    fi
  fi
fi

if wanted rtk-hook 1; then
  echo "== rtk-hook (rtk init -g)"
  echo "  WARNING: for Claude Code rtk only documents a GLOBAL hook: it edits ~/.claude/settings.json"
  echo "  and ~/.claude/CLAUDE.md, so it affects every repo. Without it, call 'rtk <cmd>' explicitly."
  if [ -f "$HOME/.claude/settings.json" ] && grep -q 'rtk' "$HOME/.claude/settings.json"; then
    echo "  rtk already referenced in ~/.claude/settings.json, skipping"
  elif ! command -v rtk >/dev/null 2>&1 && [ "$DRY" = 0 ]; then
    echo "  rtk not installed, skipping"
  elif ask "Run 'rtk init -g' (GLOBAL, all repos)?"; then
    run rtk init -g
  fi
fi

echo "Done. Restart Claude Code in $(pwd) to load the plugins."
