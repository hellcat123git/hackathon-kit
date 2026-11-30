#!/usr/bin/env bash
# PreToolUse (Bash): block commands that lose work or touch the human-only `demo` branch.
# Blocks (per subcommand, split on && || ; | and newlines):
#   - any force push: --force, -f (also inside -fu etc.), --force-with-lease, --force-if-includes, +refspec.
#     Decision: --force-with-lease is blocked too; a human can run it after looking.
#   - any git push whose refspec targets demo (demo, :demo, HEAD:demo, refs/heads/demo, --all, --mirror).
#     Branch names that merely contain "demo" (fe/demo-page, demo-fix) are allowed.
#   - git reset --hard (suggests git stash)
#   - rm with a recursive flag on / , /* , ~ , ~/ , $HOME , ${HOME} (quoted or not)
#   - git checkout/switch demo combined with git merge in the same command
# Best effort: it does not look inside `bash -c '...'` strings or eval; permissions.deny is the second layer.
set -euo pipefail
set -f # never glob-expand tokens
. "$(dirname "$0")/lib.sh"
hk_read_input

cmd="$(hk_get '.tool_input.command')"
[ -z "$cmd" ] && exit 0

touches_demo=0
merges=0

check_git() { # args: git argv without the leading "git"
  # skip git global options
  while [ $# -gt 0 ]; do
    case "$1" in
      -C | -c | --git-dir | --work-tree | --namespace) shift 2 || return 0 ;;
      -*) shift ;;
      *) break ;;
    esac
  done
  [ $# -eq 0 ] && return 0
  local sub="$1"; shift
  local a
  case "$sub" in
    push)
      for a in "$@"; do
        case "$a" in
          --force | --force-with-lease* | --force-if-includes | +*)
            hk_block "Blocked: force push ('$a'). Never rewrite shared history; pull --rebase and push normally, or ask a human." ;;
          --*) ;;
          -*f*) hk_block "Blocked: force push ('$a'). Never rewrite shared history; pull --rebase and push normally, or ask a human." ;;
        esac
        case "$a" in
          demo | :demo | *:demo | refs/heads/demo | *:refs/heads/demo | --all | --mirror)
            hk_block "Blocked: pushing to the demo branch ('$a'). demo is human-only; open a PR or ask your teammate to promote it." ;;
        esac
      done
      ;;
    reset)
      for a in "$@"; do
        [ "$a" = "--hard" ] && hk_block "Blocked: git reset --hard throws away work. Use 'git stash' (or 'git stash -u') instead, then reset softly if needed."
      done
      ;;
    checkout | switch)
      for a in "$@"; do [ "$a" = "demo" ] && touches_demo=1; done
      ;;
    merge) merges=1 ;;
  esac
  return 0
}

check_rm() { # args: rm argv without the leading "rm"
  local a recursive=0
  for a in "$@"; do
    case "$a" in
      --recursive) recursive=1 ;;
      --*) ;;
      -*[rR]*) recursive=1 ;;
    esac
  done
  [ "$recursive" = 1 ] || return 0
  for a in "$@"; do
    case "$a" in
      / | /\* | '~' | '~/' | '~/*' | '$HOME' | '$HOME/' | '$HOME/*' | '${HOME}' | '${HOME}/' | '${HOME}/*' | "$HOME" | "$HOME/" | "$HOME/*")
        hk_block "Blocked: rm -r on '$a' would wipe the filesystem or home directory." ;;
    esac
  done
  return 0
}

segments="$(printf '%s\n' "$cmd" | sed -E 's/(\&\&|\|\||;|\||&)/\
/g')"

while IFS= read -r seg; do
  seg="$(printf '%s' "$seg" | tr -d "\"'")"
  # shellcheck disable=SC2206
  words=($seg)
  i=0
  # skip env assignments and wrappers
  while [ $i -lt ${#words[@]} ]; do
    case "${words[$i]}" in
      *=* | sudo | command | builtin | env | nohup | time | nice | exec | \( | \{ | then | do | else) i=$((i + 1)) ;;
      *) break ;;
    esac
  done
  [ $i -ge ${#words[@]} ] && continue
  prog="${words[$i]##*/}"
  case "$prog" in
    git) check_git "${words[@]:$((i + 1))}" ;;
    rm) check_rm "${words[@]:$((i + 1))}" ;;
  esac
done <<EOF
$segments
EOF

if [ "$touches_demo" = 1 ] && [ "$merges" = 1 ]; then
  hk_block "Blocked: checking out demo and merging is human-only. Ask your teammate, or open a PR into demo."
fi
exit 0
