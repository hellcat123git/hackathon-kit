# Orchestration and Messaging Tools for Parallel Coding Agents (2025-2026)

Research date: 2026-11-30. Star counts and status come from the repo pages at fetch time. Everything not marked "inference" is cited. Context throughout: a 2-person hackathon team, each person with their own Claude Code account and machine, one on frontend and one on backend, currently coordinating through a shared notes folder with one status file per side.

## Parallel session managers: what they are and how they isolate work

### Takeaway
Every parallel session manager isolates work the same way: one git worktree (its own branch and checkout) per session, plus a terminal multiplexer or a GUI around it. None of them connects two different people or accounts. They are single-user, single-machine tools, so on a 2-person team each person would run one locally if they want several sessions of their own. Claude Code now does most of this natively with `claude -w`, subagent `isolation: worktree`, agent view, and agent teams. Two notable third-party tools are being wound down: Vibe Kanban is sunsetting, and Crystal was deprecated in Feb 2026 and replaced by Nimbalyst.

### Cited Findings

**Claude Code native: `claude --worktree` / `-w`**
- `claude --worktree feature-auth` creates `.claude/worktrees/<name>/` on a new branch `worktree-<name>`. Leave out the name and one is generated (e.g. `bright-running-fox`). Running it in a second terminal gives a second isolated session. — [Claude Code docs: worktrees](https://code.claude.com/docs/en/worktrees.md)
- By default worktrees branch from the remote default branch. `worktree.baseRef: "head"` branches from local HEAD instead. `claude --worktree "#1234"` branches from a PR. — [worktrees doc](https://code.claude.com/docs/en/worktrees.md)
- `.worktreeinclude` (gitignore syntax) copies gitignored files such as `.env` into new worktrees. — [worktrees doc](https://code.claude.com/docs/en/worktrees.md)
- Isolation is enforced. While a session is isolated, Claude Code blocks Edit/Write to the main checkout, Bash commands whose working directory is the main checkout, and git redirects (`git -C`, `GIT_DIR`). It does not track shell commands like `cp` or redirects that write into the main checkout. — [worktrees doc](https://code.claude.com/docs/en/worktrees.md)
- On exit: a clean unnamed worktree is auto-removed, and one with changes prompts keep or remove. Gitignored files don't count as "work", so they can be lost. — [worktrees doc](https://code.claude.com/docs/en/worktrees.md)
- Worktrees share the `.git` dir, project-scope plugins, and "don't ask again" permission approvals with the main checkout. — [worktrees doc](https://code.claude.com/docs/en/worktrees.md)

**Claude Code native: subagents, agent view, `/batch`, dynamic workflows, projects**
- Claude Code lists five ways to run work in parallel: subagents (in-session workers that return a summary), agent view (`claude agents`, research preview, dispatch and monitor background sessions), agent teams (experimental), dynamic workflows (a script that runs many subagents), and projects (cloud threads at claude.ai/code, public beta on Pro/Max/Ultra). — [Claude Code docs: Run agents in parallel](https://code.claude.com/docs/en/agents.md)
- A subagent can get its own worktree with `isolation: worktree` in its frontmatter. Agent view sessions move into a worktree before editing. `/batch` splits one large change into 5–30 subagents, each isolated in its own worktree. — [agents doc](https://code.claude.com/docs/en/agents.md); [worktrees doc](https://code.claude.com/docs/en/worktrees.md)
- "Agent teams don't isolate teammates in worktrees, so partition the work so each teammate owns a different set of files." — [agents doc](https://code.claude.com/docs/en/agents.md)

**Claude Code native: agent teams (experimental)**
- Enabled with `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`. A lead session spawns teammates. Each teammate is a full Claude Code instance with its own context. — [Claude Code docs: agent teams](https://code.claude.com/docs/en/agent-teams.md)
- How it works: each agent's mailbox is a JSON file at `~/.claude/teams/{team}/inboxes/{agent}.json`. The task list lives in `~/.claude/tasks/{team}/`. Tasks are pending, in progress, or completed, and can depend on each other. "Task claiming uses file locking to prevent race conditions." Hooks: `TeammateIdle`, `TaskCreated`, `TaskCompleted`. — [agent teams doc](https://code.claude.com/docs/en/agent-teams.md)
- Limitations: one team per session, no nested teams, the lead is fixed, `/resume` doesn't restore in-process teammates, task status can lag, and everything is stored locally under `~/.claude`. Teams therefore live on one machine under one user, inside one lead session. — [agent teams doc](https://code.claude.com/docs/en/agent-teams.md)
- Recommended size is 3–5 teammates and 5–6 tasks per teammate. "Two teammates editing the same file leads to overwrites." Token costs scale linearly. — [agent teams doc](https://code.claude.com/docs/en/agent-teams.md)

**claude-squad (smtg-ai/claude-squad)**
- A TUI (`cs`) that runs each agent in its own tmux session with its own git worktree and branch. Supports Claude Code (default), Codex, Gemini, Aider, and others via `-p` or profiles. Requires tmux and gh. Experimental `-y/--autoyes`. Keys: `s` commits and pushes, `c` checks out. — [GitHub smtg-ai/claude-squad](https://github.com/smtg-ai/claude-squad)
- About 8.9k stars, AGPL-3.0, 223 commits. The README says nothing about multi-machine use. — [repo](https://github.com/smtg-ai/claude-squad)

**CCManager (kbwo/ccmanager)**
- CLI with its own PTY handling (no tmux). One session per git worktree. Can create, merge, and delete worktrees, supports `.worktreeinclude`, and can optionally copy Claude session data into new worktrees. Can run sessions inside devcontainers. Has a `--multi-project` mode. Detects per-agent status (Idle/Busy/Waiting) and has status hooks. Experimental auto-approval uses Haiku. — [GitHub kbwo/ccmanager](https://github.com/kbwo/ccmanager)
- Supports Claude Code, Gemini CLI, Codex, Cursor Agent, Copilot CLI, Cline, OpenCode, Kimi, and others. Install with `npx ccmanager`. MIT license, about 1.3k stars, 788 commits. — [repo](https://github.com/kbwo/ccmanager)

**Vibe Kanban (BloopAI/vibe-kanban)**
- A kanban board. Each issue runs in a workspace with its own branch, terminal, and dev server, and worktree cleanup is implied. The UI has diff review with inline comments, a built-in browser preview, and AI-written PR descriptions. Runs many agents (Claude Code, Codex, Gemini, Copilot, Amp, Cursor, OpenCode, Droid, Qwen). Install with `npx vibe-kanban`. — [GitHub BloopAI/vibe-kanban](https://github.com/BloopAI/vibe-kanban)
- Can be self-hosted with Docker and reached on a remote server through tunnels (`VK_TUNNEL`, `VK_SHARED_API_BASE`). The README mentions team use but describes no multi-user access controls. — [repo](https://github.com/BloopAI/vibe-kanban)
- About 28.9k stars, Apache-2.0. **The README banner says "Vibe Kanban is sunsetting."** No date was visible. — [repo](https://github.com/BloopAI/vibe-kanban)

**Crystal (stravu/crystal)**
- A desktop app for parallel Codex and Claude Code sessions in git worktrees, with comparison of approaches. **Deprecated as of Feb 2026 and replaced by Nimbalyst.** About 3.1k stars, MIT. — [GitHub stravu/crystal](https://github.com/stravu/crystal)

**Conductor (conductor.build)**
- Runs Claude Code, Codex, Cursor, and OpenCode in parallel, one isolated workspace per task (branch, files, terminal, diff). The flow is review, then PR, then merge, then archive. The docs describe setup "on your Mac". — [Conductor docs](https://www.conductor.build/docs/)
- Unverified: the fetched docs page did not name the maker, pricing, auth model, or any team features, and did not say "worktrees". Commonly cited third-party claims (Mac-only, built by Melty Labs, git-worktree based) were not confirmed from primary sources here.

**Claude Code cloud sessions / projects**
- Cloud sessions at claude.ai/code. "Projects" start parallel threads in the cloud, or on your computer via Remote Control, and keep running when your machine is off. — [agents doc](https://code.claude.com/docs/en/agents.md)

### Inferences
- For one person's own parallelism, the native `claude -w` plus agent view already covers what claude-squad and ccmanager do. A third-party manager adds a TUI or GUI, multi-agent-vendor support, and status dashboards. Inference.
- No session manager here solves the 2-person problem. They organize one developer's sessions. Cross-person coordination needs a messaging or task layer (next sections). Inference.
- For a hackathon, avoid Vibe Kanban (sunsetting) and Crystal (deprecated) unless the team already knows them. Inference.

### Gaps
- Conductor's pricing, maker, auth, and platform support were not confirmed from primary docs.
- No date found for Vibe Kanban's shutdown.
- Release dates and last-activity dates for claude-squad and ccmanager were not visible on their pages.

## Agent-to-agent coordination and messaging (incl. across machines or accounts)

### Takeaway
Three real options exist.
1. **Claude Code cross-session messaging** is built in and works across machines, but only between sessions of the *same claude.ai account*, routed through Remote Control. It does not reach another person's account.
2. **MCP Agent Mail** (Jeffrey Emanuel / Dicklesworthstone) is the most purpose-built tool for this: an HTTP MCP server with identities, inboxes, threads, and advisory file leases with TTLs. It runs on any host with a bearer token, so a shared VM or tunnel works for two people. The Python repo is deprecated in favor of a Rust rewrite.
3. **ruflo (formerly claude-flow)** has a federation plugin for cross-machine agents, but it is very large and heavily marketed, with many claims that can't be verified.

### Cited Findings

**Claude Code cross-session messaging (built in, v2.1.224+)**
- Claude uses `ListAgents` and `SendMessage` to message your other sessions. `/list-agents` (or `/peers`) shows which sessions it can reach. Messages are plain text only, never history or files. A receiving session reads messages between tool calls, or starts a new turn if idle. — [Claude Code docs: cross-session messaging](https://code.claude.com/docs/en/cross-session-messaging.md)
- Transport: on the same machine, a per-session Unix socket (named pipe on Windows), never through Anthropic. On another of *your* machines, through Anthropic servers over that machine's Remote Control connection. Cloud sessions go through Anthropic servers. — [cross-session doc](https://code.claude.com/docs/en/cross-session-messaging.md)
- Cross-machine use requires a claude.ai sign-in plus Remote Control. It doesn't work with an API key or on Bedrock/Vertex/Foundry. The socket is restricted to your OS user: "on a shared machine another user's sessions can't deliver to it." — [cross-session doc](https://code.claude.com/docs/en/cross-session-messaging.md)
- Safety model: incoming messages are marked as coming from another session. They can't approve prompts or change config, and commands in them don't run. `crossSessionInbound` takes accept, hold, or refuse. `isolatePeerMachines: true` requires approval before a message leaves the machine. Limits: queue of 50, loop throttling, and about a 1M-character cap. Cloud sessions can't reply via SendMessage to another machine. — [cross-session doc](https://code.claude.com/docs/en/cross-session-messaging.md)
- Scripts or hooks can post into a session via `CLAUDE_CODE_MESSAGING_SOCKET` and `CLAUDE_CODE_MESSAGING_TOKEN`. — [cross-session doc](https://code.claude.com/docs/en/cross-session-messaging.md)

**MCP Agent Mail, Python (Dicklesworthstone/mcp_agent_mail)**: owner verified as Dicklesworthstone on GitHub
- "Mail-like" coordination layer. FastMCP server over Streamable HTTP (port 8765), or STDIO. Storage is a per-project git repo (markdown messages, inbox and outbox copies, reservation JSON) plus SQLite FTS5 for indexing and search. Web UI at `/mail`. — [GitHub mcp_agent_mail](https://github.com/Dicklesworthstone/mcp_agent_mail)
- Tools: `register_agent` (memorable names like GreenCastle), `send_message`, `fetch_inbox`, `acknowledge_message`, `reply_message`, `search_messages`, `summarize_thread`, `file_reservation_paths` (globs, TTL, exclusive flag), `release_file_reservations`, `request_contact`/`respond_contact`, and macros such as `macro_start_session`. "Human Overseer" lets a person send priority messages from the web UI. — [repo](https://github.com/Dicklesworthstone/mcp_agent_mail)
- Leases are advisory: conflicting grants still succeed, and the conflicts are reported. An optional pre-commit guard blocks commits that conflict with someone else's exclusive lease (uses `AGENT_NAME`). — [repo](https://github.com/Dicklesworthstone/mcp_agent_mail)
- Remote: the README says to use bearer token or JWT/JWKS auth "when exposing beyond localhost". There is no dedicated shared-VM or internet deployment guide. — [repo](https://github.com/Dicklesworthstone/mcp_agent_mail)
- Setup is a one-line curl installer. It installs uv, auto-configures detected agents (Claude Code, Codex, Gemini CLI, and others), starts the server, prints a token, and also installs Beads Rust (`br`, aliased to `bd`) and Beads Viewer, editing your shell rc. Flags `--skip-beads`, `--no-start`, and others. — [repo](https://github.com/Dicklesworthstone/mcp_agent_mail)
- Status: **deprecated, "Superseded by mcp_agent_mail_rust"**. About 2.2k stars. — [repo](https://github.com/Dicklesworthstone/mcp_agent_mail)

**MCP Agent Mail, Rust (Dicklesworthstone/mcp_agent_mail_rust)**
- Rewrite with 47 MCP tools and 25 resources. The README says the Python version suffered git lock contention and SQLite pool exhaustion, and the Rust one adds commit coalescing, bounded pools, and backpressure. Transport is stdio or HTTP at `http://127.0.0.1:8765/mcp/` (`am serve-http --host` to bind 0.0.0.0). Docker image on GHCR. — [GitHub mcp_agent_mail_rust](https://github.com/Dicklesworthstone/mcp_agent_mail_rust)
- Auth: `HTTP_BEARER_TOKEN`, per-agent registration tokens that can be rotated or revoked, optional session-bound identity. Includes a 16-screen TUI, a web UI, and `am robot` CLI. Advisory TTL leases plus a pre-commit guard. About 290 stars, MIT with an OpenAI/Anthropic rider, labeled a "release candidate". — [repo](https://github.com/Dicklesworthstone/mcp_agent_mail_rust)
- Conflict: the Rust README calls the Python version "1,700+ stars", while the Python repo shows about 2.2k. That's a minor discrepancy, probably a stale number. — [Rust repo](https://github.com/Dicklesworthstone/mcp_agent_mail_rust); [Python repo](https://github.com/Dicklesworthstone/mcp_agent_mail)
- Practitioner comments: Agent Mail addresses the case where one agent finishes shared infrastructure and nobody else learns of it until they hit errors. Reservations are not rigidly enforced and expire automatically. Emanuel's own setup runs all agents in one repo copy, not worktrees. — [gulp.github.io multi-agent coordination](https://gulp.github.io/flywheel-planning/resources/multi-agent-coordination); [Habr article on Beads](https://habr.com/en/articles/983500) (secondary, via search summary)

**ruflo (formerly claude-flow) (ruvnet/ruflo, redirected from ruvnet/claude-flow)**
- "Claude Flow is now Ruflo." An MIT TypeScript "agent meta-harness" for Claude Code and Codex. Adds an MCP server, "27 hooks", queen-led swarms (hierarchical or mesh), consensus (Raft, Byzantine, Gossip), and AgentDB memory with HNSW vectors. — [GitHub ruvnet/ruflo](https://github.com/ruvnet/claude-flow)
- A federation plugin lets agents on different machines or orgs discover each other via mTLS and ed25519 challenge-response, with trust scores, PII scanning, an optional WireGuard mesh, and `federation init/join/send/status`. — [repo](https://github.com/ruvnet/claude-flow)
- Install with `npx ruflo@latest init`, or `claude mcp add claude-flow -- npx ruflo@latest mcp start`. — [repo](https://github.com/ruvnet/claude-flow)
- About 82.7k stars, first commit Jun 2025, about 298 open issues, 13 security alerts. Claimed counts are inconsistent (agents "100+" vs "98"). Unverified marketing claims include "89% accuracy" routing, benchmark wins of "1.3×–1953×", and HIPAA/SOC2 "compliance modes". — [repo](https://github.com/ruvnet/claude-flow)

**Other**
- "Thrum" is a blog-described tool layering messaging on top of Beads. Not investigated. — [leonletto blog](https://leonletto.github.io/Blog/Beads-Gave-My-Agents-Memory-Thrum-Gave-Them-a-Voice.html)

### Inferences
- Native cross-session messaging can't link two people's Claude Code instances, because it is bound to one claude.ai account and one OS user. One account across two people would raise terms-of-service and rate-limit issues. Inference.
- For two accounts on two machines, Agent Mail (Rust) is the best fit. Run `am serve-http --host 0.0.0.0` on a small shared VM, or one teammate's laptop exposed via Tailscale or a tunnel, with a bearer token. Point both Claude Code instances at it as an HTTP MCP server. Each registers an identity, messages the other, and reserves `frontend/**` or `backend/**`. Setup is estimated at 15–30 minutes. Inference: not documented end to end in the repo.
- File leases matter less for a frontend/backend split, because the file sets barely overlap. The real value is messages about API contract changes. Inference.
- ruflo is overkill and risky for a hackathon: a large surface, open security alerts, and unverifiable claims. Inference.

### Gaps
- No primary-source walkthrough of Agent Mail deployed on a remote VM with two users. Bearer auth and `--host` exist, but latency, git-archive behavior, and the pre-commit guard across machines (it needs the archive locally) are untested.
- The ruflo federation plugin's maturity and real-world use are unverified.
- No HN thread specifically on Agent Mail was found.

## Task/issue-based coordination: Beads, GitHub Issues, Linear

### Takeaway
Beads (`bd`, by Steve Yegge) is the agent-native task tracker. `bd ready` lists unblocked work, `bd update <id> --claim` atomically claims a task, and dependency graphs are built in. It is now backed by Dolt and syncs across machines via `bd dolt push/pull` to a git remote, or optionally to GitHub Issues. For a 2-person team, GitHub Issues via `gh` is the zero-setup alternative. Linear MCP was not researched in depth.

### Cited Findings
- Beads describes itself as a "Distributed graph issue tracker for AI agents, powered by Dolt". It is a Go CLI under the MIT license. — [GitHub steveyegge/beads](https://github.com/steveyegge/beads)
- Storage: Dolt. Embedded mode (`bd init`) allows a single writer. Server mode (`bd init --server`) runs an external `dolt sql-server` for concurrent writers. `.beads/issues.jsonl` is an export only, not the source of truth. This is a change from the earlier SQLite and JSONL-in-git design. — [repo](https://github.com/steveyegge/beads)
- Claiming: `bd ready` lists open tasks with no blockers, `bd update <id> --claim` atomically sets the assignee and in-progress status, and `bd close` releases dependents. `bd prime` prints workflow context, and `bd remember`/`bd recall` manage project facts. Dependencies via `bd dep add`. Hash IDs avoid merge collisions. — [repo](https://github.com/steveyegge/beads)
- Multi-machine: `bd dolt push/pull` to `refs/dolt/data` on a git remote, with cell-level merge. Optional `bd github sync`. An experimental `bd serve`/`bd connect` HTTP thin-client mode exists, with gaps (e.g. `--claim-next` doesn't work in HTTP mode). — [repo](https://github.com/steveyegge/beads)
- Includes a "Message" issue type with threading and mail delegation (`bd config set mail.delegate`). Agent integrations via `bd setup claude`, as well as codex, cursor, and others. Install with `brew install beads` or `npm i -g @beads/bd`. — [repo](https://github.com/steveyegge/beads)
- About 29.2k stars, about 1.1k open issues, 760 open PRs. Upgrades on remote-backed databases need coordination across clones, and a schema-skew guard blocks older binaries. — [repo](https://github.com/steveyegge/beads)
- An HN commenter praised `--claim` for stopping agents from taking beads already in progress. — [hn.nuxt.dev mirror of HN item 46624883](https://hn.nuxt.dev/item/46624883) (via search summary, not fetched)
- Agent Mail is commonly paired with Beads: Beads tracks *what* to work on, and Agent Mail handles *communication*. The Agent Mail installer even installs Beads Rust (`br`). — [gulp.github.io](https://gulp.github.io/flywheel-planning/resources/multi-agent-coordination); [mcp_agent_mail](https://github.com/Dicklesworthstone/mcp_agent_mail)
- Claude Code agent teams have a built-in task list with dependencies and file-locked claiming, but it is local only (`~/.claude/tasks/`). — [agent teams doc](https://code.claude.com/docs/en/agent-teams.md)

### Inferences
- GitHub Issues via `gh` is the cheapest cross-person task board. Both Claude Code instances already use `gh`, and a claim is `gh issue edit N --add-assignee @me --add-label in-progress`. Claims aren't atomic, but with 2 people race conditions are negligible. Inference.
- Beads is stronger for dependency-aware "what's next". Cross-machine sync, though, means either pushing and pulling Dolt data through git (both people must remember to sync) or running a Dolt server. The tool churns fast, with many open issues and schema guards. A pinned version is advisable. Inference.
- The GitHub MCP and Linear MCP plugins exist in this environment but need OAuth. They were not evaluated. Inference.

### Gaps
- Linear MCP specifics (claim semantics, rate limits) were not researched.
- No firsthand reports were found on Beads Dolt sync between two people at hackathon pace.

## Reported problems and lessons from running many agents

### Takeaway
The recurring problems are file overwrites (fixed by worktrees and file ownership), interface drift between agents (fixed by agreeing a contract first), semantic conflicts that git can't detect, linear or worse token burn, a practical ceiling of about 3–5 concurrent agents per human, and stale task status. Most evidence is practitioner anecdote, not measurement.

### Cited Findings
- Anthropic: agent teams "use significantly more tokens". Costs scale linearly per teammate. Start with 3–5 teammates. Same-file edits cause overwrites. Task status can lag and block dependents. The lead sometimes implements instead of waiting, or stops early. Letting a team run unattended too long wastes effort. — [agent teams doc](https://code.claude.com/docs/en/agent-teams.md)
- Anthropic: slow cross-session reply loops "can exchange thousands of messages without a prompt from you", and each message counts toward usage. — [cross-session doc](https://code.claude.com/docs/en/cross-session-messaging.md)
- Gitignored files (e.g. `.env`) are not counted as work and can be lost when a worktree is removed. — [worktrees doc](https://code.claude.com/docs/en/worktrees.md)
- Practitioner posts (anecdotal, via search summary): agents without a shared contract produce incompatible interfaces, so define the contract first. Two agents "fixed" the same bug in opposite directions and the merge was still clean. Running 3 agents means 3x tokens. Most people find 3–4 parallel tasks manageable. Merge small and often. — [dev.to: run multiple agents without collisions](https://dev.to/yureki_lab/how-i-run-multiple-claude-code-agents-in-parallel-without-collisions-3pbk); [dev.to: 5 lessons](https://dev.to/battyterm/5-lessons-from-running-ai-coding-agents-in-parallel-53on); [dev.to: 4 agents in parallel](https://dev.to/builtbyzac/how-i-run-4-claude-code-agents-in-parallel-without-them-stepping-on-each-other-45md); [levelup: "mostly no"](https://levelup.gitconnected.com/should-you-use-multiple-claude-code-agents-mostly-no-heres-why-656d9ff33c80)
- The Agent Mail Python version had git lock contention and SQLite pool exhaustion under load. This is the stated reason for the Rust rewrite. — [mcp_agent_mail_rust](https://github.com/Dicklesworthstone/mcp_agent_mail_rust)
- The Agent Mail README's productivity claims ("10–20 human hours" per agent hour) are marketing, not measured. — [mcp_agent_mail](https://github.com/Dicklesworthstone/mcp_agent_mail)

### Inferences
- For a frontend/backend split, the main risk is API contract drift, not file conflicts. The single highest-value artifact is a versioned contract file (OpenAPI or TypeScript types) plus a "contract changed" notification. Inference.

### Gaps
- No measured data was found on conflict rates or cost per merged change. One source explicitly notes there is no published rate for semantic conflicts.

## Which of these could replace or upgrade a "shared notes folder with one status file per side"

### Takeaway
The current setup already has the right shape for a 2-person, 2-account team. The best low-risk upgrades are (a) GitHub Issues via `gh` as a claim/handoff board plus a checked-in contract file, or (b) MCP Agent Mail (Rust) on a shared host as an inbox and lease layer. Claude Code agent teams and cross-session messaging don't cross accounts, so they only help *within* each person's own machine, for example one person running worktree subagents.

### Cited Findings
- Cross-session messaging covers one account's sessions only. Other-machine reach needs that same claude.ai account's Remote Control. — [cross-session doc](https://code.claude.com/docs/en/cross-session-messaging.md)
- Agent teams are a single session on one machine, with state in `~/.claude`. "You can't... share a team across sessions." — [agent teams doc](https://code.claude.com/docs/en/agent-teams.md)
- Agent Mail exposes HTTP MCP with bearer auth, intended for use "beyond localhost" with tokens. It has identities, inboxes, acknowledgements, threads, and TTL file leases. — [mcp_agent_mail](https://github.com/Dicklesworthstone/mcp_agent_mail); [mcp_agent_mail_rust](https://github.com/Dicklesworthstone/mcp_agent_mail_rust)
- Beads syncs via git or Dolt and supports atomic `--claim`. — [beads](https://github.com/steveyegge/beads)

### Inferences (options ranked for a 2-person hackathon)
1. **Keep the notes folder, put it in the git repo, add a contract file and GitHub Issues.** Setup is about 5 minutes. It works across accounts because git is the transport, and agents already know `gh`. Weakness: no push notification, since an agent sees changes only after pull or poll. A small `/loop` or a hook that runs `git pull` on the notes folder each turn could cover that.
2. **MCP Agent Mail (Rust) on a shared VM or tunnel.** Setup is about 15–30 minutes and needs a reachable host plus a token. It gives real inboxes, acknowledgement-required messages, threads, a human overseer UI, and leases. It is the only purpose-built cross-account agent messaging option found. Risk: release-candidate status, and the remote deployment is not documented end to end.
3. **Beads with Dolt push/pull.** Better task graphs, but sync friction and fast churn. Worth it only if the backlog has real dependencies.
4. **Not recommended:** Vibe Kanban (sunsetting), Crystal (deprecated), ruflo (oversized, unverifiable claims, security alerts), and agent teams as a cross-person tool (it isn't one).
- Each person can still use `claude -w` or worktree subagents locally for their own side. A session manager (claude-squad, ccmanager, Conductor) is optional comfort.

### Gaps
- No primary-source case study of two separate Claude Code accounts coordinating through any of these tools was found. All cross-account recommendations above are inferences from documented capabilities.
