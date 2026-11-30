#!/usr/bin/env bash
# Create (or update) the kit's GitHub issue labels in the current repo.
# Usage: scripts/gh-labels.sh [--dry-run] [--repo owner/name]
set -euo pipefail

DRY=0 REPO=()
while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY=1 ;;
    --repo) REPO=(--repo "${2:?--repo needs owner/name}"); shift ;;
    *) echo "unknown flag: $1" >&2; exit 1 ;;
  esac
  shift
done

# name|color|description
LABELS=(
  "fe|1d76db|Frontend lane"
  "be|0e8a16|Backend lane"
  "contract|5319e7|Change to contract/openapi.yaml (use /contract)"
  "blocked|b60205|Waiting on the other lane or an external dependency"
  "demo|fbca04|On the demo path (DEMO.md)"
  "cut|cccccc|Cut from scope"
  "doing|0052cc|Someone is working on it now"
)

for l in "${LABELS[@]}"; do
  IFS='|' read -r name color desc <<<"$l"
  cmd=(gh label create "$name" --color "$color" --description "$desc" --force ${REPO[@]+"${REPO[@]}"})
  printf '+'; printf ' %q' "${cmd[@]}"; echo
  [ "$DRY" = 1 ] || "${cmd[@]}"
done
