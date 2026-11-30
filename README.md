# hackathon-kit

Generic Claude Code tooling for a two-person hackathon team: one person on the frontend lane, one on the backend lane, each with their own Claude Code account, building one product in parallel through a shared OpenAPI contract.

It contains **no product code**. Only agents, hooks, skills, docs and templates that work for any idea. You import it into your hackathon repo at kickoff as one labeled commit and write the product during the event.

**Nothing is installed globally.** Kit files are copied into the one repo you choose. Plugins are enabled at project scope (`<repo>/.claude/settings.json`) or local scope (`<repo>/.claude/settings.local.json`), so your other repos are untouched. Claude Code caches the plugin files under `~/.claude/plugins`, but they are only enabled in that repo. The exceptions are opt-in and never installed by default: RTK (machine-wide binary with a global hook) and the Graphify command-line tool (machine-wide; its skill and hooks stay in your repo).

## Setup (≤10 steps)

1. Install `git`, `gh`, `jq`, Node.js (for `npx`) and Claude Code. `uv` is optional (needed for a Python backend). Run `gh auth login`.
2. Clone the kit somewhere: `git clone https://github.com/hellcat123git/hackathon-kit ~/hackathon-kit`
3. Create or clone your hackathon repo, then `cd` into it.
4. Start `claude` there and say: **"read ~/hackathon-kit/BOOTSTRAP.md and set this repo up"**. Claude previews the changes, asks for your lane and contract-owner flag, asks before installing plugins, and then makes the commit `chore: import hackathon-kit tooling (pre-event, generic, public)`.
   - To do it by hand instead: `bash ~/hackathon-kit/scripts/install-into.sh . --role frontend --owner 0 --dry-run`, then run it again without `--dry-run`.
   - For a brand-new GitHub repo in one go: `bash ~/hackathon-kit/scripts/new-project.sh <name> --private --dry-run` (it also creates the `dev` and `demo` branches and the labels).
5. Restart Claude Code in the repo. Run `/mcp` and check that `playwright` and `context7` connect. (Optional: export `CONTEXT7_API_KEY` for higher Context7 rate limits.)
6. Teammate: clone the hackathon repo, run `bash scripts/setup.sh`, and accept the project plugins when Claude Code asks (or run `make install-third-party`).
7. Before the event, send the questions in `docs/RULES_CHECK.md` to the organizers and screenshot their answers.

### Optional: Graphify

A queryable knowledge graph of the codebase. It's most useful once the code has grown, so you can add it mid-event from inside the hackathon repo:

```bash
bash scripts/install-third-party.sh --only graphify
```

At install time, use `--with graphify` on `install-into.sh` or `new-project.sh` (with third-party installs on). It adds a skill, hooks in `.claude/settings.json` and a section in `CLAUDE.md`. Teammates need the CLI too (`uv tool install graphifyy`). Restart Claude Code, then type `/graphify .`. To remove it: `graphify claude uninstall --project`, and check `git diff`.

## At the event

- Run `/kickoff`, then `/contract` (contract owner only), and build. Use `/sync` at the start of each session, `/checkpoint` every hour, then `/demo-check`, `/pitch` and `/submit` at the end. `/escalate` is for when you're stuck.
- `make mock` serves the contract with Prism on port 4010, `make types` regenerates types, `make check` runs both lanes' checks, and `make help` lists everything.

## Disclosure

This kit is pre-event, generic, public tooling (Claude Code configuration, hooks, skills, docs and templates). It contains no application code. Any project built with it imports it as one labeled first commit and says so in its submission README (`templates/README.submission.md` has the section), together with the AI tools used and what was built during the event. Not every organizer has ruled on tooling like this, so check `docs/RULES_CHECK.md` with your event before you use it.

## Layout

| Path | What |
|---|---|
| `BOOTSTRAP.md` | Instructions for Claude to install the kit into a repo |
| `CLAUDE.md` | Short rules Claude reads every turn |
| `.claude/agents/` | Subagents, each routed to the cheapest model that fits |
| `.claude/skills/` | `/kickoff /contract /sync /checkpoint /demo-check /submit /pitch /escalate` |
| `.claude/hooks/`, `.claude/settings.json` | Hard rules: lane guard, contract guard, secrets, dangerous git, post-edit checks |
| `.claude/statusline.sh` | role, branch, model, context %, cost, time to freeze (`HK_FREEZE_AT`) |
| `.mcp.json` | Playwright and Context7 MCP servers |
| `contract/` | `openapi.yaml` (the only shared interface) and its CHANGELOG |
| `status/` | One status file per lane |
| `docs/` | Coordination, product patterns, design, timeline, demo, rules check, token economy, research |
| `templates/` | Submission README, Devpost, pitch script, issue |
| `scripts/` | `install-into.sh`, `new-project.sh`, `setup.sh`, `install-third-party.sh`, `gh-labels.sh` |
| `tests/hooks.test.sh` | Hook tests (`make hooks-test`) |

## Credits

Third-party tools are installed from their official sources by `scripts/install-third-party.sh`. None of them is vendored here.

- [ponytail](https://github.com/DietrichGebert/ponytail): smallest-change discipline
- [Superpowers](https://github.com/obra/superpowers): brainstorm and plan (plan phase only)
- [Impeccable](https://github.com/pbakaus/impeccable): design skill (frontend lane only)
- [Graphify](https://github.com/Graphify-Labs/graphify): codebase knowledge graph (opt-in)
- [RTK](https://github.com/rtk-ai/rtk): shell output filtering (opt-in; not the unrelated crates.io `rtk`)
- [Playwright MCP](https://github.com/microsoft/playwright-mcp), [Context7](https://github.com/upstash/context7)
- [Prism](https://github.com/stoplightio/prism), [openapi-typescript](https://github.com/openapi-ts/openapi-typescript), [Redocly CLI](https://github.com/Redocly/redocly-cli), [datamodel-code-generator](https://github.com/koxudaxi/datamodel-code-generator)
