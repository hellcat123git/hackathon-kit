#!/usr/bin/env bash
# Install the kit into an EXISTING hackathon repo (repo-scoped; nothing global).
# Usage: scripts/install-into.sh <target-repo> [--role frontend|backend] [--owner 0|1]
#          [--third-party yes|no|ask] [--with graphify] [--force] [--commit|--no-commit] [--dry-run]
#
# 1. copies kit files that don't exist in the target yet (--force overwrites)
# 2. appends missing kit .gitignore lines to the target's .gitignore
# 3. runs the target's scripts/setup.sh (personal settings, hook tests)
# 4. runs scripts/install-third-party.sh --target <target> (project/local scope plugins)
# 5. commits the kit files as: chore: import hackathon-kit tooling (pre-event, generic, public)
set -euo pipefail

KIT="$(cd "$(dirname "$0")/.." && pwd)"
MSG="chore: import hackathon-kit tooling (pre-event, generic, public)"
PATHS=(.claude CLAUDE.md Makefile .mcp.json .worktreeinclude contract status docs templates scripts tests)
# Kit-build spec and raw research notes are not needed at the event.
EXCLUDE='^(docs/SYSTEM_PLAN\.md|docs/research/notes/)'

TARGET="" ROLE="" OWNER="" THIRD=ask FORCE=0 COMMIT="" DRY=0 WITH=""
while [ $# -gt 0 ]; do
  case "$1" in
    --role) ROLE="${2:?}"; shift ;;
    --owner) OWNER="${2:?}"; shift ;;
    --third-party) THIRD="${2:?}"; shift ;;
    --with) WITH="${2:?}"; shift ;;
    --force) FORCE=1 ;;
    --commit) COMMIT=1 ;;
    --no-commit) COMMIT=0 ;;
    --dry-run) DRY=1 ;;
    -h|--help) sed -n '2,11p' "$0"; exit 0 ;;
    -*) echo "unknown flag: $1" >&2; exit 1 ;;
    *) TARGET="$1" ;;
  esac
  shift
done
[ -n "$TARGET" ] || { echo "usage: $0 <target-repo> [flags]" >&2; exit 1; }
TARGET="$(cd "$TARGET" 2>/dev/null && pwd)" || { echo "target does not exist" >&2; exit 1; }
git -C "$TARGET" rev-parse --git-dir >/dev/null 2>&1 || { echo "$TARGET is not a git repo (git init it first)" >&2; exit 1; }
[ "$TARGET" != "$KIT" ] || { echo "target is the kit itself" >&2; exit 1; }

# Tracked + untracked-but-not-ignored kit files under PATHS (never .env*, settings.local.json, worktrees).
FILES=()
while IFS= read -r f; do FILES+=("$f"); done < <(
  git -C "$KIT" ls-files --cached --others --exclude-standard -- "${PATHS[@]}" | grep -Ev "$EXCLUDE" | sort -u)
[ "${#FILES[@]}" -gt 0 ] || { echo "no kit files found in $KIT" >&2; exit 1; }

COPY=() SKIPPED=()
for f in "${FILES[@]}"; do
  if [ -e "$TARGET/$f" ] && [ "$FORCE" = 0 ]; then SKIPPED+=("$f"); else COPY+=("$f"); fi
done
GI_ADD="$(grep -vxF -f <(cat "$TARGET/.gitignore" 2>/dev/null || true) "$KIT/.gitignore" | grep -v '^#' | grep -v '^$' || true)"

echo "Kit    : $KIT"
echo "Target : $TARGET"
echo "Copy   : ${#COPY[@]} files; skip (exists, use --force): ${#SKIPPED[@]}"
for f in ${SKIPPED[@]+"${SKIPPED[@]}"}; do echo "  skip  $f"; done
[ -z "$GI_ADD" ] || printf '%s\n' "$GI_ADD" | sed 's/^/.gitignore += /'

if [ "$DRY" = 1 ]; then
  echo "DRY RUN plan:"
  echo "  + copy ${#COPY[@]} files into $TARGET"
  echo "  + bash scripts/setup.sh ${ROLE:+--role $ROLE} ${OWNER:+--owner $OWNER} --third-party no   (in target)"
  echo "  + install-third-party (third-party: $THIRD):"
  bash "$KIT/scripts/install-third-party.sh" --target "$TARGET" --dry-run ${WITH:+--with "$WITH"} $([ "$ROLE" = backend ] && echo "--skip impeccable") | sed 's/^/      /'
  echo "  + git add <kit files> .gitignore .claude/settings.json && git commit -m \"$MSG\""
  exit 0
fi

for f in ${COPY[@]+"${COPY[@]}"}; do
  mkdir -p "$TARGET/$(dirname "$f")"
  cp -p "$KIT/$f" "$TARGET/$f"
done
[ -z "$GI_ADD" ] || printf '%s\n' "$GI_ADD" >>"$TARGET/.gitignore"
echo "copied ${#COPY[@]} files"

cd "$TARGET"
SETUP_ARGS=(--third-party no)
[ -z "$ROLE" ] || SETUP_ARGS+=(--role "$ROLE")
[ -z "$OWNER" ] || SETUP_ARGS+=(--owner "$OWNER")
bash scripts/setup.sh "${SETUP_ARGS[@]}"

TP_ARGS=(--target "$TARGET")
[ "$ROLE" = backend ] && TP_ARGS+=(--skip impeccable)
[ -z "$WITH" ] || TP_ARGS+=(--with "$WITH")
case "$THIRD" in
  yes) bash scripts/install-third-party.sh "${TP_ARGS[@]}" --yes ;;
  ask) bash scripts/install-third-party.sh "${TP_ARGS[@]}" ;;
  *) echo "third-party install skipped (later: make install-third-party)" ;;
esac

if [ -z "$COMMIT" ]; then
  COMMIT=1
  if [ -t 0 ]; then read -r -p "Commit the kit import now? [Y/n] " a; [[ "$a" =~ ^[Nn] ]] && COMMIT=0; fi
fi
if [ "$COMMIT" = 1 ]; then
  ADD=(.gitignore ${COPY[@]+"${COPY[@]}"})
  [ -f .claude/settings.json ] && ADD+=(.claude/settings.json)
  if [[ ",$WITH," == *,graphify,* ]] && [ -f .claude/skills/graphify/SKILL.md ]; then
    for f in CLAUDE.md .claude/CLAUDE.md .claude/skills/graphify; do [ -e "$f" ] && ADD+=("$f"); done
  fi
  git add -- "${ADD[@]}"
  git commit -q -m "$MSG" && echo "committed: $MSG"
fi
echo "Done. Restart Claude Code in $TARGET so project plugins, hooks and MCP servers load."
