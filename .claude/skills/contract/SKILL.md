---
name: contract
description: The only way to change contract/openapi.yaml - architect edit, lint, regenerate types, CHANGELOG entry, status note, commit. Contract owner only.
disable-model-invocation: true
argument-hint: "<change description>"
---
Change the API contract: $ARGUMENTS

0. Check `HK_CONTRACT_OWNER` is `1` (`printenv HK_CONTRACT_OWNER`). If not, stop: tell the user to add the request under "Contract needs" in their status file or `gh issue create -l contract`.
1. Delegate to the `architect` subagent with the requested change. It edits contract/openapi.yaml and returns decisions plus breaking changes.
2. `make contract-lint`. On failure, send the first 20 error lines back to architect (max 2 rounds), then stop and report.
3. `make types`.
4. Append to contract/CHANGELOG.md: `## <ISO time> - <owner role>` then one line per change, marking `BREAKING` where it applies.
5. In status/<HK_ROLE>.md under "Requests to other lane", add: `Contract changed: <summary> (see contract/CHANGELOG.md)`. For breaking changes add "needs ack before merge" and open `gh issue create -l contract` for the other lane.
6. Commit only the contract, generated types, CHANGELOG and status file: `git commit -m "contract: <change>"`. Do not push.

Output (≤6 lines): change summary, breaking yes/no, lint and types result, commit hash.
