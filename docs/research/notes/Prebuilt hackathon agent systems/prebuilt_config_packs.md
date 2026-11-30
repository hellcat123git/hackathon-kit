# Prebuilt Claude Code / Coding-Agent Configuration Packs and Starter Setups (2025-2026)

Research date: 2026-11-30. Star counts and component counts come from GitHub landing pages read through a summarizing fetch tool on that date. They move fast and the fetch tool can misread them, so treat every star count as UNVERIFIED and approximate.

## everything-claude-code (ECC), by Affaan Mustafa: contents, tools, and what he says mattered

### Takeaway
ECC (github.com/affaan-m/everything-claude-code, now branded "ECC"; raw files are served from affaan-m/ECC) has grown from a personal config into a very large multi-harness pack: about 72 agents, about 328 skills, about 99 commands, hooks, rules, and MCP configs. The hackathon story differs from the brief. Mustafa won the Anthropic x Forum Ventures NYC hackathon with a teammate, David Rodriguez, building zenith.chat. "Solo in ~8 hours" is not supported by the sources found. His own guide stresses restraint: protect the context window, keep fewer than 10 MCPs enabled, use hooks for formatting and type checks, scope subagents tightly, and parallelize with worktrees.

### Cited Findings
- Hackathon facts: he won the Anthropic x Forum Ventures hackathon in NYC with teammate @DRodriguezFX, building zenith.chat entirely with Claude Code. He says he has used Claude Code daily for about 10 months, since the experimental rollout in February. — [Shorthand Guide (ECC repo)](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- Date and prize: one Chinese-language report dates the hackathon to about September 2025 and puts the prize at about $15K in platform credits, not cash. This is secondary and not verified. — [36kr](https://eu.36kr.com/en/p/3823966768943239) (via search summary)
- The "solo, ~8 hours" claim in the brief is contradicted. The guide names a teammate. I found no primary source for the 8-hour figure. — [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- Current repo layout: `agents/`, `skills/`, `commands/`, `legacy-command-shims/`, `rules/`, `hooks/`, `scripts/`, `tests/`, `contexts/`, `examples/`, `mcp-configs/`, `docs/`, and `workflows/`. It also has adapters for Claude plugin, Codex, Cursor, OpenCode, Gemini, Zed, Kimi, Qoder, and VS Code, plus `install.sh`/`install.ps1`, `AGENTS.md`, `CLAUDE.md`, and `ecc_dashboard.py`. — [GitHub affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code)
- Component counts:
  - About 72 subagents, including planner, architect, tdd-guide, code-reviewer, security-reviewer, build-error-resolver, e2e-runner, and per-language reviewers for Go, Python, TS, Java, Kotlin, Rust, C++, and Ruby.
  - About 328 skills, such as tdd-workflow, security-review, continuous-learning-v2, e2e-testing, search-first, and framework suites.
  - About 99 command shims (`/plan`, `/code-review`, `/build-fix`, `/multi-*`). The page gives inconsistent counts (95 and 99). Retired commands such as `/tdd` and `/eval` were moved to opt-in legacy shims.
  - Source: [GitHub](https://github.com/affaan-m/everything-claude-code)
- Hooks live in `hooks/hooks.json`: session-start, session-end, pre-compact, suggest-compact, context-gate, and evaluate-session. Strictness is set with the `ECC_HOOK_PROFILE` env var. Rules are a `common/` set (coding style, git workflow, testing, performance, security) plus language packs for TS, Python, Go, Swift, PHP, and ArkTS. — [GitHub](https://github.com/affaan-m/everything-claude-code)
- MCP handling: ECC ships one default connector (chrome-devtools). Other MCPs are opt-in catalog entries in `mcp-configs/mcp-servers.json`. Plugin installs don't auto-enable bundled MCPs, and `ECC_DISABLED_MCPS` turns off duplicates. — [GitHub](https://github.com/affaan-m/everything-claude-code)
- Context guidance in the README:
  - The stated goal is "Optimize the context window. Persist everything else."
  - Rules are always loaded, so install only `common` plus one language pack.
  - Use a selective or manual profile when context footprint matters, because the plugin advertises its whole catalog to the model.
  - Source: [GitHub](https://github.com/affaan-m/everything-claude-code)
- Popularity and maturity: about 313k stars, about 46k forks, about 5,174 commits, release 2.2.3 dated 2026-10-01, MIT license, one maintainer shipping weekly across 7 harnesses (all UNVERIFIED). — [GitHub](https://github.com/affaan-m/everything-claude-code). For comparison, TechTimes reported ">228k stars" in July 2026 — [TechTimes](https://www.techtimes.com/articles/320269/20260713/agent-harness-ecc-tops-228k-stars-free-tool-turns-claude-code-full-dev-team.htm). An earlier report gave ">150k" (search summary).
- His original setup, per the Shorthand Guide:
  - Subagents: planner, architect, tdd-guide, code-reviewer, security-reviewer, build-error-resolver, e2e-runner, refactor-cleaner, and doc-updater.
  - Commands, now legacy: `/refactor-clean`, `/tdd`, `/e2e`, `/test-coverage`.
  - Modular rules files: security.md, testing.md (80% coverage target), and performance.md.
  - User-level MCPs: GitHub, Firecrawl, Supabase, Memory, Sequential Thinking, Vercel, Railway, Cloudflare, ClickHouse, and Magic.
  - Plugins: about 15 installed, 4-5 enabled (typescript-lsp, pyright-lsp, hookify, mgrep).
  - Editor: Zed.
  - Source: [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- Hooks in his guide:
  - PreToolUse: a tmux reminder before npm/pnpm/yarn/cargo/pytest; a block on writing .md files other than README or CLAUDE; an editor review before `git push`.
  - PostToolUse: `prettier --write` on .ts/.tsx/.js/.jsx edits; `tsc --noEmit` after .ts/.tsx edits; a console.log warning.
  - Stop: an audit of modified files for console.log.
  - Source: [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- His statusline shows user, directory, git branch with a dirty flag, context remaining %, model, time, and todo count. Example: `ctx:65% Opus 4.5 19:52`. — [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- Context rule of thumb: a 200k window "might only be 70k with too many tools enabled." Keep 20-30 MCPs configured, fewer than 10 enabled, and fewer than 80 tools active. He himself has 14 configured and about 5-6 enabled per project. — [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- His key takeaways:
  1. Don't overcomplicate; treat config like fine-tuning, not architecture.
  2. Disable unused MCPs and plugins.
  3. Parallelize with forked conversations and git worktrees.
  4. Automate formatting, linting, and reminders with hooks.
  5. Scope subagent tools tightly.
  - Source: [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)

### Inferences
- The setup that won (late 2025) was much smaller than today's ECC. The parts that plausibly mattered at the hackathon were a handful of agents, format and typecheck hooks, a few MCPs, and parallel sessions. Installing the full 2026 pack would recreate the context bloat his own guide warns against.
- For a hackathon team, the transferable pieces of ECC are the Shorthand Guide's hook recipes, the planner and code-reviewer agent prompts, the `common` rules, and the statusline idea. Cherry-pick these files rather than running the installer.

### Gaps
- No primary source found for the "8 hours" figure or for an exact hackathon date. The date comes from a secondary Chinese report.
- The exact contents of zenith.chat's setup on hackathon day (versus the later published repo) were not documented.
- Star counts are unverified, and the sources disagree (150k / 228k / 313k at different dates).

## Hackathon-specific starter kits and popular collections: what's in them, useful vs bloat

### Takeaway
I could not find a repo named "hack-kit". Hackathon-specific kits I found are tiny, event-specific scaffolds, such as cc-dev's `/start-hackathon`. The large general packs run from about 20 to 1,980+ components each. They are catalogs to pick from, not things to install wholesale. The 2026 Anthropic hackathon winners mostly cite workflow (parallel sessions per domain, spec-first planning, Superpowers brainstorm-to-plan) rather than big config packs.

### Cited Findings
- "hack-kit": no matching repo was found in two searches. The closest match is a "hack-init" community skill that fetches onboarding from a "Hack CLI". — [ClaudSkills hack-init](https://claudskills.com/skills/hack-init/)
- ayush-atlan/cc-dev:
  - Contents: four Agent Skills (`/start-hackathon`, `/onboarding`, `/demo`, `/local-dev`) in `.agents/skills/`, symlinked into `.claude/skills`. They also run in Codex, pi, and OpenCode.
  - It adds a demo agent and a local Agent SDK harness. It has no hooks and ships no MCP; organizers provide an MCP URL and token.
  - `/start-hackathon` opens the challenge gallery, shows the brief, explains judging, and hands off to building.
  - Activity: 0 stars, 8 commits.
  - Source: [GitHub cc-dev](https://github.com/ayush-atlan/cc-dev)
- Other starter kits: serpro69/claude-starter-kit (minimal config templates for Claude Code, Serena, and Task Master), TheDecipherist's Claude Code Starter Kit (a project template with commands and hooks), and Paystack's stackathon-starter-template (config and skills for a vibe-coding hackathon). — [search results: serpro69](https://awesome.ecosyste.ms/projects/github.com%2Fserpro69%2Fclaude-starter-kit), [TheDecipherist](https://thedecipherist.com/articles/claude-code-mastery-project-starter-kit)
- davila7/claude-code-templates:
  - Catalog: an npx CLI and the aitmpl.com web catalog with 1,980+ components (918 skills, 422 agents, 288 commands, 119 MCPs, 80 settings, 63 hooks, 50 mods, 18 loops, 14 templates).
  - CLI: `npx claude-code-templates@latest --agent/--skill/--command ... --yes` installs single components. `--analytics` runs a local session dashboard at localhost:3333, `--chats` a conversation viewer at localhost:9876, and `--health-check` checks your setup.
  - Activity: about 34.3k stars, 2,280 commits (UNVERIFIED).
  - Source: [GitHub](https://github.com/davila7/claude-code-templates)
- SuperClaude-Org/SuperClaude_Framework:
  - Version and contents: v4.3.1, with 30 slash commands, 20 agents, 7 behavioral modes, and 8 MCP integrations.
  - Install: `pipx install superclaude && superclaude install`.
  - Claims: 30-50% fewer tokens with MCPs and a "Token-Efficiency mode". No benchmarks are given.
  - Activity: about 24k stars, 352 commits (UNVERIFIED).
  - Source: [GitHub](https://github.com/SuperClaude-Org/SuperClaude_Framework)
- wshobson/agents:
  - Contents: a plugin marketplace with 93 plugins, 199 agents, 185 skills, and 103 commands.
  - Install: `/plugin marketplace add wshobson/agents`, then install individual plugins such as `python-development@claude-code-workflows`. Single skills can be installed via `gh skill` or `npx skills`.
  - Agents use model aliases (opus/sonnet/haiku/inherit).
  - Activity: about 43.1k stars, 651 commits (UNVERIFIED). The maintainer also promotes a paid "Verified" product (Major7 Apps).
  - Source: [GitHub](https://github.com/wshobson/agents)
- VoltAgent/awesome-claude-code-subagents:
  - Contents: 100+ to 161+ subagents (the page is inconsistent) in 10 categories, each available as a plugin (e.g. `voltagent-lang`).
  - Each agent's `tools` frontmatter is least-privilege: reviewers get Read/Grep/Glob, researchers add WebFetch/WebSearch, writers get Write/Edit/Bash. A `model` field routes to Opus, Sonnet, or Haiku.
  - Install: via marketplace, copying files to `.claude/agents/`, or a script.
  - Activity: about 26.9k stars (UNVERIFIED).
  - Source: [GitHub](https://github.com/VoltAgent/awesome-claude-code-subagents)
- obra/superpowers:
  - Skills: brainstorming, writing-plans (tasks of about 2-5 minutes with file paths and verification steps), executing-plans (inline, "cheapest"), subagent-driven-development (fresh subagent per task with review, "most thorough"), test-driven-development, using-git-worktrees, requesting/receiving-code-review, finishing-a-development-branch, systematic-debugging, verification-before-completion, and dispatching-parallel-agents.
  - Install: `/plugin install superpowers@claude-plugins-official`.
  - Activity: about 330k stars (UNVERIFIED; this seems very high).
  - Source: [GitHub](https://github.com/obra/superpowers)
- hesreallyhim/awesome-claude-code: a curated list of skills, agents, statuslines, tooling, and plugins. About 59.1k stars (UNVERIFIED). Only collaborators can open PRs. The landing page didn't expose category details. — [GitHub](https://github.com/hesreallyhim/awesome-claude-code)
- Built with Opus 4.7 hackathon winners (Anthropic blog):
  - Medkit (1st, solo): ran four separate Claude Code sessions by domain to keep context clean.
  - Wrench Board (2nd, solo): spec, then a plan per domain, 5-6 parallel agents with one per domain, and Superpowers for brainstorm-then-plan.
  - Maieutic (3rd): two days of specs before code.
  - MaestrIA: Zod schemas as the single source of truth, plus an eval of 12 real cases before iterating.
  - ARIA (a 2-person team): a full planning day with a GitHub Project board and acceptance criteria. Claude wrote about 80% of the lines.
  - The article mentions almost no custom hooks or subagent config.
  - Source: [Claude blog](https://www.claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)

### Inferences
- Useful core: about 3-6 tightly scoped agents (planner, code-reviewer, test-runner), format and typecheck hooks, and one workflow skill set (Superpowers or ECC's plan/review). Bloat: per-language specialist agents for languages the model already knows, 900-skill catalogs, behavioral "modes", and token-saving claims without measurements (SuperClaude).
- Recent winners suggest that process (spec-first, a session per domain, an eval harness, a shared schema) beats config volume.

### Gaps
- I couldn't identify "hack-kit". It may be private, renamed, or event-specific.
- No independent benchmark compares these packs on task success or token cost.
- Last-commit dates weren't readable for most repos, so maintenance is inferred from commit counts and releases.

## Common building blocks: CLAUDE.md, hooks, slash commands, subagents, MCPs, statusline

### Takeaway
Every pack converges on the same primitives: short CLAUDE.md and rules files, PostToolUse format/lint/typecheck hooks, PreToolUse guards (exit code 2 or `permissionDecision: deny`), plan/review/test commands or skills, read-only reviewer subagents, a few MCPs (GitHub, Playwright or chrome-devtools, Context7/docs, Supabase), and a context-% statusline.

### Cited Findings
- Hook events include SessionStart, UserPromptSubmit, PreToolUse, PermissionRequest, PostToolUse, PostToolUseFailure, PostToolBatch, Stop, SubagentStart/Stop, PreCompact/PostCompact, FileChanged, WorktreeCreate, SessionEnd, and more. — [Claude Code hooks docs](https://code.claude.com/docs/en/hooks)
- PreToolUse blocking: exit code 2 blocks the tool call, and stderr becomes the reason. The block can't be overridden by returning "allow". The JSON alternative is exit 0 with `hookSpecificOutput.permissionDecision: "deny"`. Silence is "no decision", not approval. — [hooks docs](https://code.claude.com/docs/en/hooks)
- PostToolUse can't undo a call. Exit 2 shows stderr to Claude, and `decision: "block"` or `additionalContext` feeds lint and type errors back to Claude. — [hooks docs](https://code.claude.com/docs/en/hooks)
- Matcher syntax: `"Edit|Write"` is an exact-name list. Any other character makes it an unanchored regex, so `Edit.*` also matches NotebookEdit; use `^Edit$`. Matchers also apply to MCP tools (`mcp__memory__.*`). — [hooks docs](https://code.claude.com/docs/en/hooks)
- Hook config scopes: `~/.claude/settings.json` (user), `.claude/settings.json` (project, committed), `.claude/settings.local.json` (gitignored), managed policy, plugin `hooks/hooks.json`, and skill or subagent frontmatter. — [hooks docs](https://code.claude.com/docs/en/hooks)
- The docs say the `if` filter is best-effort, so use the permission system rather than a hook for hard allow/deny. Project hooks run arbitrary shell commands from the repo, so review them before trusting a project. — [hooks docs](https://code.claude.com/docs/en/hooks)
- Custom commands have been merged into skills. `.claude/commands/*.md` still works, and Claude can auto-invoke them unless `disable-model-invocation: true` is set. — [skills docs](https://code.claude.com/docs/en/skills)
- Subagent tool scoping via `tools` frontmatter, plus model routing, is the norm (VoltAgent). — [VoltAgent](https://github.com/VoltAgent/awesome-claude-code-subagents)
- A practitioner who tested 100 subagents kept 12: code-reviewer (read-only), debugger, test-runner (returns only failures), security-auditor, architect-reviewer, built-in Explore, performance-engineer, data-scientist, db-reader (with a PreToolUse hook blocking writes), docs-writer (Haiku), incident-responder, and orchestrator. About 80% were cut for being inert, overlapping, over-permissioned, wordy, or returning full reports that refill context. — [DEV: 100 subagents, 12 earn their context](https://dev.to/suraj_khaitan_f893c243958/i-built-100-claude-code-subagents-these-are-the-12-that-actually-earn-their-context-3b9b)
- MCP choices: Mustafa's list was GitHub, Firecrawl, Supabase, Memory, Sequential Thinking, Vercel, Railway, Cloudflare, ClickHouse, and Magic — [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md). ECC now defaults to only chrome-devtools — [ECC](https://github.com/affaan-m/everything-claude-code). SuperClaude integrates 8 MCPs — [SuperClaude](https://github.com/SuperClaude-Org/SuperClaude_Framework).
- Statusline and token tracking: ECC's statusline shows ctx %, model, branch, and todos — [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md). claude-code-templates `--analytics` adds a local usage dashboard — [claude-code-templates](https://github.com/davila7/claude-code-templates).

### Inferences
- For TypeScript stacks, the most widely copied and lowest-risk hook is PostToolUse on `Edit|Write` running prettier/eslint plus `tsc --noEmit`, with errors fed back to Claude. The PreToolUse guard for protected paths (e.g. `openapi.yaml`, migrations, `.env`) is a 10-line script that exits 2.

### Gaps
- I didn't fetch specific Context7 or Playwright MCP docs. Their tool counts and token footprints are unverified here.

## Token-cost implications of large config packs

### Takeaway
Skill bodies and (by default) MCP tool definitions load lazily, but every skill description, subagent description, always-on rule, and CLAUDE.md line costs context on every turn. Large packs therefore carry a real per-turn tax and can degrade tool routing. Measure with `/context` and `/skill-doctor`, and prune.

### Cited Findings
- Skills: only descriptions load at startup; the body loads on invocation. The description plus `when_to_use` is truncated at 1,536 characters in the listing. An invoked SKILL.md stays in the conversation across turns. After compaction, skills are re-attached at up to 5,000 tokens each, within a 25,000-token combined budget. "Every skill in the listing adds to context on every turn." `/skill-doctor` shows per-skill cost. `disable-model-invocation: true` removes the description from context. `skillOverrides` (`name-only` / `user-invocable-only` / `off`) shrinks listings. — [skills docs](https://code.claude.com/docs/en/skills)
- MCP tool search is on by default. Only tool names and server instructions load at start, and definitions are deferred until needed, so "adding more MCP servers has minimal impact". In `ENABLE_TOOL_SEARCH=auto` mode, tools load upfront until they reach 10% of context (`auto:N` sets a custom %). `alwaysLoad: true` forces a server's tools upfront at a context cost. — [MCP docs](https://code.claude.com/docs/en/mcp)
- MCP output: a warning appears above 10,000 tokens. The default max is 25,000 tokens (`MAX_MCP_OUTPUT_TOKENS`). Text results over 50,000 characters are saved to a file. — [MCP docs](https://code.claude.com/docs/en/mcp)
- Mustafa's earlier warning, "200k ... might only be 70k with too many tools enabled", predates default tool search, so that number may now overstate the MCP cost (inference below). — [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- The ECC README says rules are always loaded and the plugin advertises the full catalog to the model, and recommends a selective install profile. — [ECC](https://github.com/affaan-m/everything-claude-code)
- Practitioner reports (anecdotal, not benchmarks):
  - Startup context cut from about 35K to about 13K tokens by moving procedures into on-demand skills.
  - Startup context cut from 33% to 14% after rebuilding a setup.
  - An oft-repeated "SkillReducer" figure says 42% of skills show context bloat and 35% "leakage". That one is secondhand, so treat it with caution.
  - Sources: [DEV: CLAUDE.md wastes 7k tokens/turn](https://dev.to/gentic_news/claudemd-wastes-7k-tokens-per-turn-skills-cut-to-50-41hf), [DEV: skill-hoarding tax](https://dev.to/max_quimby/the-skill-hoarding-tax-23po), [MindStudio skills mistakes](https://www.mindstudio.ai/blog/claude-code-skills-common-mistakes-guide), [DEV: deleted 93%](https://dev.to/kyoungsookim/i-built-a-complex-ai-orchestration-system-then-i-deleted-93-of-it-cm1). All via search summaries; individual figures not re-verified by fetch.
- A long subagent persona prompt (e.g. 2,000 words) burns about that many tokens before work starts. Subagents that return full reports refill the main context. — [DEV: 12 subagents](https://dev.to/suraj_khaitan_f893c243958/i-built-100-claude-code-subagents-these-are-the-12-that-actually-earn-their-context-3b9b)
- Superpowers' troubleshooting notes that sessions can "burn more tokens than you'd expect". Its subagent-driven mode is labeled "most thorough", while inline execution is the "cheapest". — [Superpowers](https://github.com/obra/superpowers)

### Inferences
- With hundreds of skills (ECC at about 328, claude-code-templates if bulk-installed) and descriptions of up to 1,536 characters each, a listing can plausibly reach tens of thousands of tokens per turn. This is an estimate, not measured. MCP servers are now cheap at rest thanks to tool search, but their outputs (Playwright snapshots, GitHub diffs) are expensive per call.
- The cost that matters most for a hackathon is often quality rather than dollars: overlapping agent and skill descriptions cause misrouting.

### Gaps
- No measured token footprint was found for a full ECC, SuperClaude, or wshobson install. Running `/context` after install would be needed.

## What would help or hurt a 2-person team (separate Claude Codes, frontend/backend split, contract-first openapi.yaml)

### Takeaway
Adopt a small, committed `.claude/` shared by both people:
- a short CLAUDE.md that points to `openapi.yaml` as the source of truth
- a PreToolUse guard so neither agent edits the contract casually
- PostToolUse format/typecheck hooks per side
- 2-3 read-only or narrow subagents (reviewer, test-runner, planner)
- one plan/review workflow (Superpowers or a cherry-picked `/plan` and `/review`)
- 2-4 MCPs (Playwright or chrome-devtools for the frontend, Context7 or docs, GitHub, and Supabase or a database only if used)

Skip wholesale installs of the mega-packs.

### Cited Findings
- Project `.claude/settings.json` is committed and shared, while `.claude/settings.local.json` is personal. Use these to share hooks while keeping personal tweaks separate. — [hooks docs](https://code.claude.com/docs/en/hooks)
- Exit-2 PreToolUse hooks reliably block tool calls (e.g. Edit/Write to a protected path). For hard enforcement, the docs prefer the permission system over the `if` filter. — [hooks docs](https://code.claude.com/docs/en/hooks)
- Patterns from winners:
  - A separate session per domain to keep context clean (Medkit).
  - One agent per domain in parallel (Wrench Board).
  - A shared schema as the single source of truth (MaestrIA, Zod).
  - A two-person team (ARIA) spent a day planning with a board and acceptance criteria.
  - Source: [Claude blog](https://www.claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- Mustafa recommends parallel worktrees and forked sessions, and hooks for format and typecheck. He also advises "don't overcomplicate". — [Shorthand Guide](https://raw.githubusercontent.com/affaan-m/ECC/main/the-shortform-guide.md)
- Least-privilege subagent tools and model routing (Haiku for cheap tasks) are standard practice. — [VoltAgent](https://github.com/VoltAgent/awesome-claude-code-subagents)
- Superpowers' writing-plans skill (2-5 minute tasks with file paths and verification) and its worktree skill map well onto parallel human+agent work. — [Superpowers](https://github.com/obra/superpowers)
- claude-code-templates allows single-component installs (`--agent`, `--hook`, `--yes`), which makes cherry-picking cheap. — [claude-code-templates](https://github.com/davila7/claude-code-templates)

### Inferences
- Likely to help:
  - (1) A contract-guard PreToolUse hook on `openapi.yaml`. Changes go through an explicit human-agreed edit.
  - (2) PostToolUse hooks: frontend runs prettier/eslint/tsc; backend runs a linter and an OpenAPI validator (e.g. spectral/redocly lint) when `openapi.yaml` changes. Optionally regenerate client types from the spec on change.
  - (3) A read-only code-reviewer subagent, plus a test-runner that returns failures only.
  - (4) A `/plan` → implement → `/review` loop.
  - (5) A context-% statusline.
  - (6) The Playwright or chrome-devtools MCP for the frontend person only; Supabase or DB MCP for the backend person only. Keep MCPs per-person or per-side, not global.
- Likely to hurt:
  - Installing full ECC, SuperClaude, or bulk claude-code-templates, which brings hundreds of descriptions and overlapping /plan variants.
  - Behavioral "modes" that fight the CLAUDE.md.
  - Auto-learning or memory hooks that write files mid-hackathon.
  - Strict TDD or 80%-coverage rules under time pressure.
  - Many always-on rules files.
  - Divergent personal configs between the two teammates, which produce inconsistent code style across the contract boundary.
- Setup time is a hidden cost. Each extra framework requires learning its commands. Budget under 1 hour for config and test the hooks before the event.

### Gaps
- No source directly evaluates these packs for a two-person contract-first split. The recommendations above are inferences from the docs and practitioner reports.
- OpenAPI-specific hook or validator tooling inside these packs was not verified.
