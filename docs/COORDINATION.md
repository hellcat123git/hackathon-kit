# Coordination protocol

Two people, two Claude Code accounts, one product. The cross-person bus is **git + contract + status files + GitHub Issues**. Claude Code's native cross-session messaging only reaches sessions of the same account, so it can't reach your teammate.

## 1. Topology
- **Default:** each person has **their own clone** on their own machine, synced through GitHub. No shared `.git`, so no cross-user permission problems.
- **Optional:** a cloud VM with two Linux users and `tmux`, if venue Wi-Fi blocks peer connections. Each user still has their own clone on the VM (Appendix A).
- **Within one person:** extra parallel sessions via `claude -w <name>` worktrees. Max 3–5 sessions per person (2–4 is realistic for 24–48 h). Worktrees isolate files, **not** ports, databases, browser profiles or processes, so:
  - worktree *n* uses frontend port `3000+n` and backend port `8000+n`; the Prism mock stays on `4010`;
  - each lane uses its own DB schema;
  - never kill processes by name pattern; use exact PIDs.
  - A fresh worktree has no installed dependencies; run `make setup` in it. `.worktreeinclude` copies `.env` files in.

## 2. Roles and env
| Var | Values | Set in |
|---|---|---|
| `HK_ROLE` | `frontend` \| `backend` | `.claude/settings.local.json` `env` |
| `HK_CONTRACT_OWNER` | `1` for the owner, else `0` | same |
| `HK_FREEZE_AT` | ISO time of feature freeze | `.claude/settings.json` `env`, set by `/kickoff` |

Default contract owner: the backend person. Hooks enforce lanes: `frontend/` vs `backend/`, each lane writes only its own `status/<lane>.md`, and only the owner writes `contract/openapi.yaml`.

## 3. Branches
- `main`: kit plus releases.
- `dev`: integration. Merges need `make check` to pass, and the `reviewer` subagent runs first.
- `demo`: **human-only**. A human moves it after an off-script rehearsal. Agents never push to it (hook-enforced).
- Lane branches: `fe/<task>`, `be/<task>`. Small PRs into `dev`. Push WIP to your lane branch at least hourly.

## 4. Channels
| Channel | Use |
|---|---|
| `contract/openapi.yaml` + `contract/CHANGELOG.md` | Single source of truth for the interface. Frontend builds against `make mock` (Prism, port 4010) and `make types` (→ `frontend/src/api/types.ts`) until the backend is live |
| `status/<lane>.md` | Live context. Each lane writes **only its own file**. Read the other lane's file before each task (`/sync`, session-start hook) |
| GitHub Issues (`gh`) | Tasks, claims, handoffs, bugs. Labels: `fe`, `be`, `contract`, `blocked`, `demo`, `cut`, `doing` |
| Human chat | Decisions that need a human: scope cuts, idea lock, the pitch |

Claim an issue: `gh issue edit <n> --add-assignee @me --add-label doing`. Ask the other lane: `gh issue create -l <fe|be> -t "<request>"`, or write under "Requests to other lane" in your status file.

## 5. Status file format
Copy `status/TEMPLATE.md`. Update after each task and before stopping (the stop hook checks).
```
# <lane> status — updated <ISO time>
## Now
## Done (last 3)
## Blocked on
## Requests to other lane
## Contract needs
## Demo-path status (which DEMO.md steps work)
```
One line per item. Replace, don't append history: git keeps history.

## 6. Contract change protocol
1. Only the contract owner edits `contract/openapi.yaml`, and only through `/contract`.
2. The other lane asks under "Contract needs" or with a `contract`-labeled issue.
3. `/contract` runs: `architect` → `make contract-lint` → `make types` → appends to `contract/CHANGELOG.md` → notes it in the owner's status file → commits `contract: <change>`.
4. **Breaking changes** (removed/renamed field or endpoint, changed type) are announced in the status file and need an ack from the other lane (in their status file or on the issue) before merging to `dev`.
5. The other lane pulls `dev` and runs `make types`.

## 7. Session rhythm
- Session start: `/sync` (also after every merge).
- Before merging to `dev`: `reviewer` subagent, `make check`.
- At checkpoints: `/checkpoint`.
- Agents prepare irreversible actions; **a human** submits, moves `demo`, and posts publicly.

## 8. Superpowers by phase
Superpowers (`obra/superpowers`) is for the **plan phase only** (first 2–3 h): brainstorming → writing-plans. Its README describes two execution modes: a fresh subagent per task with a review after each ("most thorough"), or every task inline in the current session with one review of the whole branch at the end ("cheapest").

During build, ponytail governs. The Superpowers README (checked 2026-11-30) documents **no config switch** to turn off its TDD or per-task review loops, so do it by instruction and, if needed, by disabling the plugin:
- When executing a plan, tell Claude: "Execute inline (executing-plans), not subagent-driven-development. Skip test-driven-development; ponytail governs this phase. One review at the end via the `reviewer` subagent."
- If its skills keep triggering, disable the plugin for the build phase with `/plugin` (verify at event: the exact disable command in your Claude Code version) and re-enable it only for planning.
- Never use subagent-driven execution in the last 6 hours.

---

## Appendix A: Optional shared VM (outline)
Use only if peer connections or laptops are unreliable. Outline, not a tested script:
1. Provision a small Linux VM in a region near the venue. SSH key auth only.
2. Create two users (`fe`, `be`). Install `git`, `gh`, `jq`, `tmux`, Node + pnpm and/or `uv`, and Claude Code for each user.
3. Each user runs `gh auth login` and `claude` login with **their own** accounts, then clones the repo into their own home directory. Never share one clone or one `.git`.
4. Each user runs `make setup`, then works in their own `tmux` session. Ports per §1 (frontend 3000+n, backend 8000+n). Separate DB schema per lane.
5. Coordination is unchanged: GitHub, `contract/`, `status/`, Issues.
6. Both laptops must still be able to run the app locally in case the VM dies.

## Appendix B: Optional MCP Agent Mail (experimental, off by default)
`Dicklesworthstone/mcp_agent_mail_rust` is an HTTP MCP server with agent identities, inboxes, threads, acknowledgements and advisory file leases. Use it **only with the shared VM**. Nobody has documented it working end to end across two Claude accounts. Dry-run it before the event and drop it if setup takes more than ~30 min; Issues + status files remain the protocol either way. The Python `mcp_agent_mail` is deprecated in favor of the Rust version.

Facts from the Rust README (checked 2026-11-30; **verify at event**, it changes often and calls itself a release candidate in places):
- Install: one-line `install.sh` from the repo's README (review the script before piping it to bash), or the Docker image `ghcr.io/dicklesworthstone/mcp_agent_mail_rust:latest`, or build from source.
- Serve: `am serve-http` (default `127.0.0.1:8765`, path `/mcp/`). `--host 0.0.0.0` binds all interfaces; `--port` changes the port. Never use `--no-auth` on a reachable host.
- Auth: bearer token via `HTTP_BEARER_TOKEN` (or `HTTP_BEARER_TOKEN_FILE`), e.g. `HTTP_BEARER_TOKEN="$(openssl rand -hex 32)"`.
- The older Python installer also installed Beads and edited shell rc files; check what the Rust installer does before running it.

Setup outline:
1. On the VM: start `am serve-http` behind the bearer token. Prefer binding to localhost and reaching it via SSH tunnel or Tailscale over exposing `0.0.0.0` publicly.
2. Each person registers it in Claude Code as an HTTP MCP server with an `Authorization: Bearer <token>` header (verify at event: the README shows a `.mcp.json` snippet without a header; for Claude Code use `claude mcp add --transport http ... --header ...` per the current Claude Code MCP docs). Add it to `settings.local.json`/user scope, **not** the committed `.mcp.json`, and keep the token out of git.
3. Use it only for "contract changed" and "endpoint ready" messages with acknowledgement, plus leases on `frontend/**` and `backend/**`.
4. Never leave agents messaging each other unattended.
