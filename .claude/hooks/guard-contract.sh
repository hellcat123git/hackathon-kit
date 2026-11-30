#!/usr/bin/env bash
# PreToolUse (Edit|Write|MultiEdit): only the contract owner (HK_CONTRACT_OWNER=1) may edit contract/openapi.yaml.
set -euo pipefail
. "$(dirname "$0")/lib.sh"
hk_read_input

[ "$(hk_file_rel)" = "contract/openapi.yaml" ] || exit 0
[ "${HK_CONTRACT_OWNER:-0}" = "1" ] && exit 0
hk_block "Blocked: contract/openapi.yaml is owned by the contract owner (HK_CONTRACT_OWNER=1). Use /contract."
