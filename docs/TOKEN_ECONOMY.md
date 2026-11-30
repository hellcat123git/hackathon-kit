# Token economy

Usage limits are a team resource. These rules keep context small and Opus time for the jobs that need it.

## Always
- **ponytail** on during build (smallest complete change). **RTK** filters shell output; check it works with `rtk gain`. It filters Bash only, not Read/Grep, and its savings are self-reported.
- **Graphify** (opt-in): add once the codebase has grown. Its skill file is about 50 KB and loads when used; its CLAUDE.md section loads every turn. Savings not measured here.
- `CLAUDE.md` stays ≤150 lines. Ops skills are user-invoked only (`disable-model-invocation: true`), so they stay out of the per-turn listing.
- ≤5 MCP servers. At kickoff run `/context` and write the baseline here: ____ tokens.
- Noisy work goes to **Haiku subagents with strict output contracts**: `explorer` (search), `test-runner` (failures only), `log-summarizer` (logs >50 lines).
- Use `explorer` instead of reading whole files to find one function. Don't re-read files you just edited.

## At phase changes
Run `/compact` at: plan→build, after each merge to `dev`, before demo prep.

## Escalation
Escalate with a ≤30-line brief (`/escalate`), never the full history. Ladder: Haiku fails twice → Sonnet; Sonnet stuck after 2 attempts → `/escalate` (Opus); Opus fails → ask the human, consider the cut list.

## Watch the meter
- The statusline shows context % (red above 60%: `/compact` or delegate) and session cost.
- If limits are tight, only one person at a time runs heavy Opus sessions (architect, security-reviewer, escalation-debugger).
- Check `/usage` at each `docs/TIMELINE.md` checkpoint.
- Superpowers subagent-per-task execution is the most thorough and most expensive mode. During build use inline execution (see `docs/COORDINATION.md`).
- Never leave two agents messaging each other unattended.
