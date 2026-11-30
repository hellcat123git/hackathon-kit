#!/usr/bin/env bash
# PostToolUse (Edit|Write|MultiEdit): format + fast check on the edited file only.
# Stack-agnostic: every command comes from an env var (set it in .claude/settings.local.json "env"
# or your shell). The file path is appended as the last argument. Set a var to "" to skip that step.
#
#   HK_FMT_TS        default: prettier --write        (.ts .tsx .js .jsx .mjs .cjs .css .json)
#   HK_CHECK_TS      default: eslint                  (.ts .tsx .js .jsx .mjs .cjs only)
#   HK_FMT_PY        default: ruff format
#   HK_CHECK_PY      default: ruff check
#   HK_LINT_CONTRACT default: redocly lint            (contract/*.yaml|yml only)
#
# Commands run from the nearest ancestor dir with package.json (TS) / pyproject.toml (Python),
# else the repo root. <root>/{,frontend/,backend/}node_modules/.bin and .venv/bin are put on PATH.
# Tool not installed -> warning on stderr, exit 0 (never block on a missing tool).
# Tool fails -> exit 2 with the first 20 lines of its output (Claude sees it and fixes the file).
set -euo pipefail
set -f
. "$(dirname "$0")/lib.sh"
hk_read_input

file="$(hk_get '.tool_input.file_path')"
[ -z "$file" ] && exit 0
root="$(hk_root)"
case "$file" in /*) ;; *) file="$root/$file" ;; esac
[ -f "$file" ] || exit 0
rel="$(hk_relpath "$file")"
case "$rel" in */node_modules/* | node_modules/* | */.venv/* | .venv/*) exit 0 ;; esac

for d in "$root/.venv/bin" "$root/backend/.venv/bin" "$root/node_modules/.bin" "$root/backend/node_modules/.bin" "$root/frontend/node_modules/.bin"; do
  [ -d "$d" ] && PATH="$d:$PATH"
done
export PATH

# nearest ancestor of the file containing $1, else root
workdir() {
  local d; d="$(dirname "$file")"
  while [ "${#d}" -ge "${#root}" ] && [ "$d" != "/" ]; do
    [ -e "$d/$1" ] && { printf '%s' "$d"; return; }
    d="$(dirname "$d")"
  done
  printf '%s' "$root"
}

# run "<cmd>" <dir>
run() {
  local cmd="$1" dir="$2" out
  [ -z "$cmd" ] && return 0
  # shellcheck disable=SC2086
  set -- $cmd
  if ! command -v "$1" >/dev/null 2>&1; then
    printf 'post-edit-check: %s not installed, skipped "%s" on %s\n' "$1" "$cmd" "$rel" >&2
    return 0
  fi
  if ! out="$(cd "$dir" && "$@" "$file" 2>&1)"; then
    printf 'post-edit-check: "%s" failed on %s (first 20 lines):\n' "$cmd" "$rel" >&2
    printf '%s\n' "$out" | head -n 20 >&2
    exit 2
  fi
}

case "$rel" in
  contract/*.yaml | contract/*.yml)
    run "${HK_LINT_CONTRACT-redocly lint}" "$root"
    ;;
  *.ts | *.tsx | *.js | *.jsx | *.mjs | *.cjs)
    dir="$(workdir package.json)"
    run "${HK_FMT_TS-prettier --write}" "$dir"
    run "${HK_CHECK_TS-eslint}" "$dir"
    ;;
  *.css | *.json)
    run "${HK_FMT_TS-prettier --write}" "$(workdir package.json)"
    ;;
  *.py)
    dir="$(workdir pyproject.toml)"
    run "${HK_FMT_PY-ruff format}" "$dir"
    run "${HK_CHECK_PY-ruff check}" "$dir"
    ;;
esac
exit 0
