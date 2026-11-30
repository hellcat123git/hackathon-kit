# Dev setup, multi-agent workflows and fast-prototype tools for 2-person hackathon teams (2025-2026)

Research date: 2026-11-30. All sources are from 2026 unless flagged otherwise. Many third-party pages (skill directories, Medium, listicles) are secondhand; this is flagged inline.

## 1. How teams run multiple coding agents in parallel, and what goes wrong

### Takeaway
The current mainstream pattern is one Claude Code session per independent chunk of work, isolated by git worktrees (`claude -w <name>`) or by strict file-ownership "lanes", plus subagents inside a session for review and fan-out. The work has to be split into chunks that share no state first. The recurring failures are not git conflicts as much as shared non-file resources (ports, DBs, browser profiles, processes), agents cleaning up each other's stuff, missing `.env`/deps in fresh worktrees, unverified "done" claims, and token-limit exhaustion.

### Cited Findings
**Official Claude Code mechanics**
- `claude --worktree <name>` (or `-w`) creates a worktree under `.claude/worktrees/<name>/` on branch `worktree-<name>`; run it again in another terminal for a second isolated session. Docs recommend adding `.claude/worktrees/` to `.gitignore`. — [Claude Code docs: worktrees](https://code.claude.com/docs/en/worktrees.md)
- A worktree is a fresh checkout: gitignored files like `.env` are missing and deps are not installed. A `.worktreeinclude` file (gitignore syntax) copies listed gitignored files into each new worktree; keep it to small files because it copies rather than links (use `worktree.symlinkDirectories` or put the install command in CLAUDE.md for `node_modules`). — [Claude Code best practices](https://code.claude.com/docs/en/best-practices.md); [worktrees docs](https://code.claude.com/docs/en/worktrees.md)
- Gitignored files (e.g. `.env`) do not count as "work" on exit, "so you can lose them at exit." — [worktrees docs](https://code.claude.com/docs/en/worktrees.md)
- New worktrees branch from the remote default branch by default (`worktree.baseRef: "fresh"`); set `"head"` to branch from current local work. — [worktrees docs](https://code.claude.com/docs/en/worktrees.md)
- Worktree isolation is enforced: an isolated session is blocked from editing files in the main checkout or redirecting git into it, but commands like `cp` or shell redirects into the main checkout are not caught. — [worktrees docs](https://code.claude.com/docs/en/worktrees.md)
- Custom subagents can always run in their own worktree with `isolation: worktree` in frontmatter. — [worktrees docs](https://code.claude.com/docs/en/worktrees.md)
- `/batch <change>` splits a large mechanical change into 5-30 units, each in its own worktree, opening a PR per unit; `claude agents` (research preview) shows all background sessions in one screen. — [best practices](https://code.claude.com/docs/en/best-practices.md)
- Cross-session messaging (v2.1.224+): Claude in one session can message another via `ListAgents`/`SendMessage`, e.g. "Let @api-worker know the schema migration finished"; `/list-agents` (alias `/peers`) lists reachable sessions. Messages are plain text, not context/history. — [Cross-session messaging docs](https://code.claude.com/docs/en/cross-session-messaging.md)
- Crucial for shared machines: the inbox socket is "restricted to your operating-system user ... on a shared machine another user's sessions can't deliver to it." Sessions in a container and on the host can't reach each other. Cross-machine/cloud messaging requires Remote Control and a claude.ai login, and routes via Anthropic servers. — [Cross-session messaging docs](https://code.claude.com/docs/en/cross-session-messaging.md)
- Slow message loops between two sessions "can exchange thousands of messages without a prompt from you", each counting toward usage. — [Cross-session messaging docs](https://code.claude.com/docs/en/cross-session-messaging.md)
- Subagents cost mostly tokens, and sometimes time: a fresh subagent first gathers context, "so it can end up *slower*". Delegating doesn't produce a smarter answer; a fresh reviewer does help. Use `model: haiku` for simple subagent jobs, and `tools: Read, Grep, Glob` for a read-only reviewer. — [best practices](https://code.claude.com/docs/en/best-practices.md)
- "Watch the first minute, press `Esc` the moment Claude drifts, and after two failed corrections run `/clear` and write a better prompt instead of a third." — [best practices](https://code.claude.com/docs/en/best-practices.md)
- Anthropic support's power-user article: "The biggest productivity unlock is running 3–5 Claude sessions in parallel, each in its own git worktree" (quoted via search snippet; not fetched in full). — [Claude support: power user tips](https://support.claude.com/en/articles/14554000-claude-code-power-user-)

**First-hand / practitioner accounts**
- Built with Opus 4.7 winner (1st, Medkit, solo) used four parallel Claude Code sessions split by subsystem: voice engine, content generation, 3D game layer, core app. Mostly voice-driven ("talk, don't type"). — [Anthropic: Opus 4.7 hackathon winners](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- 2nd place (Wrench Board, solo) ran 5-6 agents in parallel during debugging, one agent per domain, with a spec and plan per domain. — [same](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- SaaSForge (hackathon capping a service rewrite, 140+ PRs in a week): key rule "Decompose the work into chunks that don't share state"; two agents on one file means "you've created a merge conflict you'll pay for later." They used Agent View (`claude agents`), subagents, `/loop 15m` to sweep open PRs, MCP to issue trackers, the Superpowers plugin, and a custom read-only `pr-reviewer` agent on Sonnet. They exhausted their enterprise token limit twice. Worktrees were recommended for overlapping code, but the post doesn't say they used them. — [SaaSForge blog, June 2026](https://saasforge.cz/blog/claude-code-agents-hackathon/)
- MLH Hack Day (Batam, ~2.5h build; year not shown, win not stated): two Claude Code sessions in ONE folder, no branches or worktrees, with conflicts prevented by an ownership table instead. Failures: Session B deleted A's temp browser profiles and killed browser processes by name pattern; another agent closed a browser holding an unsaved, agent-filled submission form; a stop message only lands at the agent's next step. Lessons: scope cleanup to exact paths/IDs, keep human-review material in durable files, agents prepare irreversible actions and a human presses the button, verify subagent reports. — [DEV.to, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)
- Worktrees isolate files but not shared external resources; don't run one dev DB or one port from two worktrees without separating them (third-party guides, via search snippets). — [neurals.ca](https://neurals.ca/tech/claude/parallel-agents/); [DejaViewed](https://dejaviewed.dev/guides/claude-code-parallel-worktrees)
- In a replay of agent-authored PRs, pairs from two different agents hit textual conflicts 41.7% of the time (vendor blog, not a hackathon sample; methodology not verified). — [Taskfolk](https://taskfolk.ai/blog/split-work-between-coding-agents)
- Mixed tools: Claude Code reads CLAUDE.md while Cursor reads `.mdc` rules. One author saw Claude write a duplicate skill because it never saw a Cursor-only rule. Also, an open editor buffer can clobber agent edits. — [Changmin Park](https://changminpark.github.io/the-rule-the-other-agent-never-saw); [taku.ai](https://taku.ai/blog/claude-code-integration-with-cursor)
- "One remote branch per idea" caused branch rot, and a shared scratchpad in a Notes app broke formatting and left both sessions unsure which snippet was current. The recommended fix is a simple "mail slot": committed markdown specs/DEVLOG plus diffs. — [DEV.to, "Two Claudes, one app"](https://dev.to/hrekov/two-claudes-one-app-133l)

### Inferences
- For a 24-48h event, 2-4 sessions per person is the realistic ceiling. Winners' multi-session counts (4, 5-6) were solo, multi-day builds, and token limits bite (SaaSForge hit them twice).
- Lanes (folder ownership) solve conflicts at least as well as worktrees. Worktrees solve "two agents in one tree" but add setup overhead (env files, deps, ports) per checkout.
- Most of the real damage in these accounts came from process/resource collisions (browsers, ports, cleanup scripts), not git.

### Gaps
- No first-hand account found of a team using GitHub Codespaces or a shared cloud VM with two OS users for agents at a hackathon.
- No sourced data on Claude Code cloud sessions (claude.ai/code) used at a live hackathon, beyond the docs describing them as a parallel option.

## 2. Coordinating two humans + their agents

### Takeaway
What works is a frozen interface file (TS types, Zod schemas, or OpenAPI) owned by nobody and changed only with an explicit protocol, a stub/mock shipped first so the other lane never waits, per-writer status/inbox files, and frequent integration into one dev/demo branch with a compile/test gate. CLAUDE.md should stay short; rules that must never be broken belong in hooks.

### Cited Findings
- Frozen contract pattern: `src/contract/types.ts` frozen, with changes requiring a note in both status files; each session owns disjoint folders; only one session may run `npm install`. The UI was built against a mock returning fake data after 1.5s, then switched to the real engine via one constant. — [DEV.to, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)
- Status files: each session writes ONLY to its own file (`status/A.md`, `status/B.md`) and reads the other's before each task. Entries are one line, and requests go under a "Requests to other session" heading in the requester's own file. Ownership handover is announced in the status file. — [same](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)
- hack-kit (Claude Code kit for 2-6 person teams): `.hack/lanes.json` gives each folder exactly one owner, and shared config/deps/app shell belong to the lead. Out-of-lane writes are blocked three ways: a Claude hook, a git pre-commit hook, and CI. Each lane publishes `docs/lanes/<lane>/CONTRACT.md` and ships a hardcoded stub first, while cross-lane needs are filed as GitHub requests. Branches are `prod` (demo-ready) / `dev` (integration) / `lane/<name>`, with an auto-sync hook merging `dev` into your branch on every prompt. `/hack-ship` compiles against latest `dev` and refuses to merge on failure. `prod` moves only after the whole demo has been performed "and poked at off script". Rule: "cut scope, never fake it". `docs/STACK.md` fixes shared choices, and the lead installs deps before the event. — [GitHub: Jograh/hack-kit](https://github.com/Jograh/hack-kit)
- Opus 4.7 "Keep Thinking" winner (MaestrIA) used Zod schemas as the single source of truth. Claude Code produced specs, a staged plan and a security model, and the human reviewed every diff. He built a 9-dimension eval on 12 real cases: "That eval, not my intuition, told me what was working." — [Anthropic: Opus 4.7 winners](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- ARIA (2-person team, Best Use of Managed Agents; teammates met on the event Discord): they spent the entire second day in planning mode, tracked milestones and issues on a GitHub Project board, and Claude Code wrote ~80% of the lines while the humans handled domain logic and design. — [same](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- 3rd place (Maieutic) spent two days on design and technical specs before any code. — [same](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- OpenAPI mocks: Prism runs `prism mock openapi.yaml` in a single command so frontend can build before backend exists. It also runs as a validation proxy to check that real traffic conforms to the spec, and a `Prefer: code=XXX` header forces specific error responses. One author says its dynamic logic is weak compared with hand-written mocks. — [Stoplight Prism](https://stoplight.io/open-source/prism); [helpmetest.com](https://helpmetest.com/blog/prism-openapi-mock-server/); [DEV.to, raphael_jambalos (older)](https://dev.to/raphael_jambalos/develop-frontend-w-o-an-api-backend-with-openapi-3-0-and-prism-mock-server-3n3n)
- CLAUDE.md guidance: it loads into every session, so keep only what Claude can't work out from code, under ~200 lines. Don't describe architecture/file layout, since Claude reads the repo. "The single most useful line in your `CLAUDE.md` is the command that runs [the check]." If something must happen every time, make it a hook or deny rule, because CLAUDE.md is a guideline Claude may decide doesn't apply. Personal prefs go in gitignored `CLAUDE.local.md`. — [best practices](https://code.claude.com/docs/en/best-practices.md)
- Spec workflow: "Interview me until you could write the spec, then write it to SPEC.md," then start a fresh session to build from it. A reviewer subagent checks the diff against SPEC.md with "skip style"; otherwise "a reviewer that's asked to find problems will always find *something*." Ask for evidence (command output, screenshot), not "all tests pass." — [best practices](https://code.claude.com/docs/en/best-practices.md)
- Cross-session messages can't approve permission prompts or change config, and commands in them don't execute. — [cross-session messaging docs](https://code.claude.com/docs/en/cross-session-messaging.md)

### Inferences
- With an OpenAPI contract, the cheapest full loop is to generate TS types from `openapi.yaml`, have the frontend agent build against `prism mock`, and point a Prism validation proxy at the real backend for integration checks. This combination is inferred, not seen in a hackathon write-up.
- Per-writer status files beat one shared notes file, because two agents appending to one file recreates the overwrite problem.

### Gaps
- No first-hand hackathon account found using tRPC or OpenAPI codegen specifically. Evidence is for TS types / Zod / stub contracts.

## 3. Boilerplates, stacks and deploy pipelines for speed + polish

### Takeaway
Evidence from 2026 hackathon projects most often shows Next.js + Supabase + Vercel (plus Anthropic SDK). Convex/Clerk show up mainly in advice. Winners frequently used plain Vite/TS/Bun or bespoke stacks, and "polish" came from design skills, Claude Design prototyping and real-world domain data more than from a boilerplate. Hard sourcing on "fastest stack" is weak, and most of it is listicles.

### Cited Findings
- A 2026 AI Tinkerers global hackathon showcase project used Next.js 15, React 19, Supabase (Postgres + PostgREST via `@supabase/supabase-js`) and Claude. Its placement was not confirmed. — [AI Tinkerers Montreal showcase](https://montreal.aitinkerers.org/hackathons/h_ljSeASc3Wk8/showcase)
- A Vercel x Google DeepMind NYC hackathon gallery shows projects mainly on Next.js + Supabase. — [Cerebral Valley: Zero to Agent NYC gallery](https://cerebralvalley.ai/e/zero-to-agent-nyc/hackathon/gallery)
- Opinion: Clerk + Convex or Supabase so agents spend less time generating auth/DB plumbing. — [Developers Digest](https://www.developersdigest.tech/blog/new-ai-coding-stack-i-would-pick-today)
- Listicle-grade guides recommend Next.js + shadcn/ui + Supabase + Vercel + an AI SDK, claiming "Total setup time: 15 minutes" (marketing-style, no outcome data). — [Reskilll starter kit](https://blogs.reskilll.com/hackathon-starter-kit-2026-copy-tech-stack-ship-24-hours/)
- Winner stacks: Virtual Puppet Theater used Bun, Vite, TypeScript, MediaPipe (WASM), Three.js, a WebSocket server, the Anthropic SDK, Web Speech API, and ElevenLabs with a browser speech fallback. A screenshot feedback loop refined spatial output. — [Anthropic: Opus 4.7 winners](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- Conductr (Opus 4.6 special prize): a C engine compiled to WASM keeps playback independent of AI latency, in ~4,800 LOC. — [Anthropic: Opus 4.6 winners](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
- Medkit (1st, 4.7) used a cloud voice provider instead of self-hosting. Wrench Board (2nd) prototyped in Claude Design and used Claude Code's built-in handoff from Claude Design. ARIA used Claude Managed Agents for sandboxed execution and session persistence. — [Anthropic: Opus 4.7 winners](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- Design-polish skills: **Impeccable** (Paul Bakaus) is an open-source Claude Code skill against "AI-generated frontend slop", with ~20 commands (counts vary 17-23 by source), anti-patterns, and 7 reference files. `/teach-impeccable` saves project design context, and it descends from Anthropic's frontend-design skill. **taste-skill** (Leonxlnx) is an "anti-slop" framework with 1-10 design "dials", MIT, ~15k stars per one listing (counts conflict). These are directory sources, not repos verified. — [Apidog on Impeccable](https://apidog.com/blog/impeccable-claude-code-skill); [Mintlify: pbakaus/impeccable](https://www.mintlify.com/pbakaus/impeccable); [claudemarketplaces: taste-skill](https://claudemarketplaces.com/skills/leonxlnx/taste-skill/design-taste-frontend-v1)
- Demo deploy discipline: demos run from a `prod` branch that only moves after a full off-script demo rehearsal. — [hack-kit](https://github.com/Jograh/hack-kit)

### Inferences
- Managed auth/DB (Supabase or Convex + Clerk) plus a component library (shadcn) minimizes the code agents must generate, which matters more with agents than without. No head-to-head evidence exists.
- Vercel preview deploys per branch suit two lanes (each PR gets a URL for the other human to check), but no hackathon write-up describing this was found.

### Gaps
- No sourced 2025-2026 comparison of Railway vs Fly.io vs Vercel for hackathons. No first-hand data on v0/Bolt/Lovable/Replit in winning projects. Claude Design is the only prototyping tool cited by a winner.

## 4. Pre-event preparation and rules on pre-written code

### Takeaway
Experienced winners bring a tuned agent config (commands, agents, hooks, skills), not app code. Rules vary: some events ban code written before the event (Devpost-style), others allow disclosed pre-existing code or code older than 48h. Check the specific event. Preparing accounts, API keys, deps and the stack doc beforehand is common and generally allowed.

### Cited Findings
- Affaan Mustafa won an Anthropic + Forum Ventures Claude Code hackathon (~500 selected of ~13k applicants; $15k credits) solo with zenith.chat in ~8 hours, typing no code by hand. He brought a Claude Code config built over ~10 months, later open-sourced as `everything-claude-code` with ~117k stars. It contains commands like `/plan`, `/tdd`, `/code-review`, agents with restricted tools (read-only code reviewer), lazy-loaded skills, hooks (PreToolUse/PostToolUse/SessionStart/Stop/PreCompact), and always-on rules. The account is secondhand, and counts vary by repo version. — [note.com (tatsuki)](https://note.com/nobel/n/n87abd9871ecb?hl=en); [Medium (CodeCoup)](https://medium.com/@CodeCoup/this-solo-developer-won-the-anthropic-hackathon-in-8-hours-then-open-sourced-the-entire-ai-coding-85c555ccf6ac)
- hack-kit: the lead installs agreed deps and writes `docs/STACK.md` before the event, and the prerequisites are Claude Code, `git`, a logged-in `gh`, and `jq`. — [hack-kit](https://github.com/Jograh/hack-kit)
- Rules: Devpost's rules say "all code must be written during the hackathon"; another event bars code written more than 48h before start; others allow pre-existing code if disclosed and licensed. Many 2025 events explicitly allow AI tools, and Devpost warns that "low-effort, broken, or unedited AI slop" gets disqualified. — [search summary of event rulebooks: Devpost day-zero rules](https://kelaenderkoe.pages.dev/Function-https-day-zero.devpost.com/rules); [AI Agents Assemble rules](https://www.wemakedevs.org/hackathons/assemblehack25/rules); [MLH guide](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon) (2025 material; quotes came via search snippets)
- Built with Opus 4.6 format: 500 participants, $500 API credits each, one week, judged by the Claude team, with a $100k credit prize pool. — [Anthropic: Opus 4.6 winners](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)

### Inferences
- Agent configs, skills, CLAUDE.md and an empty scaffold are generally treated as tooling, not "project code". Under strict "all code during the event" rules, a team should still scaffold from a public template at the event and disclose it.

### Gaps
- Didn't fetch the full text of specific rulebooks; the quotes come from search snippets.

## 5. What winners said mattered (Anthropic/Cerebral Valley hackathons)

### Takeaway
Across the Opus 4.6 and 4.7 winners, the repeated themes are deep domain knowledge on a real problem (often from non-professional developers), heavy upfront spec and planning time, evals and tests as the arbiter, parallel sessions split by subsystem, and the demo video taking longer than expected.

### Cited Findings
- Opus 4.6 1st (CrossBeam, CA permitting): prompted Claude Code, then had Claude write the tests; "I didn't write a single line of code." 2nd (Elisa): 30 hours, 76 commits, 39k+ LOC, 1,500+ tests in 6 days. — [Anthropic: Opus 4.6 winners](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
- Sources disagree on how many 4.6 winners were non-developers ("four out of five" vs "three out of five had no prior experience releasing software"). — [Gigazine](https://gigazine.net/gsc_news/en/20260425-anthropic-hackathon/); [note.com, masahiro8](https://note.com/masahirokurokawa/n/n7178a7a222db?hl=en)
- "It takes way longer than you think to produce a 3-minute video" (Virtual Puppet Theater, which used Hyperframes for the video). — [Anthropic: Opus 4.7 winners](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- ARIA on planning: "That's the difference between shipping ARIA in five days and shipping ARIA in five weeks." — [same](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- Off-script robustness: "a beat isn't done until it runs on the real thing", because judges try demos themselves. — [hack-kit](https://github.com/Jograh/hack-kit)

### Inferences
- These were week-long virtual events. For a 24-48h in-person event, the planning share should shrink in absolute time but not disappear (the DEV.to author spent 7 of ~150 minutes planning).

### Gaps
- No first-hand AGI House / YC / a16z hackathon write-ups with tooling detail were found in this pass.

## 6. Evaluation of the proposed plan

Plan: a shared cloud VM with two Linux users, tmux, git worktrees per side (frontend/backend), a shared notes folder for Claude-to-Claude messaging, contract-first `openapi.yaml`, GitHub as backup, and the skills ponytail, RTK, Impeccable/Taste and obra/superpowers.

### Takeaway
The skeleton (lane split, contract-first, worktrees, notes mailbox) matches what worked for others. The main gaps are: native cross-session messaging won't cross Linux users; cross-user file permissions on the notes folder and shared `.git`; port/DB/process isolation; env/deps in worktrees; a mock server plus type generation from the contract; an integration/demo branch with a gate; a deploy target; token budget; and skill overlap (superpowers' heavy process vs ponytail's minimalism).

### Cited Findings
- **Notes folder vs native messaging:** Claude Code's cross-session messaging socket is restricted per OS user, so two Linux users' sessions can't message each other natively. Messaging between the same user's sessions works. A file mailbox is therefore the right fallback across users. — [cross-session messaging docs](https://code.claude.com/docs/en/cross-session-messaging.md)
- **Mailbox format:** use one file per writer (`status/A.md`, `status/B.md`) with one-line entries and a "Requests to other session" section, read before each task, rather than a shared scratchpad, which caused "which snippet is current" confusion. — [DEV.to, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n); [DEV.to, hrekov](https://dev.to/hrekov/two-claudes-one-app-133l)
- **Worktree env:** add `.worktreeinclude` for `.env`, keep the install command in CLAUDE.md, and add `.claude/worktrees/` to `.gitignore`. `.env` can be lost at worktree exit. — [worktrees docs](https://code.claude.com/docs/en/worktrees.md); [best practices](https://code.claude.com/docs/en/best-practices.md)
- **Shared resources:** worktrees don't isolate ports or DBs, so assign fixed ports per side. Scope agent cleanup to exact paths or PIDs, never name patterns like `pkill node`. — [neurals.ca](https://neurals.ca/tech/claude/parallel-agents/); [DEV.to, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)
- **Enforce lanes with hooks, not CLAUDE.md:** a PreToolUse hook blocking edits outside your lane, plus a pre-commit check, as hack-kit does; the docs say must-never rules belong in hooks. — [hack-kit](https://github.com/Jograh/hack-kit); [best practices](https://code.claude.com/docs/en/best-practices.md)
- **Contract tooling:** `prism mock openapi.yaml` for the frontend, and the Prism validation proxy to check the real backend. — [Stoplight Prism](https://stoplight.io/open-source/prism)
- **Integration:** a `dev` integration branch that every lane merges into frequently, a compile/test gate before merge, and a separate demo/`prod` branch promoted only after a full off-script run-through. — [hack-kit](https://github.com/Jograh/hack-kit)
- **RTK:** a CLI proxy (`brew install rtk`, `rtk init -g`) claiming 60-90% token reduction on shell output (self-reported; tokens estimated as bytes/4). It only filters Bash tool calls, not Read/Grep/Glob. Beware the name collision with an unrelated crates.io `rtk`, and use `rtk gain` to verify the install. — [rtk-ai/rtk README](https://raw.githubusercontent.com/rtk-ai/rtk/HEAD/README.md)
- **obra/superpowers:** brainstorming → writing-plans (2-5 minute tasks with exact paths and verification) → subagent-driven-development (a fresh subagent per task, then spec-compliance review, then code-quality review). Installs via `/plugin install superpowers@claude-plugins-official`. It is used by the SaaSForge team and Wrench Board (2nd place, 4.7), and its skills change between releases. — [obra/superpowers README](https://cdn.jsdelivr.net/gh/obra/superpowers@main/README.md); [SaaSForge](https://saasforge.cz/blog/claude-code-agents-hackathon/); [Anthropic: Opus 4.7 winners](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- **ponytail:** a "lazy senior dev" skill (DietrichGebert/ponytail, MIT). It installs via `/plugin marketplace add DietrichGebert/ponytail` and then `/plugin install ponytail@ponytail`, and claims ~54% less code, ~20% lower cost and ~27% faster runs (self-reported benchmark on FastAPI + React). — [ponytail README](https://raw.githubusercontent.com/DietrichGebert/ponytail/master/README.md)
- **Token budget:** parallel sessions multiply spend, and subagents add requests. The SaaSForge team hit its enterprise limit twice in a week. `/usage` breaks down spend by skill, subagent and plugin. — [SaaSForge](https://saasforge.cz/blog/claude-code-agents-hackathon/); [best practices](https://code.claude.com/docs/en/best-practices.md)
- **Human gate on irreversible actions:** submissions, deploys to the judged URL, and posting stay with the humans. — [DEV.to, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)

### Inferences (gaps in the plan, not sourced as a hackathon practice)
- **Cross-user git:** two Linux users working on worktrees of one repo share a single `.git` directory, so each user needs write access to it. A shared group, `git config core.sharedRepository group`, setgid on the repo and notes dirs, and `umask 002` are the likely fixes. The simpler alternative is one clone per user, synced through GitHub. This is standard git/Linux knowledge, not verified in a hackathon source.
- **Single point of failure:** if the VM dies, both people stop. Push to GitHub often (WIP commits per lane), and make sure each laptop can run the app locally as a fallback.
- **Auth on the VM:** each Linux user logs into their own Claude account or subscription, which splits rate limits across two accounts (positive). Remote Control / cloud session reach needs a claude.ai login.
- **Skill overlap:** superpowers pushes design docs and bite-sized plans with per-task reviews, while ponytail pushes minimal code and skipping extras. Both, plus Impeccable/Taste, means many always-visible skill descriptions and possibly conflicting guidance. Pick one process skill per phase: superpowers' brainstorm and plan for the first hour, then lighter execution. Pick one design skill (Impeccable or Taste, not both) and run it on the frontend lane only.
- **Missing pieces:** a deploy target and preview URLs (e.g. Vercel for the frontend, Railway/Fly for a FastAPI backend), seed or demo data so the demo doesn't depend on live input, a screenshot/browser check loop for UI verification, a scheduled demo-video block (winners say it takes longer than expected), and a rehearsed off-script demo.
- **Contract drift:** add type generation from `openapi.yaml` for both sides and a rule that only one designated person or agent edits the contract, with the change announced in both status files.

### Gaps
- No source found evaluating Impeccable vs taste-skill output quality, or measuring RTK/ponytail independently.
- No source found on Claude Code behavior with two OS users sharing one repo.
