#!/usr/bin/env bash
# Shared helpers for hackathon-kit hooks. Source it; needs bash 3.2+ and jq.
# Hook input arrives as JSON on stdin (https://code.claude.com/docs/en/hooks).

HK_INPUT=""

# Read the hook JSON from stdin once.
hk_read_input() { HK_INPUT="$(cat)"; }

# hk_get '.tool_input.file_path' -> value or empty string.
hk_get() { printf '%s' "$HK_INPUT" | jq -r "($1) // empty" 2>/dev/null || true; }

# Project root: CLAUDE_PROJECT_DIR (set by Claude Code), else input cwd's git root, else pwd.
hk_root() {
  if [ -n "${CLAUDE_PROJECT_DIR:-}" ]; then printf '%s' "$CLAUDE_PROJECT_DIR"; return; fi
  local cwd; cwd="$(hk_get '.cwd')"
  git -C "${cwd:-.}" rev-parse --show-toplevel 2>/dev/null || pwd
}

# Repo-relative form of a path. Paths outside the repo come back unchanged (absolute).
hk_relpath() {
  local p="$1" root phys
  root="$(hk_root)"
  phys="$(cd "$root" 2>/dev/null && pwd -P || printf '%s' "$root")"
  case "$p" in
    "$root"/*) p="${p#"$root"/}" ;;
    "$phys"/*) p="${p#"$phys"/}" ;;
  esac
  while [ "${p#./}" != "$p" ]; do p="${p#./}"; done
  printf '%s' "$p"
}

# Repo-relative path of tool_input.file_path (empty if none).
hk_file_rel() {
  local f; f="$(hk_get '.tool_input.file_path')"
  [ -n "$f" ] && hk_relpath "$f"
  return 0
}

# Print a message to stderr (Claude sees it) and block with exit 2.
hk_block() { printf '%s\n' "$*" >&2; exit 2; }

# ISO-8601 datetime -> epoch seconds on GNU or BSD date. Empty output if unparseable.
# Accepts 2026-12-06T14:00, 2026-12-06T14:00:00, with Z / +05:00 / +0500 / no zone (local).
hk_epoch() {
  local t="$1" fmt
  [ -z "$t" ] && return 0
  if date -d "1970-01-01" +%s >/dev/null 2>&1; then
    date -d "$t" +%s 2>/dev/null || true
    return 0
  fi
  t="${t/ /T}"
  case "$t" in *Z) t="${t%Z}+0000" ;; esac
  # +05:00 -> +0500
  t="$(printf '%s' "$t" | sed -E 's/([+-][0-9]{2}):([0-9]{2})$/\1\2/')"
  # add seconds if missing: ...THH:MM(+zone)?
  t="$(printf '%s' "$t" | sed -E 's/(T[0-9]{2}:[0-9]{2})([+-][0-9]{4})?$/\1:00\2/')"
  case "$t" in
    *[+-][0-9][0-9][0-9][0-9]) fmt="%Y-%m-%dT%H:%M:%S%z" ;;
    *) fmt="%Y-%m-%dT%H:%M:%S" ;;
  esac
  date -j -f "$fmt" "$t" +%s 2>/dev/null || true
}
