# hackathon-kit: Build Plan

This is a build spec for a fresh Claude Code session. Read the whole document before starting, then build it phase by phase (see **§17 Build order**). After each phase, check its acceptance criteria before moving on.

---

## 0. Instructions for the builder Claude

- **You are building tooling, not a product.** Do not write any application code: no app features, no agent loops, no API handlers. Hackathon rules ban project code written before the event (see §1.3). Everything you build here must be generic and reusable for *any* idea.
- **Check Claude Code specifics against the current docs before you rely on them.** This means subagent frontmatter fields, skill frontmatter fields, the hook JSON schema, the `opusplan` model alias, the statusline input, and `.worktreeinclude`. Use the `claude-code-guide` agent or the official docs. If a field in this plan doesn't exist, use the closest supported mechanism and note the change in `docs/KIT_CHANGELOG.md`.
- **Use model aliases** (`opus`, `sonnet`, `haiku`, `inherit`), never pinned model IDs, so the kit keeps working when models update.
- **Keep it small.** Every skill description and every line of CLAUDE.md costs tokens on every turn. If a rule can be a hook, make it a hook. If a doc is only needed sometimes, put it in `docs/` and have skills read it when needed.
- **Ask the user** about anything marked **[ASK]**. Don't guess those.
- **Background research** lives in `docs/research/` (copy it from the user's `reports/` folder if it isn't there yet): *Winning hackathon playbook.md* and *Prebuilt hackathon agent systems.md*. Read their conclusions before Phase 1.

---

## 1. Goals, non-goals, constraints

### 1.1 Goals
1. Two people, each with their own Claude Code account, build one product in parallel (frontend lane and backend lane) without getting in each other's way.
2. Claude picks the right model for each job automatically (Opus, Sonnet or Haiku) and keeps token use low.
3. The end result is a **polished, demoable product**. Quality gates, a design system, and the demo and submission workflow are built in.
4. The repo is a **reusable base**: clone it at kickoff and start building within 15 minutes.

### 1.2 Non-goals
- No application code, and no pre-built agent loop, eval harness or UI components (see §1.3).
- No heavy orchestrators (Beads, ruflo, Vibe Kanban, Crystal, Conductor).
- No vendored copies of third-party skill packs. Install them from source with a script.

### 1.3 Hackathon rules (this shapes everything)
- MLH and many other events require that *all project work is done at the hackathon*. Libraries, frameworks and public templates are allowed. Open-sourcing your own scaffold just to reuse it is explicitly banned (MLH).
- **Safe:** generic dev tooling (agents, hooks, skills, docs, templates for READMEs and pitches) that contains nothing specific to any product idea. Our *inference* is that this counts as tooling, like a linter config, but no organizer has ruled on it.
- So the kit must:
  - be public, generic, and disclosed in every submission README (there's a template for this);
  - be imported at kickoff as **one labeled first commit**: `chore: import hackathon-kit tooling (pre-event, generic, public)`;
  - contain the file `docs/RULES_CHECK.md`, listing the questions to ask organizers before the event (screenshot their answers).
- AI use must be disclosed in the submission (MLH disqualifies teams that don't). The `/submit` skill handles this.

---

## 2. Architecture overview

| Layer | What it is | Where it lives |
|---|---|---|
| **1. Dev system** | How Claude builds: model routing, subagents, skills, hooks, coordination, token economy | `.claude/`, `CLAUDE.md`, `scripts/`, `contract/`, `status/` |
| **2. Product patterns** | Winning architecture habits as *instructions*, not code | `docs/PRODUCT_PATTERNS.md`, `docs/MODEL_ROUTING_PRODUCT.md`, `docs/DESIGN.md` |
| **3. Event ops** | Timeline, demo, pitch, submission, rules | `docs/TIMELINE.md`, `docs/DEMO.md`, `templates/` |

There are two separate model-routing layers. Keep them separate in all docs:
- **Dev routing** decides which Claude model *writes the code*. It saves your usage limits. Encoded in subagent frontmatter (§5).
- **Product routing** decides which model *the app calls at runtime*. Judges score it as "use of AI". This is guidance only (§13), and the code gets written at the event.

---

## 3. Repository layout

```
hackathon-kit/
├── CLAUDE.md                        # ≤150 lines, see §4
├── README.md                        # what the kit is, setup, disclosure note
├── Makefile                         # setup / mock / types / check / demo-check / hooks-test
├── .gitignore                       # includes .env*, .claude/settings.local.json, node_modules, .venv
├── .worktreeinclude                 # .env files copied into new worktrees (verify feature exists)
├── .mcp.json                        # playwright, context7 (see §10)
├── .claude/
│   ├── settings.json                # shared: hooks, permissions, statusline, default model
│   ├── settings.local.json.example  # per-person: HK_ROLE, personal overrides
│   ├── agents/                      # §6
│   │   ├── architect.md
│   │   ├── explorer.md
│   │   ├── test-runner.md
│   │   ├── log-summarizer.md
│   │   ├── reviewer.md
│   │   ├── security-reviewer.md
│   │   ├── ui-builder.md
│   │   ├── demo-verifier.md
│   │   ├── escalation-debugger.md
│   │   └── writer.md
│   ├── skills/                      # §7 (our custom skills only)
│   │   ├── kickoff/SKILL.md
│   │   ├── contract/SKILL.md
│   │   ├── sync/SKILL.md
│   │   ├── checkpoint/SKILL.md
│   │   ├── demo-check/SKILL.md
│   │   ├── submit/SKILL.md
│   │   ├── pitch/SKILL.md
│   │   └── escalate/SKILL.md
│   ├── hooks/                       # §8
│   │   ├── lib.sh
│   │   ├── guard-lane.sh
│   │   ├── guard-contract.sh
│   │   ├── guard-secrets.sh
│   │   ├── guard-dangerous-bash.sh
│   │   ├── post-edit-check.sh
│   │   ├── session-start.sh
│   │   └── stop-check.sh
│   └── statusline.sh                # §9
├── contract/
│   ├── openapi.yaml                 # stub with one /health endpoint only
│   └── CHANGELOG.md                 # every contract change, dated, by owner
├── status/
│   ├── TEMPLATE.md
│   ├── frontend.md
│   └── backend.md
├── docs/
│   ├── PRODUCT_PATTERNS.md          # §12
│   ├── MODEL_ROUTING_PRODUCT.md     # §13
│   ├── DESIGN.md                    # §14 template
│   ├── TIMELINE.md                  # §15
│   ├── DEMO.md                      # §15
│   ├── RULES_CHECK.md               # §1.3
│   ├── COORDINATION.md              # §11 full protocol
│   ├── TOKEN_ECONOMY.md             # §12a
│   ├── KIT_CHANGELOG.md
│   └── research/                    # the two research reports
├── templates/
│   ├── README.submission.md         # includes disclosure section
│   ├── DEVPOST.md
│   ├── PITCH_SCRIPT.md
│   └── ISSUE.md
├── scripts/
│   ├── setup.sh                     # one-command setup per person
│   ├── install-third-party.sh       # ponytail, superpowers, impeccable, rtk (§7.2)
│   ├── gh-labels.sh                 # creates issue labels
│   └── new-project.sh               # kickoff: fresh repo + labeled first commit
└── tests/
    └── hooks.test.sh                # §18
```

---

## 4. `CLAUDE.md` spec (keep it ≤150 lines)

Sections, in this order. Each one is short, and the details live in `docs/`:

1. **Project:** one line. Filled in at kickoff by `/kickoff`: "We are building X for Y."
2. **Lanes:** the frontend lane owns `frontend/`, the backend lane owns `backend/`, and the contract owner owns `contract/`. Your role comes from `HK_ROLE`. Never edit another lane's files; open an issue or write in your status file instead.
3. **Model routing (dev):** the table from §5 in compact form, plus the escalation rule.
4. **Delegation rules:**
   - Searching across more than 3 files → `explorer`.
   - Running tests → `test-runner`.
   - Logs over 50 lines → `log-summarizer`.
   - Before merging to `dev` → `reviewer`.
   - Any UI work → `ui-builder`.
5. **Working style:** ponytail rules (smallest complete change), no speculative features, keep `main`/`dev` demoable.
6. **Coordination:** run `/sync` at session start and after every merge. The contract changes only through `/contract`.
7. **Phases:** plan with Superpowers (first 2–3 h only), build with ponytail, review with code-review. See `docs/TIMELINE.md`.
8. **Commands:** `make mock`, `make types`, `make check`, `make demo-check`.
9. **Never:**
   - push to `demo`
   - force-push
   - commit `.env`
   - mock the core feature or the sponsor feature
   - add a dependency for a few lines of code

---

## 5. Dev model routing

| Job | Model | Mechanism |
|---|---|---|
| Main session | `opusplan` (Opus in plan mode, Sonnet when executing) | `"model": "opusplan"` in `.claude/settings.json` **(verify the alias; if it's missing, use `sonnet` and switch to Opus for plan mode by hand)** |
| Architecture, contract, data model, task breakdown | **Opus** | `architect` subagent |
| Default implementation | **Sonnet** | Main session in execute mode |
| Codebase search, "where is X" | **Haiku** | `explorer` subagent |
| Running tests and builds | **Haiku** | `test-runner` subagent (returns failures only) |
| Summarizing logs and stack traces | **Haiku** | `log-summarizer` subagent |
| Pre-merge review | **Sonnet** | `reviewer` subagent (read-only) |
| Security and auth review | **Opus** | `security-reviewer` subagent (read-only) |
| UI building and polish | **Sonnet** + design skill + Playwright | `ui-builder` subagent |
| Demo happy-path check | **Sonnet** | `demo-verifier` subagent |
| Bugs that Sonnet can't fix | **Opus** | `escalation-debugger` subagent via `/escalate` |
| README, Devpost, pitch drafts | **Sonnet** | `writer` subagent |

**Escalation ladder** (written in CLAUDE.md and enforced by `/escalate`):
1. If a Haiku subagent fails or returns junk twice, rerun it on Sonnet.
2. If Sonnet makes no progress on the same bug or test after 2 attempts, run `/escalate`. It writes a ≤30-line problem brief (symptom, repro, what was tried, relevant `file:line`) and hands **only that brief** to `escalation-debugger` (Opus), not the whole history.
3. If Opus fails too, stop and ask the human. Consider cutting scope (see TIMELINE's cut list).

**Effort:** default effort for routine work, high only for the architect and the escalation debugger (if your Claude Code version supports per-agent effort).

---

## 6. Subagents (`.claude/agents/*.md`)

Each file has YAML frontmatter (`name`, `description`, `model`, `tools`) and a short system prompt. The **output contract** is mandatory: it keeps the main context small.

| Agent | Model | Tools | Purpose | Output contract |
|---|---|---|---|---|
| `architect` | opus | Read, Grep, Glob, Write, Edit | Design or modify `contract/openapi.yaml`, the data model and the task breakdown; write plans to `docs/plan/` | A plan file plus a summary of ≤15 lines with a list of decisions |
| `explorer` | haiku | Read, Grep, Glob | Find code, answer "where/how is X" | ≤20 lines, each finding as `path:line — fact`; no code dumps |
| `test-runner` | haiku | Bash, Read | Run `make check` / the test command | If all tests pass: `PASS (n tests)`. Otherwise one block per failure: test name, assertion, `file:line`, likely cause in 1 line |
| `log-summarizer` | haiku | Read, Bash | Condense logs and stack traces | Root error, first app frame `file:line`, 3 lines of context, a guess |
| `reviewer` | sonnet | Read, Grep, Glob, Bash(git diff*) | Review the diff vs `dev` for bugs, contract drift and lane violations | A ranked list: severity, `file:line`, issue, fix in 1 line. Max 10 items |
| `security-reviewer` | opus | Read, Grep, Glob, Bash(git diff*) | Auth, secrets, injection, data exposure | Same format as `reviewer` |
| `ui-builder` | sonnet | Read, Write, Edit, Glob, Grep, Bash, Playwright MCP | Build and polish UI following `docs/DESIGN.md` and the design skill; screenshot until it looks right | Changed files, plus a screenshot path, plus what's still off |
| `demo-verifier` | sonnet | Bash, Read, Playwright MCP | Run the scripted happy path from `docs/DEMO.md` against the local and deployed builds | Step-by-step PASS/FAIL list with screenshots for failures |
| `escalation-debugger` | opus | Read, Grep, Glob, Bash, Edit | Fix the bug described in the brief | The fix diff summary, root cause, and how it was verified |
| `writer` | sonnet | Read, Write | Draft the README, Devpost page and pitch from the status files and git log | The file written, plus ≤5 lines on what needs a human check |

Rules for all agents:
- Never edit outside the caller's lane. The hooks enforce this anyway.
- Never run `git push`.
- Return the output contract only, without preamble.

---

## 7. Skills

### 7.1 Custom skills (`.claude/skills/*/SKILL.md`)
Ops skills are user-invoked only. Set `disable-model-invocation: true` (verify the field) so their descriptions don't fire on their own.

| Skill | Model-invocable? | What it does |
|---|---|---|
| `/kickoff` | no | 1) Ask for: event name, rules link, theme or tracks, sponsor prizes, judging criteria, team roles. 2) Fill CLAUDE.md §1, `docs/TIMELINE.md` (with real clock times from the event start and end), and the DEMO.md skeleton. 3) Run Superpowers brainstorm to reach **one sentence**: "a tool that does X for Y". 4) Check the idea against the judging criteria and the "wow in 30 s" test. 5) Hand off to `architect` for the first contract draft. |
| `/contract` | no | The only way to change `contract/openapi.yaml`. Runs `architect` → lints the spec (`redocly lint` or `spectral`) → regenerates types (`make types`) → appends to `contract/CHANGELOG.md` → posts a note in its own status file under "Requests to other lane" → commits `contract: <change>`. Only the contract owner's role may run it (the hook enforces this). |
| `/sync` | yes | `git fetch && git pull --rebase`. Reads the other lane's status file and the new `contract/CHANGELOG.md` entries. Lists open GitHub issues labeled for my lane (`gh issue list -l <lane>`). Updates my status file. Prints a summary of ≤10 lines. |
| `/checkpoint` | no | Compares progress against `docs/TIMELINE.md` for the current hour. If we're behind, proposes cuts from the cut list. Runs `/compact` advice at phase boundaries. |
| `/demo-check` | no | Runs `demo-verifier` locally and on the deploy URL, checks that seed data loads, cached AI responses exist, the backup video file exists, and the offline fallback works. Outputs a go/no-go. |
| `/submit` | no | Uses `writer` with `templates/README.submission.md` and `templates/DEVPOST.md`. **Must include the disclosure section** (pre-event tooling = this kit, link; AI tools used and how; what was built during the event). Maps each judging criterion and sponsor prize to a feature. Checks that every link works while logged out. |
| `/pitch` | no | Fills `templates/PITCH_SCRIPT.md` (3-minute structure, §15), prepares answers to the 5 standard judge questions, and times the script by reading it at ~150 words per minute. |
| `/escalate` | yes | Builds the ≤30-line problem brief and invokes `escalation-debugger`. |

### 7.2 Third-party skills and tools (installed by `scripts/install-third-party.sh`, never vendored)
The script prints and runs install commands, idempotently. **[ASK]** the user before running it the first time.

| Item | Source | Used in phase | Notes |
|---|---|---|---|
| ponytail | the user already has it (plugin) | Build (always on) | Smallest-change discipline, `shortcut:` comments |
| Superpowers | `obra/superpowers` (official repo only, not forks) | Plan phase only | Brainstorm and plan. Turn off its heavy TDD and per-task review loops during build (note how in COORDINATION.md) |
| Impeccable | `pbakaus/impeccable` | UI work (frontend lane only) | **One** design skill only; don't install Taste as well |
| RTK | `rtk-ai/rtk` (beware the unrelated crates.io package of the same name) | Always | Filters shell output only. Check it with `rtk gain` |
| Built-ins | code-review, security-review, simplify | Review | Already in Claude Code |

---

## 8. Hooks (`.claude/settings.json` plus `.claude/hooks/*.sh`)

Hooks are the **hard rules**; CLAUDE.md is guidance Claude may skip. All scripts:
- are POSIX bash, need only `jq`, and are `set -euo pipefail`;
- read the hook JSON from stdin;
- **exit 2 with a clear stderr message to block** (stderr goes to Claude);
- exit 0 to allow.

Shared helpers go in `lib.sh`: read the file path from `tool_input.file_path` and get the repo-relative path. `HK_ROLE` comes from the environment or `.claude/settings.local.json` `env`.

| Event / matcher | Script | Behavior |
|---|---|---|
| PreToolUse `Edit\|Write\|MultiEdit` | `guard-lane.sh` | If `HK_ROLE=frontend`, block writes under `backend/`; if `backend`, block writes under `frontend/`. Shared paths (`docs/`, `status/<own>.md`, root config) are allowed. Blocking message: *"You're in the <role> lane. Write the request in status/<role>.md → 'Requests to other lane' or open an issue: gh issue create -l <other>."* |
| PreToolUse `Edit\|Write\|MultiEdit` | `guard-contract.sh` | Block any write to `contract/openapi.yaml` unless `HK_CONTRACT_OWNER=1`, with the message *"Use /contract."* |
| PreToolUse `Edit\|Write\|MultiEdit` | `guard-secrets.sh` | Block writes to `.env*` files that are tracked, and block content matching common key patterns (`sk-`, `AKIA`, `-----BEGIN`, `ghp_`, etc.) in non-ignored files. |
| PreToolUse `Bash` | `guard-dangerous-bash.sh` | Block `git push --force`, `git push * demo`, `git push origin demo`, `rm -rf /` or `~`, `git reset --hard` (suggest stash), `git checkout demo && git merge`. The `demo` branch is human-only. |
| PostToolUse `Edit\|Write\|MultiEdit` | `post-edit-check.sh` | Based on the file extension, run the formatter and a fast check *on that file only*: TS/JS → prettier + `tsc --noEmit` (project) or eslint on the file; Python → ruff format + ruff check; YAML in `contract/` → spec lint. On failure, exit 2 with the **first 20 lines** of the error, never full output. Commands are configurable via `Makefile` variables so the kit stays stack-agnostic. |
| SessionStart | `session-start.sh` | `git fetch` (quietly), report if behind; print `HK_ROLE`, the current branch, the other lane's status "Now / Blocked / Requests" sections (≤25 lines), and new contract CHANGELOG entries since my last session. Stdout becomes context, so keep it short. |
| Stop | `stop-check.sh` | If code files changed since the last commit and my status file wasn't updated in the last 30 min, exit 2 with *"Update status/<role>.md and run the test-runner before stopping."* **Must check `stop_hook_active` in the input and exit 0 if it's true, to avoid infinite loops.** |

Hook tests: see §18.

---

## 9. Statusline (`.claude/statusline.sh`)
One line: `<role> | <branch> | <model> | ctx <pct>% | $<session cost> | <hh:mm> to freeze`.
- Reads the statusline JSON from stdin (verify which fields exist: model, context and cost).
- "to freeze" is computed from `HK_FREEZE_AT` (ISO time, set by `/kickoff`).
- Shows context % in red when it's above 60%, as a cue to `/compact` or delegate.

---

## 10. Settings, permissions, MCP

### `.claude/settings.json` (shared, committed)
- `model`: `opusplan` (see §5).
- `statusLine`: the script.
- `hooks`: as in §8.
- `permissions.allow`:
  - `make *`, `git status`, `git diff*`, `git log*`, `git add*`, `git commit*`, `git pull*`, `git fetch*`, `git switch*`, `git worktree*`
  - `gh issue *`, `gh pr view*`, `gh pr create*`
  - `npm run *`, `pnpm *`, `npx prism*`, `npx openapi-typescript*`
  - `uv *`, `pytest*`, `ruff *`, `rtk *`
- `permissions.deny`: `git push --force*`, `git push origin demo*`, `rm -rf*`, reading `.env*` (verify syntax).
- `env`: `HK_FREEZE_AT` placeholder.

### `.claude/settings.local.json.example` (per person, gitignored copy)
`env`: `HK_ROLE=frontend|backend`, `HK_CONTRACT_OWNER=0|1`.

### `.mcp.json`. Keep it to these:
| Server | Who | Why |
|---|---|---|
| Playwright | both (mostly frontend) | `ui-builder` and `demo-verifier` see and test the real UI |
| Context7 | both | Current library docs, instead of the model guessing APIs |
| DB MCP (Supabase/Postgres) | backend only, added at kickoff if needed | Schema and data inspection |

GitHub goes through the `gh` CLI (no MCP). The total stays ≤5 servers.

---

## 11. Coordination protocol (`docs/COORDINATION.md`)

### 11.1 Topology
- **Default:** each person has **their own clone** on their own machine, synced via GitHub. No shared VM is needed, so there are no cross-user `.git` permission problems.
- **Optional:** a cloud VM (two Linux users, `tmux`) if the venue Wi-Fi blocks peer connections. Each user still has their **own clone** on the VM. Documented as an appendix with a setup script outline.
- Inside one person's work: `claude -w <name>` worktrees for extra parallel sessions. Max 3–5 sessions per person. Each worktree gets fixed ports (frontend 3000+n, backend 8000+n, DB schema per lane) so worktrees don't collide on ports or databases.

### 11.2 Branches
- `main`: kit plus releases. `dev`: the integration branch; merges need `make check` to pass. `demo`: **human-only**, moved after an off-script rehearsal.
- Lane branches: `fe/<task>`, `be/<task>`. Small PRs into `dev`, reviewed by the `reviewer` subagent first.

### 11.3 Channels
| Channel | Use |
|---|---|
| `contract/openapi.yaml` + `CHANGELOG.md` | The single source of truth for the interface. The frontend builds against a Prism mock (`make mock`) and generated types (`make types`) until the backend is live |
| `status/<lane>.md` | Live context. Each lane writes **only its own file** (no merge conflicts) |
| GitHub Issues (`gh`) | Tasks, claiming (assign yourself plus the `doing` label), handoffs, bugs. Labels: `fe`, `be`, `contract`, `blocked`, `demo`, `cut`, `doing` |
| Human chat | Decisions that need a human, like scope cuts and the pitch |

### 11.4 Status file format (`status/TEMPLATE.md`)
```
# <lane> status — updated <ISO time>
## Now
## Done (last 3)
## Blocked on
## Requests to other lane
## Contract needs
## Demo-path status (which DEMO.md steps work)
```

### 11.5 Contract change protocol
Only the contract owner edits it. The other lane asks via "Contract needs" or a `contract` issue. Each change goes through `/contract`, gets a CHANGELOG entry, and types are regenerated. Breaking changes are announced in the status file and need an ack from the other lane before merging.

### 11.6 Optional upgrade: MCP Agent Mail
Use it only with the shared VM. Run the **Rust** version (`mcp_agent_mail_rust`) behind a bearer token on the VM. Treat it as experimental: no one has documented it working end to end across two accounts. Document setup in an appendix; it's off by default.

---

## 12. Product patterns (`docs/PRODUCT_PATTERNS.md`)
Write these as a checklist for `architect` and `/kickoff`. They are guidance only, never code. They come from the 2026 Anthropic and OpenAI hackathon winners:
1. **Narrow and expert:** a real problem a judge can repeat in one sentence; ideally from a field one of you knows.
2. **Real input:** the product takes a real artifact (PDF, image, schematic, audio, document), not just a chat box.
3. **Knowledge as files:** expert knowledge goes in curated files or skill folders loaded into the prompt. Skip vector databases unless you clearly need them.
4. **AI that acts and checks itself:** a pipeline or agents with tools, plus a **verifier/critic** against a fixed rubric.
5. **Grounding guards:** lookups return "not found + closest matches" instead of letting the model make up answers.
6. **Structured outputs:** validate them with Zod or Pydantic, and stream progress to the UI (SSE or WebSocket), with a visible "trace" panel that shows the AI working.
7. **Fixed-logic core, LLM at the edges** for anything safety-critical.
8. **A small eval set** (10–30 expert cases), so you have a before/after number for the pitch.
9. **Demo mode:** seed data, cached model responses (so the demo is reproducible and works without Wi-Fi), and a feature flag to switch to them.
10. **Fallbacks:** a managed or agent runtime falls back to plain API calls, and a spare API key is ready.

## 12a. Token economy (`docs/TOKEN_ECONOMY.md`)
- ponytail always on; RTK for shell output.
- CLAUDE.md ≤150 lines; ops skills are user-invoked only.
- ≤5 MCP servers; check `/context` at kickoff and note the baseline.
- Noisy work always goes to Haiku subagents with strict output contracts.
- `/compact` at every phase change (plan→build, after each merge to `dev`, before demo prep).
- Escalate with a brief, never the full history.
- Don't re-read files you just edited; use `explorer` instead of reading whole files to find one function.
- Only one person at a time runs heavy Opus sessions if usage limits are tight. The statusline shows cost.

## 13. Product runtime model routing (`docs/MODEL_ROUTING_PRODUCT.md`)
Guidance for the app the team builds at the event:

| Task in the product | Model tier |
|---|---|
| Classification, extraction, routing, short voice turns, simple formatting | Haiku |
| Default generation, tool-using agents, most pipeline steps | Sonnet |
| Hard reasoning, vision on complex documents, the verifier/critic, planning | Opus |

- Use the current model IDs from the Claude API docs at the event (`claude-api` skill).
- Use **prompt caching** for long system prompts and knowledge files.
- Turn on structured outputs and tool use instead of parsing free text.
- Log tokens per request in dev, so the pitch can quote cost per run.
- Say what the routing is in the pitch ("Haiku triages, Opus verifies"). Judges score deliberate model use.

## 14. Design system (`docs/DESIGN.md` template)
- Sections:
  - Product mood (3 adjectives)
  - Typography (one display font plus one text font; no default system fonts)
  - Color tokens (light and dark)
  - Spacing scale, radius, shadows, motion rules
  - Component inventory (shadcn/ui as the base, if the stack is React)
  - "Never" list: purple gradients, generic hero sections, emoji icons, lorem ipsum, centered-everything layouts
- `/kickoff` fills it with Impeccable's `document` or `shape` command before any UI code.
- `ui-builder` must screenshot via Playwright after each UI change and compare it against DESIGN.md.

## 15. Event ops docs

### `docs/TIMELINE.md` (filled by `/kickoff` with real clock times)
| % of event | Checkpoint |
|---|---|
| 0–5% (by about hour 2) | Idea locked (one sentence), roles, contract v1, DESIGN.md, deploy target live with "hello" |
| 25% | Skeleton working end to end on mocks; deploy pipeline green |
| 50% | **One full real path working** on the deploy URL |
| 50–80% | Depth: verifier and evals, polish, demo mode, seed data |
| 80% | **Feature freeze**; `demo` branch cut; record the backup video |
| 80–95% | Rehearse the pitch 3+ times, Devpost page, README, Q&A prep |
| 95% | Submit (at least 30 minutes early); check all links while logged out |
- Plus a **cut list**: features ranked by "drop first".
- Plus a **sleep plan**: stagger sleep while agents run tasks that don't need anyone watching.

### `docs/DEMO.md`
- **The scripted happy path:** numbered steps with exact inputs, used by `demo-verifier`.
- **Pre-demo checklist:**
  - backup video saved locally
  - seed data loaded
  - cached responses on
  - spare API key ready
  - phone hotspot ready
  - browser zoom and font size set
  - notifications off
  - tabs pre-opened
- **Q&A prep:**
  - Who is the user?
  - What did you build during the event?
  - What's real vs mocked?
  - What breaks first?
  - What's next?

### `templates/PITCH_SCRIPT.md` (3 min)
`0:00–0:20` hook: the user and their pain in one sentence → `0:20–0:40` what it is, in one sentence → `0:40–2:30` **live demo** with the wow moment in the first 30 s of the demo → `2:30–2:50` how it works (models, verifier, eval number) → `2:50–3:00` impact and close. At most one slide. Have a 2-minute variant for expo judging.

### `templates/README.submission.md` and `templates/DEVPOST.md`
- One-line pitch
- Demo video link
- Live URL plus test login
- Screenshots or GIF
- How it works, with an architecture diagram
- Judging-criteria mapping
- Sponsor tech used
- **Disclosure:**
  - pre-event tooling: hackathon-kit (link), generic, no product code
  - AI tools used and how
  - what was built during the event
- What we learned; what's next

### `docs/RULES_CHECK.md`
Questions to ask organizers in advance (screenshot the answers):
- Are generic, public dev tooling and agent configs allowed?
- Is AI-assisted coding allowed, and how must it be disclosed?
- Is there an open-source requirement?
- What's the team size limit?
- What are the required submission items and deadlines?
- How do sponsor prize opt-ins work?

---

## 16. Scripts and Makefile

- **`scripts/setup.sh`:**
  - Check the prerequisites (git, gh logged in, jq, node/pnpm and/or uv, claude).
  - Copy `settings.local.json.example`, then ask for the role and contract-owner flag.
  - Run `chmod +x` on the hooks and run `tests/hooks.test.sh`.
  - Print the next steps.
- **`scripts/new-project.sh <name>`:** create a new GitHub repo at kickoff, copy in the kit files, and make the **single labeled first commit** (§1.3). Create the `dev` and `demo` branches and run `gh-labels.sh`.
- **`scripts/install-third-party.sh`:** see §7.2.
- **Makefile targets:**
  - `mock`: Prism mock from `contract/openapi.yaml` on a fixed port
  - `types`: openapi-typescript to `frontend/src/api/types.ts`, plus an optional Python client or Pydantic models
  - `check`: format check, lint, typecheck and tests for both lanes, each skipped if its folder doesn't exist
  - `demo-check`
  - `hooks-test`
  - Stack commands sit in variables at the top of the file.

---

## 17. Build order (each phase ends with its acceptance check)

| Phase | Build | Acceptance |
|---|---|---|
| 1. Skeleton | Repo layout, `.gitignore`, README, `CLAUDE.md` (≤150 lines), the docs folder with research copied in | `wc -l CLAUDE.md` ≤150; every path in §3 exists |
| 2. Hooks | `lib.sh` + all §8 scripts + `settings.json` hooks wiring + `tests/hooks.test.sh` | `make hooks-test` passes all cases in §18 |
| 3. Subagents | All 10 agent files with model, tools and output contracts | Each loads in `/agents`; a smoke test (explorer finds a file, test-runner reports PASS on an empty suite) shows short output |
| 4. Skills | 8 custom skills | Each appears in the skill list; ops skills don't trigger on their own; a dry run of `/sync` and `/checkpoint` works on the kit repo itself |
| 5. Contract tooling | Stub `openapi.yaml` (just `/health`), `make mock`, `make types`, `/contract` flow | The mock serves `/health`; types are generated; the CHANGELOG entry is appended |
| 6. Settings, statusline, MCP | `settings.json`, the local example, the statusline, `.mcp.json` | The statusline renders; `/mcp` shows Playwright and Context7 connected; denied commands are refused |
| 7. Coordination | Status templates, `gh-labels.sh`, COORDINATION.md (with VM and Agent Mail appendices) | The labels script runs (dry-run mode), and the templates render |
| 8. Ops docs and templates | §12–15 docs, templates, `/kickoff`, `/submit`, `/pitch` content | A dry run of `/kickoff` with a fake event fills TIMELINE times correctly |
| 9. Scripts | setup, new-project, install-third-party | `setup.sh` works on a clean clone; `new-project.sh` (dry-run) prints the correct commit plan |
| 10. Full rehearsal | A **throwaway** mini-project in a scratch repo (two lanes, one endpoint, one screen) run with two terminals as frontend and backend | The lanes block each other's edits; the contract change flows end to end; `/sync` shows the other lane's requests; `/demo-check` gives go/no-go. **Delete the scratch repo afterwards; none of its code goes in the kit.** |

---

## 18. Hook test cases (`tests/hooks.test.sh`)
Feed fake hook JSON on stdin to each script and assert the exit code:
- `guard-lane`:
  - frontend role writing `backend/app.py` → 2
  - frontend writing `frontend/x.tsx` → 0
  - frontend writing `status/frontend.md` → 0
  - frontend writing `status/backend.md` → 2
- `guard-contract`: a non-owner writing `contract/openapi.yaml` → 2; owner → 0.
- `guard-secrets`: content with `sk-ant-…` in `src/x.ts` → 2; writing `.env.example` without secrets → 0.
- `guard-dangerous-bash`:
  - `git push --force` → 2
  - `git push origin demo` → 2
  - `git push origin fe/login` → 0
  - `git reset --hard` → 2
- `stop-check`: `stop_hook_active: true` → 0 always.
- `post-edit-check`: the formatter missing → 0 with a warning (never block because a tool isn't installed).

---

## 19. Never (applies to the kit and at the event)
- App or product code in the kit.
- Vendoring third-party packs, or installing full config packs (everything-claude-code, SuperClaude, wshobson) wholesale. Cherry-pick ideas only.
- More than one design skill.
- Strict TDD or coverage gates under time pressure.
- Claude pushing to `demo` or force-pushing.
- Mocking the core claim or the sponsor feature you're entering for.
- Hiding the kit or AI use from the submission.

## 20. Open questions for the user [ASK]
1. Default stack: Next.js + FastAPI, or Next.js full-stack + Supabase, or decide at kickoff? (It affects the Makefile defaults and `post-edit-check`.)
2. Who is the default contract owner: the backend person, or whoever starts?
3. Should the kit repo be public now (required if it's treated as a "public library")?
4. Shared VM appendix: needed, or own clones only?
5. Is there a specific event yet? If so, its rules link, so RULES_CHECK can be pre-filled.

## 21. Definition of done
- All phase acceptance checks pass, including the Phase 10 rehearsal.
- `docs/KIT_CHANGELOG.md` lists any deviations from this plan (unsupported fields and what was used instead).
- The README explains setup in ≤10 steps and contains the disclosure paragraph.
- No product code anywhere in the repo.
