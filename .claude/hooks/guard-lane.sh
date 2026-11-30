#!/usr/bin/env bash
# PreToolUse (Edit|Write|MultiEdit): keep each person in their lane.
# HK_ROLE=frontend blocks writes under backend/ and to status/backend.md (and vice versa).
# HK_ROLE unset (or any other value) = solo mode: allow everything.
set -euo pipefail
. "$(dirname "$0")/lib.sh"
hk_read_input

role="${HK_ROLE:-}"
case "$role" in
  frontend) other=backend ;;
  backend) other=frontend ;;
  *) exit 0 ;;
esac

rel="$(hk_file_rel)"
[ -z "$rel" ] && exit 0

case "$rel" in
  "$other"/* | "status/$other.md")
    hk_block "Blocked: $rel belongs to the $other lane. You're in the $role lane. Write the request in status/$role.md -> 'Requests to other lane' or open an issue: gh issue create -l $other."
    ;;
esac
exit 0
