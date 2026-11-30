# Kit changelog: deviations from docs/SYSTEM_PLAN.md

Checked against Claude Code 2.1.304 and its docs (code.claude.com/docs) on 2026-11-30.

## Install model
- Nothing installs globally. `scripts/install-into.sh <repo>` copies the kit into one hackathon repo; plugins install with `--scope project` (ponytail, superpowers) or `--scope local` (impeccable, frontend person only). Plugin files are still cached under `~/.claude/plugins`, but only enabled in that repo.
- RTK is opt-in (`--with rtk,rtk-hook`): its binary is machine-wide and its only Claude Code hook (`rtk init -g`) is global.
- `BOOTSTRAP.md` added: instructions for Claude to set up a fresh hackathon repo from the kit.
- `new-project.sh` reuses `install-into.sh`; neither copies `docs/SYSTEM_PLAN.md` or `docs/research/notes/`.
- Graphify added as opt-in (not in the original plan): `--with graphify`. It runs `graphify install --project`, which edits `.claude/settings.json` (hooks, and reformats the file), appends to `CLAUDE.md` (73 → 84 lines), and writes `.claude/CLAUDE.md` and `.claude/skills/graphify/`. The CLI is machine-wide. `graphify-out/` is gitignored to avoid two-person merge conflicts, although Graphify's CLAUDE.md note mentions committing the graph.

## Subagents and skills
- `tools` does not accept patterns like `Bash(git diff*)`. reviewer and security-reviewer get `Bash`, limited to read-only git by their prompt.
- Playwright MCP granted as `mcp__playwright__*`. `effort: high` on architect and escalation-debugger.
- Skills use only `name`, `description`, `disable-model-invocation`, `argument-hint`. Skills can't run `/compact` or `/context`; they tell the user to.
- Superpowers has no slash command for brainstorming (the `brainstorming` skill auto-triggers) and no config switch for its TDD/review loops; COORDINATION.md turns them off by instruction. Verify at event.
- Output paths chosen: /submit → `README.md` + `docs/submission/DEVPOST.md`; /pitch → `docs/submission/PITCH.md`.

## Hooks and settings
- post-edit-check commands come from env vars (`HK_FMT_TS`, `HK_CHECK_TS`, `HK_FMT_PY`, `HK_CHECK_PY`, `HK_LINT_CONTRACT`), not Makefile variables.
- `MultiEdit` kept in matchers but is legacy; its input shape is unverified.
- Statusline gets the branch from git (no branch field in its JSON); adds `refreshInterval: 60`.
- `.env` deny rules: `Read(.env)`, `Read(.env.*)`, `Read(!.env.example)`. Template env files (`.example`, `.sample`, `.template`, `.dist`) are allowed but scanned for keys.
- Every force-push form is blocked, including `--force-with-lease`. `Bash(rm -rf *)` deny also blocks `rm -rf node_modules`.
- guard-dangerous-bash does not parse inside `bash -c` / `eval`; permissions.deny is the second layer.

## Known open items
- `contract/openapi.yaml` lint fixed: `servers` is relative (`/`; removing it fails `no-empty-servers`, localhost URLs warn) and `GET /health` has `security: []`. Remaining warning: no 4xx response, fine for a health check. Prism mock verified to return `{"status":"ok"}`.
- Not verified: /agents load test (needs interactive session), Linux `date -d` path, shellcheck, Phase 10 rehearsal, the Agent Mail `--header` command, Impeccable `document`/`shape` command names.
