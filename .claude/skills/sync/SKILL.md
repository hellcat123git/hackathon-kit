---
name: sync
description: Sync with the other lane - pull, read their status and new contract CHANGELOG entries, list my lane's open issues, update my status file. Use at session start and after every merge.
---
Sync this lane with the team. My role is the HK_ROLE env var (frontend uses label `fe`, backend uses `be`); the other lane is the opposite.

1. `git fetch && git pull --rebase`. If it fails (conflicts, dirty tree), stop and report; do not stash or reset.
2. Read the other lane's status file (status/frontend.md or status/backend.md): Now, Blocked on, Requests to other lane, Contract needs.
3. Read contract/CHANGELOG.md entries newer than the "updated" time in my status file. If the contract changed, say "run `make types`".
4. `gh issue list -l <my label> --state open` (skip with a note if gh is not logged in).
5. Update status/<HK_ROLE>.md: refresh the "updated" time and "Now"; copy requests addressed to me into my plan; add anything I need from them under "Requests to other lane". Edit only my own status file.

Output (≤10 lines, no preamble): behind/ahead, contract changes, requests for me, my open issues, my next action.
