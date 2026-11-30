# CLAUDE.md

## 1. Project
<!-- Filled by /kickoff: "We are building X for Y." -->
We are building TBD (run `/kickoff`).

## 2. Lanes
- Frontend lane owns `frontend/`. Backend lane owns `backend/`. The contract owner (`HK_CONTRACT_OWNER=1`) owns `contract/`.
- Your role is `HK_ROLE` (frontend|backend), set in `.claude/settings.local.json` → `env`.
- Never edit another lane's files. Write the request in `status/<your role>.md` → "Requests to other lane", or `gh issue create -l fe|be|contract`.
- Each lane writes only its own status file. Hooks enforce all of this.

## 3. Model routing (dev)
Main session: `opusplan` (Opus plans, Sonnet executes). Delegate:

| Job | Subagent | Model |
|---|---|---|
| Contract, data model, task breakdown | `architect` | opus |
| Search / "where is X" | `explorer` | haiku |
| Run tests and builds | `test-runner` | haiku |
| Summarize logs, stack traces | `log-summarizer` | haiku |
| Pre-merge review | `reviewer` | sonnet |
| Auth / secrets / injection review | `security-reviewer` | opus |
| UI build and polish | `ui-builder` | sonnet |
| Demo happy-path check | `demo-verifier` | sonnet |
| Bugs Sonnet can't fix | `escalation-debugger` (via `/escalate`) | opus |
| README, Devpost, pitch drafts | `writer` | sonnet |

Escalation ladder:
1. A Haiku subagent fails or returns junk twice → rerun the task on Sonnet.
2. Sonnet makes no progress on the same bug/test after 2 attempts → `/escalate` (≤30-line brief, never the full history).
3. Opus fails too → stop, ask the human, consider a cut from `docs/TIMELINE.md`.

## 4. Delegation rules
- Searching across more than 3 files → `explorer`.
- Running tests → `test-runner`.
- Logs over 50 lines → `log-summarizer`.
- Before merging to `dev` → `reviewer` (plus `security-reviewer` if auth, secrets or user data changed).
- Any UI work → `ui-builder` (follows `docs/DESIGN.md`).

## 5. Working style
- Ponytail: smallest complete change; no speculative features, options or abstractions.
- No new dependency for a few lines of code.
- Keep `main` and `dev` demoable at all times. Small PRs from `fe/<task>` / `be/<task>` into `dev`.
- Product architecture habits: `docs/PRODUCT_PATTERNS.md`. Runtime model choice: `docs/MODEL_ROUTING_PRODUCT.md`.
- Token economy: `docs/TOKEN_ECONOMY.md`. Don't re-read files you just edited; `/compact` at every phase change.

## 6. Coordination
- Run `/sync` at session start and after every merge.
- The contract changes only through `/contract` (contract owner only). Others ask via "Contract needs" or a `contract` issue.
- Claim an issue: assign yourself plus the `doing` label. Labels: `fe`, `be`, `contract`, `blocked`, `demo`, `cut`, `doing`.
- Full protocol: `docs/COORDINATION.md`.

## 7. Phases
- Plan (first 2–3 h only): Superpowers brainstorming/planning, `architect` for contract v1.
- Build: ponytail; frontend builds on the mock (`make mock`) until the backend is live.
- Review: `reviewer`, built-in code-review / security-review.
- Checkpoints and freeze: `docs/TIMELINE.md`, `/checkpoint`. Demo: `docs/DEMO.md`, `/demo-check`, `/pitch`, `/submit`.

## 8. Commands
- `make mock` — Prism mock of `contract/openapi.yaml` on port 4010
- `make types` — regenerate API types from the contract
- `make check` — format, lint, typecheck, tests for both lanes
- `make demo-check` — demo readiness checks
- `make contract-lint`, `make hooks-test`, `make setup`

## 9. Never
- Push to `demo` (human-only branch).
- Force-push, or `git push` from a subagent.
- Commit `.env` files or secrets.
- Mock the core feature or the sponsor feature.
- Add a dependency for a few lines of code.
- Hide the kit or AI use in the submission.
