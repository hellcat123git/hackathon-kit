#!/usr/bin/env bash
# Kickoff: create a fresh GitHub repo and import the kit as ONE labeled first commit (SYSTEM_PLAN §1.3, §16).
# Usage: scripts/new-project.sh <name> [--public|--private] [--dir PATH] [--role X --owner N] [--dry-run]
# The kit files are installed by scripts/install-into.sh (repo-scoped, nothing global).
set -euo pipefail

KIT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="" VIS="" DRY=0 DIR="" PASS=()
while [ $# -gt 0 ]; do
  case "$1" in
    --public) VIS=public ;;
    --private) VIS=private ;;
    --dry-run) DRY=1 ;;
    --dir) DIR="${2:?}"; shift ;;
    --role|--owner|--third-party|--with) PASS+=("$1" "${2:?}"); shift ;;
    -h|--help) sed -n '2,4p' "$0"; exit 0 ;;
    -*) echo "unknown flag: $1" >&2; exit 1 ;;
    *) NAME="$1" ;;
  esac
  shift
done
[ -n "$NAME" ] || { echo "usage: $0 <name> [--public|--private] [--dry-run]" >&2; exit 1; }
[[ "$NAME" =~ ^[A-Za-z0-9._-]+$ ]] || { echo "invalid repo name: $NAME" >&2; exit 1; }
DIR="${DIR:-$PWD/$NAME}"

if [ -z "$VIS" ]; then
  if [ -t 0 ] && [ "$DRY" = 0 ]; then read -r -p "Repo visibility (public/private) [private]: " VIS; fi
  [[ "$VIS" == public ]] || VIS=private
fi

if [ "$DRY" = 1 ]; then
  cat <<EOF
DRY RUN: nothing will be created.
  target dir  : $DIR
  github repo : $NAME ($VIS)
Plan:
  + mkdir $DIR && git init -b main
  + bash scripts/install-into.sh $DIR --commit ${PASS[*]:-}
      (copies kit files, setup, repo-scoped plugins, single commit:
       "chore: import hackathon-kit tooling (pre-event, generic, public)")
  + gh repo create $NAME --$VIS --source=. --remote=origin --push
  + git branch dev && git branch demo && git push -u origin dev demo
  + bash scripts/gh-labels.sh
EOF
  exit 0
fi

[ ! -e "$DIR" ] || { echo "$DIR already exists" >&2; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "gh is not logged in: run 'gh auth login'" >&2; exit 1; }

run() { echo "+ $*"; "$@"; }
run mkdir -p "$DIR"
run git -C "$DIR" init -q -b main
run bash "$KIT/scripts/install-into.sh" "$DIR" --commit ${PASS[@]+"${PASS[@]}"}
cd "$DIR"
[ "$(git rev-list --count HEAD)" = 1 ] || { echo "expected exactly one commit" >&2; exit 1; }
run gh repo create "$NAME" "--$VIS" --source=. --remote=origin --push
run git branch dev
run git branch demo
run git push -u origin dev demo
run bash scripts/gh-labels.sh
echo "Done: $DIR"
