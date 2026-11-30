# Hackathon Rules on Pre-built Code, Templates, AI Tooling Configs and Prior Work (2024-2026)

Source-quality legend: **[FETCHED]** = I read the page directly. **[SNIPPET]** = the claim comes only from a search-result summary or snippet, or from a mirror or proxy, so verify it before quoting. Research date: 2026-11-30.

## Q1. What do major hackathons' official rules allow and forbid?

### Takeaway
There are three regimes. (1) "Started from scratch, no pre-existing work" is the strictest; Anthropic/Cerebral Valley's Opus 4.6 event and MLH's default rules use it. (2) Public libraries and boilerplate are allowed but project-specific prior code is not; this is the ETHGlobal and Devfolio pattern. (3) The Devpost-sponsor pattern allows "new, or significantly updated" work and requires a disclosure. Almost every regime permits public open-source libraries and frameworks. MLH, for one, explicitly bans the loophole of open-sourcing your own pre-written code so you can reuse it.

### Cited Findings
**MLH (default competition rules, GitHub `MLH/mlh-hackathon-rules`) [FETCHED]**
- Rule 5: "All work on a project should be done at the hackathon." — [MLH Rules.md](https://github.com/MLH/mlh-hackathon-rules/blob/master/Rules.md)
- Rule 6: "Teams can use an idea they had before the event." Rule 7: "Teams can work on ideas that have already been done." Rule 8: "Teams can work on an idea that they have worked on before (as long as they do not re-use code)." — [MLH Rules.md](https://github.com/MLH/mlh-hackathon-rules/blob/master/Rules.md)
- Rule 9: "Teams can use libraries, frameworks, or open-source code in their projects." The same rule says that building a project in advance and open-sourcing it just so you can reuse it at the event is against the spirit of the rules and not allowed. — [MLH Rules.md](https://github.com/MLH/mlh-hackathon-rules/blob/master/Rules.md)
- Rule 10: "Adding new features to existing projects is allowed," but "Judges will only consider new functionality introduced or new features added during the hackathon." — [MLH Rules.md](https://github.com/MLH/mlh-hackathon-rules/blob/master/Rules.md)
- Rule 11: teams must stop hacking when time is up. Small bug fixes after the deadline are OK; new features are not. Rule 13: "Teams can be disqualified from the competition at the organizers' discretion." — [MLH Rules.md](https://github.com/MLH/mlh-hackathon-rules/blob/master/Rules.md)
- MLH Organizer Guide, suggested rules: "You may not work on your project before the event... This means that you should not be reusing code from previous projects." Also: "You may use publicly available frameworks, but you need to list said frameworks in a readme." — [MLH Guide: Rules for your hackathon](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)

**Anthropic / Cerebral Valley, "Built with Opus 4.6: a Claude Code hackathon" (Feb 10-17, 2026)**
- The official event page I fetched states only: "Maximum team size is two." It also says applications are required and gives the dates Feb 10, 12:00 PM to Feb 17, 10:00 AM EST. It does not show the open-source or new-work rules (they may sit in a rules tab or in the participant portal). — [Cerebral Valley event page](https://cerebralvalley.ai/e/claude-code-hackathon.md) [FETCHED]
- A participant's repo includes a copy of the rules, which says it was pasted 2026-02-11 from the official event page. **[MIRROR, so treat as secondary]**
  - Rule 1, Open Source: "Everything shown in the demo must be fully open source" (backend, frontend, models, other components), under an approved OSS license.
  - Rule 2, New Work Only: "All projects must be started from scratch during the hackathon." No pre-existing work.
  - Rule 3: up to 2 members; solo entries OK.
  - Rule 4, Banned: projects can be disqualified for violating legal, ethical or platform policies, or for using code, data or assets without the rights to them.
  - Submission: a demo video of 3 minutes or less (YouTube or Loom), a public repo or link, and a 100-200 word summary, submitted on the CV platform.
  - Judging (stage 1, async, 6 Anthropic judges): Demo 30%, Impact 25%, Opus 4.6 Use 25%, Depth & Execution 20%.
  - — [HF mirror of hackathon-rules.md](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md) [FETCHED, mirror]
- Format: 500 selected participants, $500 in API credits each, one week to build with Claude Code; about 13,000 applicants. — [Claude blog: Opus 4.6 winners](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon) [SNIPPET]; [NewsBytes](https://www.newsbytesapp.com/news/science/anthropics-1st-global-hackathon-draws-13000-applicants/tldr) [SNIPPET]

**Anthropic / Cerebral Valley, "Built with Opus 4.7" (Apr 21-27/28, 2026)**
- The event page says: virtual; "Maximum team size is two"; Apr 21, 12:00 PM to Apr 27, 2:00 AM EDT. The fetched page states no open-source or new-work rules. — [Cerebral Valley 4.7 page](https://cerebralvalley.ai/e/built-with-4-7-hackathon.md) [FETCHED]
- 500 builders, up to $100k in API credits, applications closed Apr 19. — [Cerebral Valley on X](https://x.com/cerebral_valley/status/2045249129950097535) [SNIPPET]
- The winners post lists no formal rules. One winner (ARIA, "Best Use of Claude Managed Agents") had been developing the idea and "most of its architecture" before the hackathon and still won. The second-place entry (Wrench Board) was a separate project from its author's existing RepairMind platform. — [Claude blog: Opus 4.7 winners](https://www.claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon) [FETCHED]
- A later "Claude Opus 4.8 Build Day hackathon" exists (winners post found), but I did not read its rules. — [Claude blog: Opus 4.8 Build Day winners](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon) [SNIPPET]

**ETHGlobal [SNIPPET; ethglobal.com returned HTTP 403 when fetched]**
- ETHGlobal Istanbul and Unite DeFi: you may use public libraries or boilerplate, but pre-existing project-specific code, designs or assets are not allowed. — [ETHGlobal Istanbul start](https://ethglobal.com/events/istanbul/info/start); [Unite DeFi start](https://ethglobal.com/events/unite/info/start)
- ETHOnline 2023: prior project code is not allowed beyond public libraries or starter kits. Projects built before the event may still take part but are not eligible for partner prizes or the Finalist category. This is a soft penalty, not an outright ban. — [ETHOnline 2023 details](https://ethglobal.com/events/ethonline2023/info/details)

**Devpost standard sponsor rules (template language; pages read via mirrors or snippets) [SNIPPET]**
- A common clause: projects must be "newly created by the Entrant or, if the project was created by the Entrant prior to the Hackathon Submission Period, must have been significantly updated after the start of the Hackathon Submission Period." Some versions require a written explanation of the update on the submission form (e.g. TRON Grand Hackathon). — [TRON Grand Hackathon rules](https://www.newsfilecorp.com/redirect/YzojpFavnk)
- A looser variant (LMA EDGE) lets projects be newly created or existing before the submission period. — [LMA EDGE rules mirror](https://kelaenderkoe.pages.dev/patterns-https-lmaedgehackathon.devpost.com/rules)
- A stricter variant (Global Engineering Hackathon) allows pre-existing code, templates or libraries, but the core idea and implementation must be developed during the event. — [mirror](https://reading.serenaabinusa.workers.dev/readme-https-global-engineering-hackathon.devpost.com/rules)

**Google, Gemini 3 Hackathon (Devpost, deadline about Feb 10, 2026) [SNIPPET]**
- The Devpost listing says the challenge is strictly for NEW applications using the Gemini 3 API. Submissions need a public AI Studio link or a public code repo. — [gemini3.devpost.com (proxy)](https://round-lake.dustinice.workers.dev/https/gemini3.devpost.com); [Orendra write-up](https://orendra.com/blog/the-gemini-3-hackathon-2026-a-deep-dive-into-deadlines-rules-and-developer-opportunities/)

**Builder.io "Agent-Native Hackathon" (deadline Nov 9, 2026) [FETCHED]**
- "Submit original work or meaningful new development completed during the Hackathon, beginning October 27, 2026." Entrants must "Identify pre-existing work, templates, libraries, third-party assets, and what changed during the event." "A noncompliant or unverifiable entry may be disqualified." Prizes from a disqualified entry go to "the next highest-ranked eligible entry." — [Builder.io rules](https://www.builder.io/hackathon/rules)

**Devfolio (platform guide) [FETCHED]**
- "Unless otherwise specified, hackers are required to start their projects when the event begins." Submitting "a modified version of a pre-existing project" is not allowed. Continuing older work requires pre-approval and makes you "ineligible for prizes." Open-source libraries, starter templates and specs designed in advance are permitted. — [Devfolio judging guide](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)

**lablab.ai [SNIPPET]**
- No global prior-code rule was found. The lablab rule book says each event's form and page take priority. One event (AutoGPT Arena Hacks) explicitly allowed participants to "begin with an existing agent or start fresh." `lablab.ai/hackathon-rules` now 301-redirects to starfieldlabs.ai, so I could not read the rule book. — [lablab rules (redirected)](https://lablab.ai/hackathon-rules); [AutoGPT Arena Hacks](https://lablab.ai/ai-hackathons/autogpt-arena-hacks)

**Other examples [SNIPPET]**
- HackRU Spring 2025: a hack found to have been made before hacking started, or for another hackathon, is automatically disqualified. — [HackRU S25 on DoraHacks](https://dorahacks.io/hackathon/hackru-s25/detail)
- USAII: lists "pre-existing or substantially pre-developed projects" as grounds for disqualification and may reassign revoked awards. — [USAII rules PDF](http://aihackathon.usaii.org/content/docs/hackathon_rules_prize_distribution_guidelines.pdf)

### Inferences
- Open-source starters such as create-next-app or shadcn are allowed in every regime found. MLH requires listing frameworks in the README, and Builder.io requires a disclosure.
- A private pre-written app, or your own code open-sourced just before the event, is forbidden under MLH Rule 9, ETHGlobal, Devfolio and the Opus 4.6 rules. Under the Devpost "significantly updated" template it is allowed only with disclosure, and only the new work is judged.
- Ideas, specs and research done in advance are explicitly allowed by MLH Rules 6-8 and the Devfolio guide ("specs designed in advance"). The Opus 4.7 ARIA winner had pre-developed its architecture. Design assets are explicitly forbidden only by ETHGlobal ("project-specific... designs, or assets").
- AI agent configs (CLAUDE.md, skills, hooks, subagents): no rulebook I found names them. Generic, reusable, publicly available tooling looks most like a "library or framework." Project-specific agent configs written in advance, which in effect encode the app's design, risk being treated as pre-existing project work, especially under "started from scratch" rules. This is my inference, not a quoted rule.

### Gaps
- I could not reach the official Opus 4.6 or 4.7 rules tabs on cerebralvalley.ai; the 4.6 text comes from a participant's mirror. I found no OpenAI hackathon rules (an OpenAI "build week winners" page exists but was not read). TreeHacks, CalHacks and HackMIT rule text did not surface; most are MLH member events and probably inherit MLH rules, but I did not verify that.

## Q2. Disclosure, verification (git history), and real disqualification cases

### Takeaway
Verification is mostly done by inspecting the repo, plus self-disclosure on the submission form. Devfolio explicitly flags single-commit or suspicious repos. Prize consequences vary: some organizers pass the prize to the next team, others withdraw it. Publicly documented, named cases of disqualification for prior work are rare in what I found.

### Cited Findings
- Devfolio: "You must use version control throughout the hackathon." "Submissions with a single commit or suspicious repo activity may be disqualified unless verified." Sharing source code at submission is how organizers confirm work wasn't started before the event. — [Devfolio guide](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1) [FETCHED]
- Builder.io: rankings are provisional until verified; an "unverifiable entry may be disqualified." — [Builder.io rules](https://www.builder.io/hackathon/rules) [FETCHED]
- Devpost-template events often require a written explanation of what was updated during the window if the project existed before. — [TRON rules](https://www.newsfilecorp.com/redirect/YzojpFavnk) [SNIPPET]
- On revoked prizes, Qollab withdraws the award without reassigning it, whether before or after the announcement. Builder.io and USAII reassign it to the next-ranked team. — [Qollab terms](https://qollab.xyz/programs/hackathon/terms) [SNIPPET]; [Builder.io](https://www.builder.io/hackathon/rules) [FETCHED]
- Anecdote only: an AGI Hunt article reportedly describes a participant disqualified for using code written before the event and told to start over. The page body did not load, so the event and details are unverified. — [AGI Hunt](https://agihunt.info/en/p/1a21706206d6faba2c94d011037) [SNIPPET, unverified]
- A counter-example to strict enforcement: the Opus 4.7 ARIA winner openly said it had pre-developed the idea and architecture. — [Claude blog 4.7 winners](https://www.claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon) [FETCHED]

### Inferences
- Judges' practical checks are the first commit timestamp against the event start, the commit cadence (one big commit is a red flag), and the README or submission disclosures. A repo created after kickoff, with incremental commits, is the strongest defense.

### Gaps
- I found no verified, named, 2024-2026 case of prize revocation for prior work at a major event (MLH, ETHGlobal, Anthropic). Reddit and HN threads were not reached within the tool budget.

## Q3. Rules on AI-assisted coding itself

### Takeaway
AI coding is widely allowed, and Anthropic's events require it (Claude Code). MLH's guide requires disclosing AI use and threatens disqualification if it isn't credited.

### Cited Findings
- MLH Guide: "You may use LLM/ChatGPT/AI, but must state how you did so in your Devpost submission." "You must credit any tools used and be clear on what you made and what was generated by having a detailed readme." "Your project should not be a reskin of an existing AI tool." "If you do not credit your AI usage, you will be disqualified and reported to cheating@mlh.io." — [MLH Guide](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon) [FETCHED]
- Anthropic/CV: the events are framed as "show us what you can build in one week with Claude Code." 25% of the 4.6 judging weight was creative use of Opus 4.6. — [CV 4.6 page](https://cerebralvalley.ai/e/claude-code-hackathon.md) [FETCHED]; [HF mirror](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)
- Builder.io doesn't regulate AI tools, but its Innovation criterion penalizes "adding AI without a clear purpose." — [Builder.io rules](https://www.builder.io/hackathon/rules) [FETCHED]

### Gaps
- I did not verify AI-use disclosure rules for Devpost's standard template, ETHGlobal, Google or OpenAI events.

## Q4. Practical safe-preparation guidance

### Takeaway
Prepare everything that isn't the project itself: accounts, keys, billing, environments, public generic tooling, ideas and specs. Start the project repo at kickoff, commit often, and disclose every pre-made or third-party piece in the README.

### Cited Findings (rule bases for each practice)
- Ideas, specs and research are allowed (MLH Rules 6-8; Devfolio "specs designed in advance"). — [MLH Rules.md](https://github.com/MLH/mlh-hackathon-rules/blob/master/Rules.md); [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)
- Public libraries and starter kits are allowed; list them in the README. — [MLH Guide](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon); [ETHGlobal Istanbul](https://ethglobal.com/events/istanbul/info/start) [SNIPPET]
- Don't open-source your own pre-built app to launder it; MLH explicitly bans this. — [MLH Rules.md](https://github.com/MLH/mlh-hackathon-rules/blob/master/Rules.md)
- Disclose pre-existing work, templates, libraries, third-party assets and what changed during the event. — [Builder.io](https://www.builder.io/hackathon/rules)
- Use version control throughout; avoid single-commit repos. — [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)
- Under Anthropic's 4.6-style rules, everything in the demo must be open source under an approved license, and you need the rights to all code, data and assets. — [HF mirror](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)

### Inferences (recommended checklist; not quoted rules)
- **Before:** create accounts, API keys and billing; get CLIs and deploy targets working; install your personal, generic Claude Code setup (global skills, hooks, subagents that are not project-specific); put any reusable starter in a public repo, dated well before the event, that is generic rather than shaped to your idea; keep idea notes and specs as documents.
- **At kickoff:** `git init` a fresh repo. Copy in your agent configs as a first, labeled commit ("import personal tooling config from <public repo URL>") so the provenance is visible. Commit small and often.
- **README "Prior work and tools" section:** list frameworks and templates (with links), AI tools and how you used them, any pre-event assets or specs, and state that all app code was written during the window.
- **When rules are ambiguous** (e.g. "from scratch" and agent configs), ask the organizers in Discord before the event and screenshot the answer.

### Gaps
- No organizer has ruled on CLAUDE.md, skills, hooks or subagent configs specifically. This is the biggest unresolved risk area.
