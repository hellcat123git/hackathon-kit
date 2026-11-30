# Build the demo, not the infrastructure

Agents now ship working code for nearly every team, so in 2026 hackathons are won on **problem choice, a live demo that lands in the first 30 seconds, and narrow scope done completely**. Typing speed no longer decides it. At two 2026 internal hackathons judged by Semgrep's co-CTO, "every project was a hit", and the winners were the ones that "built the right thing" ([Semgrep](https://semgrep.dev/blog/2026/the-ai-hackathon-effect)). A judge of three July 2026 events called a live-running demo "the single largest score differentiator" ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). The recent Anthropic Claude Code hackathon winners were domain insiders (a physician, a repair technician, a teacher) who spent heavily on specs and evals before writing code, then ran several Claude Code sessions split by subsystem ([Claude blog](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)). This team's plan has the right skeleton: lanes, contract-first `openapi.yaml`, worktrees and a notes mailbox. It is built almost entirely around the coding phase, though. The biggest gaps are outside it: no deploy target, no demo or video block, no integration branch or gate, no mock server, and no explicit idea or sponsor process. There are also concrete technical traps. **Claude Code's native cross-session messaging cannot cross Linux users**, two OS users sharing one `.git` will hit permission errors, and worktrees do not isolate ports or databases. The corrected setup below keeps the plan's shape and fixes those traps. Most of the setup budget moves to deployment, demo reliability and the pitch.

## Winners pick a narrow problem a judge can repeat in one sentence

Across 2025-2026 AI hackathons the pattern is consistent. Winning projects are **vertical, domain-expert systems that act and verify**, not horizontal chat tools. At "Built with Opus 4.7", 1st place Medkit had an agentic grader that scored simulated clinical encounters against published guidelines. 2nd place Wrench Board diagnosed electronics from schematics and measurements. The "Keep Thinking" winner showed its eval rising **from 74% to 81%** after adding a knowledge file drawn from interviews with the builder's carpenter father ([Claude blog](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)). OpenAI Build Week winners also leaned toward narrow problems with a clear user. One, veTriage, was already in a pilot at a vet clinic ([OpenAI](https://developers.openai.com/blog/build-week-winners)). The anti-patterns are just as consistent: the model as decoration, impact claimed without a named user, a demo hidden behind explanation, and "novelty theater" ([Beaulieu](https://dev.to/jsb-securedme/what-ai-hackathon-winners-actually-have-in-common-1kla)). Masai's example of an idea that won't stand out is "a to-do-list app with an AI wrapper" ([Masai](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)).

Sameness is the new risk. With everyone on agents, one participant reported that "almost every team in our challenge group built essentially the same thing", down to the same dark-background, blue/green-hero UI ([Devfolio summary](https://devfolio.co/blog/synthesis/)). The defenses are an insider angle and a one-sentence identity ("a tool that does X for a specific Y") written before coding and used to check scope. "Three features and no center" loses even when it is technically stronger ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). Browser Use's founding engineer adds that personal problems work because "you are the first user", which answers the judge's first question ([Browser Use](https://browser-use.com/posts/how-to-win-hackathons)).

Prize targeting follows from the idea. Do not bend the idea to fit sponsors. Practitioners converge on **one main track plus 2-3 sponsor prizes**, each with a non-trivial integration in the core path and its own paragraph in the submission ([AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)). ETHGlobal caps partner prizes at three, and partners judge asynchronously, seeing only the projects that opted in ([ETHOnline 2023](https://ethglobal.com/events/ethonline2023/info/details)). Sponsor reps are the cheapest de-risking tool at the event. John Kim asked a sponsor at TechCrunch Disrupt whether a feature would win, got a yes, and scrapped six hours of work to pivot ([Push To Prod](https://getpushtoprod.substack.com/p/how-to-win-hackathons)). The rubric itself rewards model depth. The Opus 4.6 rubric weighted **Demo 30%, Impact 25%, Opus Use 25%, Depth & Execution 20%** ([rules copy](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)), so at an AI-company event the sponsor model should be load-bearing. Remove it and the product should break.

The filter this team should apply to every candidate idea has six tests:

1. It has a one-sentence "X for specific Y" identity.
2. The AI is load-bearing.
3. The aha moment lands within 60 seconds.
4. The core does not depend on a flaky external service or a particular person being online.
5. One of the two of you has insider knowledge of the domain.
6. It does not look like the default AI landing page.

Tests 3 and 4 come from Masai's validation tests ([Masai](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)). The others are synthesized from the judge and winner sources above.

## Scope to one real vertical slice, because the 2026 bar for mocks has risen

"Build the demo, not the product" still holds, but the tolerance for fakery has shrunk. In 2022, "ship it" carried an asterisk for mocked interfaces and hardcoded data. In 2026, Semgrep saw every team ship working code with real data ([Semgrep](https://semgrep.dev/blog/2026/the-ai-hackathon-effect)). The working rule: mock what is not central (payments, auth, data feeds, secondary screens), and never mock the core claim, because "mocking core functionality hurts the project" ([Browser Use](https://browser-use.com/posts/how-to-win-hackathons)). The hack-kit repo puts it as "cut scope, never fake it" ([hack-kit](https://github.com/Jograh/hack-kit)). Judges reward named weaknesses. **Admitting a limitation raised scores**, while claiming nothing breaks and blurring what was built during the event both cost points ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)).

The checkpoints are the same across sources. Lock the idea within 1-2 hours; one 24h team lost nearly two hours just choosing ([DEV](https://dev.to/47sathwik_sureshshetty_/from-template-troubles-to-top-10-my-24-hour-hackathon-journey-4bck)). Have a skeleton that takes one input and produces one output by about **25%** of the time ([Masai](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)). Have one end-to-end path on the real deploy by **50%** ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). Feature-freeze 2-3 hours before a 24h deadline ([Builderbase](https://intercom.help/builderbase/en/articles/14836126-builder-s-guide-ch-13-surviving-an-overnight-hackathon)). Submit at least 30 minutes early ([Masai](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)). The single most effective scoping device is synthesized from these sources rather than quoted from any of them: **write the 90-second demo script before coding, then build exactly what the script touches.** Agents make it cheap to build things outside the script. That is a reason to be stricter, not looser.

Sleep is a real disagreement. Builderbase says "sleep wins" over one more feature and recommends deciding the sleep plan around 7pm, staggering sleep, and leaving handoff notes ([Builderbase](https://intercom.help/builderbase/en/articles/14836126-builder-s-guide-ch-13-surviving-an-overnight-hackathon)). Browser Use still advocates the all-nighter ([Browser Use](https://browser-use.com/posts/how-to-win-hackathons)). With agents, the scarce resources are human judgment, review and integration debugging, and those degrade with fatigue while agent throughput does not. That tips the balance toward staggered 3-4 hour blocks, with agents running long, low-risk tasks such as tests, UI variants and seed data overnight. No source has outcome data either way.

## Parallel agents fail on shared resources more than on git

The current mainstream pattern is **one Claude Code session per independent chunk, isolated by worktrees or strict folder "lanes"**. Anthropic support calls running 3-5 sessions in parallel, each in its own worktree, "the biggest productivity unlock" ([Claude support](https://support.claude.com/en/articles/14554000-claude-code-power-user-)). Medkit was built across four sessions split by subsystem, and Wrench Board ran 5-6 agents during debugging ([Claude blog](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)). Both were solo builders on week-long events. A team that capped a rewrite with a hackathon week (140+ PRs) stated the rule that matters most: "Decompose the work into chunks that don't share state." Even so, they **exhausted their enterprise token limit twice** ([SaaSForge](https://saasforge.cz/blog/claude-code-agents-hackathon/)). For a 24-48h event, 2-4 sessions per person is a realistic ceiling.

The documented failures are mostly not merge conflicts. In an MLH Hack Day write-up, two sessions shared a folder with no branches and were kept apart by an ownership table. Session B still deleted A's temp browser profiles and killed browser processes by name pattern. Another agent closed a browser holding an unsaved, agent-filled submission form ([DEV, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)). Worktrees isolate files, but not ports, databases, browser profiles or processes ([neurals.ca](https://neurals.ca/tech/claude/parallel-agents/)). A fresh worktree also lacks gitignored files like `.env` and has no installed dependencies, and gitignored files can be lost when the worktree session exits. `.worktreeinclude` copies listed files into each new worktree ([Claude Code worktrees docs](https://code.claude.com/docs/en/worktrees.md)).

Coordination works best with four pieces. The first is a **frozen contract** changed only through an explicit protocol, built against a stub first. In the MLH write-up, the UI ran against a mock returning fake data after 1.5 seconds, then switched to the real engine via one constant. The second is **per-writer status files**: `status/A.md` and `status/B.md`, each written only by its owner, read before every task, with a "Requests to other session" heading ([DEV, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)). A single shared scratchpad left both sessions unsure "which snippet was current" ([DEV, hrekov](https://dev.to/hrekov/two-claudes-one-app-133l)). The third is **hooks rather than prose** for rules that must never be broken. The Claude Code docs say CLAUDE.md is a guideline Claude may decide doesn't apply, and that "the single most useful line in your `CLAUDE.md` is the command that runs [the check]" ([best practices](https://code.claude.com/docs/en/best-practices.md)). The fourth is **branch discipline**. hack-kit uses `lane/<name>` → `dev` (integration, compile-gated) → `prod`, and `prod` moves only after the full demo has been performed "and poked at off script" ([hack-kit](https://github.com/Jograh/hack-kit)). For OpenAPI specifically, `prism mock openapi.yaml` gives the frontend a server in one command. Prism's validation-proxy mode checks real backend traffic against the spec ([Stoplight Prism](https://stoplight.io/open-source/prism)).

## What the current plan gets wrong, and what it is missing

The plan's choices are mostly sound, but several rest on assumptions the evidence contradicts. The table maps each element to what the sources say and the fix.

| Plan element | Verdict | Why | Fix |
|---|---|---|---|
| Shared notes folder for Claude-to-Claude messaging | **Keep, restructure** | Native `SendMessage`/`/peers` messaging is "restricted to your operating-system user ... on a shared machine another user's sessions can't deliver to it" ([messaging docs](https://code.claude.com/docs/en/cross-session-messaging.md)), so a file mailbox is the only option across two Linux users. One shared file causes "which snippet is current" confusion. | One file per writer (`status/fe.md`, `status/be.md`), plus `DECISIONS.md` written by humans only. Group-writable, setgid directory. Use native messaging only between one user's own parallel sessions. |
| Two Linux users + git worktrees of one repo | **Change** | Worktrees of one repo share one `.git`, so two OS users need write access to the same object store. No source documents Claude Code with two OS users on one repo (a standard git/Linux inference). | **One clone per user**, integrated through GitHub `dev`. Use `claude -w` worktrees only *within* a user for extra parallel sessions. |
| Worktree per side | **Keep, harden** | Missing `.env`/deps, and ports and DBs are not isolated ([worktrees docs](https://code.claude.com/docs/en/worktrees.md); [neurals.ca](https://neurals.ca/tech/claude/parallel-agents/)). | `.worktreeinclude` for `.env`, install command in CLAUDE.md, `.claude/worktrees/` in `.gitignore`, fixed port ranges per user, separate DB/schema per user. |
| Contract-first `openapi.yaml` | **Keep, complete** | The contract alone does not unblock the frontend or catch drift. | Single owner (backend person). Changes announced in both status files. `prism mock` for frontend, `openapi-typescript` codegen on both sides, Prism proxy against the real backend at each checkpoint. |
| GitHub as backup | **Upgrade to integration** | Backup alone has no gate and no demo branch. The VM is a single point of failure. | `lane/fe`, `lane/be` → `dev` (CI build + contract check) → `prod` (promoted only after an off-script run). Push WIP at least hourly. Both laptops able to run the app locally. |
| tmux | Keep | Fine for persistence. | Shared read-only tmux session for watching each other's agents is optional. |
| Superpowers | **Scope to planning** | Brainstorm → bite-sized plans → subagent-per-task with two reviews ([README](https://cdn.jsdelivr.net/gh/obra/superpowers@main/README.md)). Used by Wrench Board and SaaSForge, but subagents cost tokens and can be *slower* ([best practices](https://code.claude.com/docs/en/best-practices.md)). | Use brainstorm and writing-plans in hours 1-3. Use subagent-driven development only for well-specified backend chunks. Avoid it during the last 6 hours. |
| ponytail | Keep | Its minimal-code bias suits a demo. Its benefit claims (~54% less code, ~20% lower cost) are self-reported ([README](https://raw.githubusercontent.com/DietrichGebert/ponytail/master/README.md)). | Default during execution. It pulls against Superpowers' process weight, so tell each agent which one governs the current phase. |
| Impeccable *and* Taste | **Pick one** | Overlapping "anti-slop" design guidance. No comparison of output quality exists ([Apidog](https://apidog.com/blog/impeccable-claude-code-skill); [claudemarketplaces](https://claudemarketplaces.com/skills/leonxlnx/taste-skill/design-taste-frontend-v1)). | One design skill, frontend lane only. Run it after the hero flow works, not before. |
| RTK | Keep, verify | Claims 60-90% token savings on shell output (self-reported). It filters only Bash, not Read/Grep. There is a name collision with an unrelated crates.io `rtk` ([README](https://raw.githubusercontent.com/rtk-ai/rtk/HEAD/README.md)). | Install via brew, confirm with `rtk gain`. Don't count on it to save tokens. |

The **missing pieces** matter more than the corrections. The plan has no deploy target or production URL, and AgentRel insists on a stable deploy, not localhost ([AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)). There is no lane enforcement beyond intent. There is no seed data, reset script or LLM-response cache. There is no screenshot or browser check loop for UI verification; Virtual Puppet Theater used a screenshot feedback loop ([Claude blog](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)). There is no eval, which MaestrIA called the arbiter: "That eval, not my intuition, told me what was working" ([same](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)). The plan sets no token budget. It assigns no owner for sponsors, timekeeping or the pitch. And it has no scheduled video block, even though one winner warned that "it takes way longer than you think to produce a 3-minute video" ([same](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)).

One more rule is a safety matter as much as a process one: **agents prepare irreversible actions, and a human presses the button.** That covers submission forms, promotions to the judged URL and anything posted publicly ([DEV, kielltampubolon](https://dev.to/kielltampubolon/two-claude-code-sessions-one-folder-no-merge-conflicts-how-i-split-a-hackathon-build-between-ai-3d5n)).

## The first 30 seconds and a backup video decide the demo

Judging slots are short. MLH recommends 4 minutes per project, broken down as **2 minutes of presentation and demo, 1 minute of Q&A and scoring, and 1 minute for judges to move on**. Finalists get about 3-5 minutes on stage ([MLH](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)). AI-company events increasingly score a ≤3-minute video asynchronously before any live round. Opus 4.6 did exactly that ([rules copy](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)), so the video does most of the first-round scoring. Kurbaitaev says the opening 30 seconds is "where the score is largely set" ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). Devpost wants the app on screen within 10 seconds and a split of roughly 15 s problem, 2 min app, 30 s build and next steps ([Devpost](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)). The sources disagree on how to open. Kurbaitaev saw personal-story openers lose ground, while AngelHack and RevenueCat recommend opening with a recognizable frustration ([AngelHack](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/); [RevenueCat](https://www.revenuecat.com/blog/engineering/how-to-win-shipaton-part-4-pitching-your-app)). A one-sentence persona-plus-pain anchor satisfies both: "Maria, a night-shift nurse, spends 40 minutes per shift on handoff notes. We built X, which does it in 30 seconds. Watch."

Demo reliability is treated as non-negotiable. Venue Wi-Fi failed at most events Kurbaitaev judged. AngelHack says to record a clean run the night before and use local fixtures instead of live calls ([AngelHack](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/)). An LLM-demo runsheet from 2026 adds several more steps:

- Cache responses keyed on prompt, model and params.
- Keep a local-model fallback.
- Keep a spare API key.
- Rehearse on a clean machine.
- Keep a 60-second recording on a hidden desktop to switch to silently ([Atlas](https://laoujin.github.io/Atlas/research/2026-06-09-evals-vibes-don-t-scale-a-complete-technical-session-blueprint/live-regression-demo-design/)).

Honesty matters here as well. A cached answer shown as live is "worse than no answer" ([fallbacks guide](https://tonyx1998.github.io/modern-ai-engineer-guide/docs/patterns/pattern-fallbacks)), and judges ask what is real versus mocked. Slides barely help. Expo judging uses none, and the most anyone recommends is one opening slide ([AngelHack](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/)).

For Q&A, prepare five answers:

- Who exactly is the user?
- What was built during the event, and what was reused?
- What is real and what is mocked?
- What breaks first?
- Why this model, and how did you check output quality?

The sources for these are [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l) and [AngelHack](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/). Pick the clearest explainer as presenter at kickoff, not necessarily the lead engineer. Memorize 4-5 transitions rather than the whole script. On the submission page, keep Devpost's template headings, and write one section per sponsor prize ([Biggin](https://dev.to/jacklynbiggin/how-to-make-your-devpost-submissions-not-suck-37i0)).

## The winning playbook

### Pre-event checklist (T-7 days to T-0)

| When | Item | Owner |
|---|---|---|
| T-7d | Read the rules for AI policy, prior-code policy (Devpost-style "all code during the event" vs disclosed reuse), team cap, video length, repo/open-source requirements and judging format (expo, stage, or async video) | B |
| T-7d | Map the rubric: write one planned demo moment per criterion | B |
| T-5d | Research sponsors: API, prize, rep names, what they've publicly asked for. Shortlist 3. Research judges' backgrounds. | B |
| T-5d | Shortlist 3-5 ideas. Each gets a one-line identity, an aha moment, a sponsor fit and the six-test filter. Ideation before the event is allowed under MLH rules ([MLH](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)). | A+B |
| T-3d | Provision the VM: two users, `hack` group, notes dir, tmux, Node/Python, `gh`, `jq`, Prism, `openapi-typescript`, RTK (verify `rtk gain`) | A |
| T-3d | Accounts and keys: each person's Claude subscription, sponsor API keys plus a spare key, Vercel + Railway/Fly projects linked to the GitHub org | B |
| T-2d | Agent config (tooling, not project code): CLAUDE.md template, lane hook, status-file convention, skills installed, one design skill chosen | A |
| T-2d | Dry run: scaffold a throwaway app from a *public* template, deploy both halves, hit the URL from a phone, then delete it. Time it. | A+B |
| T-1d | `docs/STACK.md` agreed (framework, DB, deploy, ports). Screen recorder installed (Screen Studio/OBS). Pitch template copied. Sleep plan agreed. | A+B |
| T-0 | Phone hotspot, chargers, display adapter, laptops able to run the app locally if the VM dies | A+B |

### Role split

| | Person A: core builder (backend lane) | Person B: product and demo owner (frontend lane) |
|---|---|---|
| Owns | Backend, AI/agent pipeline, hero capability, `openapi.yaml`, evals, seed data generator | Sponsor conversations, timekeeping, frontend, deploy, demo script, video, Devpost/README, pitch |
| Agents | 2-3 sessions: pipeline, API, tests/eval (read-only reviewer on a cheaper model) | 2 sessions: UI (with the design skill), docs/submission |
| Must personally understand | The core ~20% that judges will probe ([Masai](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)) | Every click in the demo path |
| On stage | Driver + technical Q&A | Narrator (if the clearer speaker; otherwise swap) |
| Final call on | Technical cuts | Scope and the idea-lock tiebreak |

### Hour-by-hour: 24 hours

| Hour | Both | A (backend) | B (frontend/product) |
|---|---|---|---|
| 0-1.5 | Walk the sponsor booths: "What would you love to see built?" "Would X qualify?" **Hard stop on debate at 1.5.** | | |
| 1.5-3 | Lock the identity sentence, main + 2-3 sponsor tracks, and the **90 s demo script** | Superpowers brainstorm → SPEC.md, first `openapi.yaml`, commit to `dev` | Deploy hello-world FE+BE to production URLs, start `prism mock`, start the Devpost draft |
| 3-6 | | Real endpoint for the hero call (even crude), eval harness with 5-10 real cases | UI shell against the mock, generated types |
| **6** | **Checkpoint 1 (25%)**: one input → one output on the deployed URL. Prism proxy contract check. | | |
| 6-12 | | Hero AI behavior for real, sponsor integration in the core path, eval passing | Hero screen wired to the real API, seed data, apply the design skill |
| **12** | **Checkpoint 2 (50%)**: full demo path end-to-end on prod. If not, cut scope now. Confirm the sleep plan. | | |
| 12-18 | Staggered sleep: A sleeps ~13-16, B ~16-19. Agents run tests, UI variants and seed data. Handoff notes go in the status files. | Robustness of the demo path only, response cache + fixture toggle, warm-up script | Polish the hero flow, wow moment, **rough video recorded at ~18** |
| 18-21 | Promote `dev` → `prod` after an off-script run. **Feature freeze at 21.** | Bug fixes, "what breaks first" answer | README with architecture diagram, "built here vs prior" statement, sponsor sections |
| 21-23 | Record the final video twice, upload unlisted, check logged-out. Rehearse 3× (one offline, one using the backup video). | | |
| 23-23.5 | **Human submits**, ≥30 min early. Verify every link in a private window. | | |

### Hour-by-hour: 48 hours

| Hour | Milestone |
|---|---|
| 0-3 | Sponsor walk, idea lock by 3 at the latest, demo script, SPEC.md, contract v1, hello-world deploys |
| 3-12 | Skeleton and hero endpoint. **Checkpoint 1 at 12** (one input → one output on prod). |
| 12-20 | Hero behavior real, eval harness, sponsor integration in the core path |
| 20-28 | **Full night of sleep for both** (affordable at 48h). Agents run only queued, low-risk tasks. |
| 28 | **Checkpoint 2**: end-to-end on prod. Cut anything that isn't on the script. |
| 28-38 | Polish, wow moment, seed data, cache/fallbacks, **backup video recorded by 36** |
| 38-40 | Second sponsor prize deepened *only* if checkpoint 2 passed cleanly |
| **40-42** | **Feature freeze**, `prod` promoted after an off-script run |
| 42-46 | Final video ×2, Devpost page, README, 3+ timed rehearsals with an outsider |
| 46-47 | Submit ≥1 h early. Pre-demo checklist. |

### Demo and pitch script template (3 minutes; for 2-minute expo slots scale to roughly 15/85/20 s)

| Time | Beat | Script skeleton |
|---|---|---|
| 0:00-0:20 | Anchor + pain | "[Product] is [X] for [specific persona]. [Persona] currently spends [number] on [task]. Watch." The app is already on screen. |
| 0:20-2:15 | Live demo, one path | Driver runs the seeded scenario. Narrator describes what the *user* achieves and names the hidden work ("behind this, three agents just checked it against [guideline]"). Land the single wow moment before 1:00. |
| 2:15-2:45 | Proof + how | One number from the eval ("74% → 81%"-style), one sentence on the architecture, name the sponsor tech and why |
| 2:45-3:00 | Close | Identity sentence again + "what breaks first is [honest limit]; next we'd [one step]." Stop talking. |
| Q&A prep | | User? Built-here vs reused? Real vs mocked? What breaks first? Why this model and how was quality checked? |

**Pre-demo checklist:**

- Seeded DB with a reset script.
- Demo account already logged in.
- Cache toggle on, and say so if you are replaying.
- Endpoints warmed up at T-5 minutes.
- Hotspot ready.
- Backup MP4 stored locally on a hidden desktop, plus a folder of screenshots.
- Do-not-disturb on, 150% zoom, a clean browser profile.

These come from [AngelHack](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/), [Devpost](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video) and [Atlas](https://laoujin.github.io/Atlas/research/2026-06-09-evals-vibes-don-t-scale-a-complete-technical-session-blueprint/live-regression-demo-design/).

### Corrected setup

The layout keeps two Linux users and separate Claude accounts, which splits rate limits across two subscriptions. It replaces shared-`.git` worktrees with one clone per user, and it turns the notes folder into per-writer mailboxes.

```
/srv/hack/                       group "hack", chmod 2775 (setgid), both users umask 002
  notes/
    status/fe.md                 written ONLY by B's agents; read by A's before each task
    status/be.md                 written ONLY by A's agents; read by B's before each task
    DECISIONS.md                 humans only: identity sentence, scope cuts, contract changes
/home/a/app   (clone, branch lane/be)   ports 8000-8009, DB schema "be"
/home/b/app   (clone, branch lane/fe)   ports 3000-3009, prism mock on 4010
GitHub: lane/be, lane/fe -> dev (CI: build + typecheck + contract check) -> prod (deploys judged URL)
Deploy: frontend Vercel (preview URL per PR), backend Railway or Fly
```

The repo files are:

- **`CLAUDE.md`**, under ~200 lines. It holds the check command, the install command, the lane rule, "read the other lane's status file before each task, append one-line entries only to your own", and "never kill processes by name; use exact PIDs or paths".
- **`.worktreeinclude`** containing `.env`.
- **`.gitignore`** including `.claude/worktrees/`.
- **`openapi.yaml`**, edited only by A. Each change is announced in both status files plus `DECISIONS.md`.
- **`scripts/gen-types`**, which runs `openapi-typescript` and is used by both lanes.
- **`scripts/reset-demo`**, which reseeds the DB and clears the cache.
- **`evals/`**, holding 5-15 real cases and a single command that prints a score.

Lane enforcement goes in a `PreToolUse` hook rather than in prose. hack-kit does this with a Claude hook plus a git pre-commit check and CI ([hack-kit](https://github.com/Jograh/hack-kit)). A minimal sketch for `.claude/settings.json` in B's clone:

```json
{ "hooks": { "PreToolUse": [ { "matcher": "Edit|Write",
  "hooks": [ { "type": "command",
    "command": "jq -r '.tool_input.file_path' | grep -qE '/(backend|openapi\\.yaml)' && { echo 'out of lane: request it in status/fe.md' >&2; exit 2; } || exit 0" } ] } ] } }
```

Mirror the hook for A, blocking `frontend/`. Skills are used by phase:

| Phase | Skill |
|---|---|
| Hours 0-3 | Superpowers brainstorm and plan |
| Execution | ponytail |
| Frontend lane, after the hero flow works | One design skill (Impeccable *or* Taste) |
| Throughout | RTK, verified |

Budget tokens deliberately. Check `/usage` at each checkpoint, give simple subagents a cheaper model, and never let two agents loop messages at each other unattended. Unattended loops "can exchange thousands of messages" ([messaging docs](https://code.claude.com/docs/en/cross-session-messaging.md)). Finally, **only a human submits, promotes to `prod`, or posts.**

## Conclusion

Agents have moved the bottleneck. Building is no longer the hard part, so judgment is: what to build, what to cut, and how to make three minutes of video legible to a tired judge comparing you to the six demos before yours. This plan puts nearly all its sophistication into parallel coding, which is now the commodity layer. The highest-return change is to spend the first three hours on sponsor recon, an identity sentence, a demo script and a production deploy. Treat the eval and the backup video as first-class deliverables, built from the start rather than leftovers at the end.

Some of this rests on thin evidence. No source documents two OS users sharing a repo with Claude Code. Impeccable vs Taste, RTK and ponytail have only self-reported benchmarks. The hour-by-hour templates are synthesized from cited checkpoints, not taken from any organizer. Several judge notes come from single judges or search snippets of pages that could not be loaded. The most consistent signal across every source is the simplest one: **one real path, running live, explained in one sentence, with honest limits.**
