# Hackathon Idea Selection, Prize Targeting, Scoping and Time Management (24-48h, 2-person teams with AI coding agents)

Source-quality note: almost all sources are practitioner blogs, judge notes, or vendor/platform blogs from 2026 (a few undated). None are controlled studies. Platform/vendor posts (TAIKAI, Semgrep, AgentRel, Masai, lablab) have commercial interests. Numbers such as "226 projects" or rubric weights are unverified unless marked as official. The JetBrains "notes from the judging table" post (June 2026) returned HTTP 403 and could not be read in full; only search-snippet quotes from it are used.

## Idea selection: how winners pick ideas, validate them, avoid overdone ideas, and what won AI hackathons in 2025-2026

### Takeaway
Winners pick a narrow, real problem, ideally one they have personally or know from their own domain, that a judge understands in one sentence, where the AI is clearly needed and produces a visible change. Winners also design the idea around the demo and the "aha" moment. With AI agents everywhere, raw execution no longer separates teams. Product judgment, domain insight and a sharp one-line identity do.

### Cited Findings
**How winners choose**
- Build around a real problem. Personal ideas work because "you are the first user," which answers the judge's "who would use this?" question. Don't study past hackathon projects or ask "how can I be different?". Ask what you wish existed, and keep a running idea list from notes and from moments while coding when you think "this would save me time". Reagan Hsu, founding engineer at Browser Use (YC W25), Feb 27 2026. — [Browser Use](https://browser-use.com/posts/how-to-win-hackathons)
- Treat the hackathon as marketing. Sponsors want their tools showcased, judges want a compelling demo, and organizers want a story. Work backward from what the sponsor wants. At TechCrunch Disrupt the author asked a sponsor whether a specific feature would win, got a yes, and scrapped 6 hours of work to pivot. Pivot based on sponsor reactions: if they light up, continue; if they're lukewarm, change course. John Kim claims about 7-8 wins, a "close to 90%" win rate and about $40K in prizes, all self-reported, Apr 6 2026. — [Push To Prod / John Kim](https://getpushtoprod.substack.com/p/how-to-win-hackathons)
- Use an "unfair advantage" test: a real pain point from your own domain, an unusual technical combination, or an existing prototype (Web3-focused, unverified synthesis of "226 projects"). — [AgentRel how-to-win](https://agentrel.vercel.app/skills/hackathon/how-to-win)
- Pick a problem you can finish, not the most ambitious one. Three quick validation tests: (1) the core demo runs without a flaky third-party API or a particular person being online, (2) a judge understands it in under 30 seconds, (3) the "aha" moment lands in the first minute. — [Masai School 2026 guide](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)
- Masai's example of an idea that won't stand out: "a to-do-list app with an AI wrapper". — [Masai School](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)
- Winner patterns from a qualitative read of 2025 OpenAI Open Model Hackathon winners: a problem a judge understands in one sentence, behavior shown rather than slides, AI that visibly matters, an obvious audience, and "visible transformation" (physical or observable output). Anti-patterns: the model as decoration, claimed impact without a named user, the demo hidden behind explanation, judges left guessing what the AI changed, more features mistaken for clarity, and "novelty theater". Five-point self-scorecard: explainable in one minute, behavior in the demo, AI is necessary, a clear user, honest limits. The weakest of idea/execution/impact/explanation caps the score. — [Jean-Sebastien Beaulieu, DEV](https://dev.to/jsb-securedme/what-ai-hackathon-winners-actually-have-in-common-1kla)
- A judge of three July 2026 hackathons: write a one-sentence identity ("this is a tool that does X for Y") before coding and check scope against it. A specific persona beats a category ("athletes" is weak). "Three features and no center" loses even when technically stronger. Framework choice, team size, credentials and polish beyond legibility did not move scores. — [Magomed Kurbaitaev, DEV](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- Brainstorming before the event is allowed under MLH-style rules, but the build must happen during the event and reused code is disallowed. Check each event's rules. — [MLH guide (rules)](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon); [Builderbase ch.4](https://intercom.help/builderbase/en/articles/14836111-builder-s-guide-ch-04-what-to-do-before-the-event)

**Overdone ideas and AI-era sameness**
- With AI agents, "almost every team in our challenge group built essentially the same thing. Same core features, same UI aesthetic." A participant's pet peeve: the dark-background AI landing page with the same blue/green hero. These are LinkedIn and company-blog anecdotes. — [search summary of event write-ups incl. Devfolio Synthesis](https://devfolio.co/blog/synthesis/)
- At two 2026 internal hackathons judged by Semgrep's co-CTO, "every project was a hit". No slides-only teams and no demo crashes. Winners "built the right thing," not the most, and could state the problem, why existing solutions fail, and what theirs fixes in one sentence. The differentiator was product thinking, not execution. Judges could no longer credit ambition. — [Semgrep, May 22 2026](https://semgrep.dev/blog/2026/the-ai-hackathon-effect)
- One judge argued that AI-generated ideas "feel AI-ish" (single opinion). — [search snippet, dev.to judge posts](https://dev.to/amising6/what-i-learned-after-reviewing-many-ai-and-developer-projects-as-a-hackathon-judge-2g06)

**What won AI hackathons in 2025-2026 (examples)**
- Anthropic "Built with Opus 4.7" Claude Code hackathon (virtual, about 5 days, results published Jun 15 2026). Winners: 1st Medkit, a gamified clinic where residents diagnose simulated patients and an agentic grader scores against clinical guidelines, built by a physician turned engineer. 2nd Wrench Board, electronics repair diagnosis from schematic/boardview images plus symptoms, built by a self-taught repair technician. 3rd Maieutic, a teaching IDE requiring a plain-language spec and Socratic counter-questions, built by a CS teacher. Most Creative went to Virtual Puppet Theater, a webcam-tracked puppet plus an AI companion. The "Keep Thinking" prize went to MaestrIA, a home-repair photo-to-diagnosis app whose knowledge base came from interviews with the builder's carpenter father, raising its eval from 74% to 81%. Best Managed Agents went to ARIA, five agents monitoring factory machines that generate work orders. Patterns: deep domain expertise from the builder, heavy upfront planning/specs (Maieutic spent 2 days on specs, ARIA a full day planning, MaestrIA built its eval before features), and multi-agent setups. Judges' reasons were not published. — [Claude blog](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- The earlier "Built with Opus 4.6" hackathon (500 selected participants, 1 week, $100K in API credits) had winners including a personal-injury lawyer (CrossBeam, a permitting tool), a cardiologist, a roads specialist and an electronic musician. Announcement dates conflict across sources (Feb 20 vs Apr 20, 2026). — [Claude blog Opus 4.6 winners](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon); [Kael's Lab summary](https://kaels-lab.pages.dev/ai/claude-code-hackathon-winners/)
- The Claude Opus 4.8 Build Day (Jun 13 2026, in person in SF, 12 hours, 300+ builders) reportedly had winners including a Tang Dynasty architecture reconstruction and a synthetic-San-Francisco polling simulation. Partial, unverified list. — [Claude blog Build Day](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon)
- 2025 OpenAI Open Model Hackathon winners included RoboChef (turns human requests into robot-executable steps), Memory Palace (local agent for continuity of decisions and evidence), Dental Assessment GPT (domain fine-tune) and Bota (wildcard). — [Beaulieu, DEV](https://dev.to/jsb-securedme/what-ai-hackathon-winners-actually-have-in-common-1kla)
- In a Web3 dataset (unverified), "AI x Web3" is rated a "very high" win-rate signal and DAO/governance "low", because it's hard to demo in 48h. — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)

### Inferences
- In 2025-2026 AI hackathons the winning categories are vertical, domain-expert agents (medicine, repair, education, industrial maintenance, permitting, law) rather than horizontal tools such as chatbots, note apps or generic "AI assistant for X". The common thread is insider knowledge of the domain combined with a visible, checkable output (a diagnosis, a work order, a graded encounter, a physical action).
- Visible or multimodal "transformation" demos (vision on schematics or photos, webcam, robots, 3D) repeatedly show up among creative-prize winners.
- Practical filter for a 2-person team: (1) one-sentence "X for specific Y" identity; (2) the AI is load-bearing, so removing it breaks the product; (3) an aha moment in under 60s; (4) the core doesn't depend on a flaky external service; (5) you have an insider angle; (6) it doesn't look like the default dark/blue AI landing page.
- Since everyone has agents, spend the time agents save on idea quality and on upfront specs or evals. The Opus 4.7 winners spent days on these (in a 5-day event). At 24-48h, scale that to roughly 1-3 hours.

### Gaps
- No quantitative dataset of "overdone idea" frequency or loss rates (for example, the share of chatbot entries that win) was found.
- The JetBrains judging-table post (2026) was inaccessible (403).
- No primary Devpost/MLH participant guide on idea selection was retrieved.

## Prize and track targeting: stacking sponsor prizes, how many tracks, cost of sponsor APIs, talking to sponsor reps

### Takeaway
The practitioner consensus is to target one main track plus 2-3 sponsor prizes with a single project. Sponsor integrations should be non-trivial and front and center in the pitch. Talking to sponsor reps early is high-leverage because they hint at what they want and often judge. One experienced dissent says to aim for first place overall if the team is strong.

### Cited Findings
- Target 2-3 sponsor prizes plus one main track. Sponsor tracks at ETHGlobal are less competitive than the main prize. Use the SDK non-trivially, not as a single import. Talk to sponsor engineers at the event. Add a dedicated submission section on why you deserve each sponsor prize. Don't pitch sponsor judges and main judges the same way. "Shallow sponsor integrations" is a listed failure mode. — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)
- Some well-run hackathons let you apply for up to three bounties. The claim that ETHGlobal events have 20-40 sponsor prizes is unverified. — [Bitcoin.com guide](https://news.bitcoin.com/the-definitive-guide-to-winning-web3-hackathons/)
- ETHGlobal prizes require explicit opt-in at submission ("You must explicitly apply for this prize"). This is from a 2022 page, older. — [ETHGlobal ETHOnline 2022 prizes](https://ethglobal.com/events/ethonline2022/prizes)
- Partner/sponsor judging can be asynchronous and separate from main judging (ETHGlobal Unite DeFi). — [ETHGlobal Unite info](https://ethglobal.com/events/unite/info/start)
- Stack tracks. John Kim's "Alfred", a voice-controlled robot butler, covered 4 sponsor categories with one project. Build rapport so sponsors know you're using their tools, because they give hints and often judge. Put sponsor tools front and center in the pitch. — [Push To Prod](https://getpushtoprod.substack.com/p/how-to-win-hackathons)
- Talk to sponsors: they can tell you which projects are boring or innovative, and sometimes what they want built. Sponsor tech can enable things you otherwise wouldn't try (example: Convex for the backend). But "many teams chase sponsor tracks"; Hsu recommends aiming for first place, especially with a strong team. — [Browser Use](https://browser-use.com/posts/how-to-win-hackathons)
- Research sponsors and previous winners before the event, check judges' backgrounds, and check whether your idea can use sponsor products. — [Builderbase ch.4](https://intercom.help/builderbase/en/articles/14836111-builder-s-guide-ch-04-what-to-do-before-the-event)
- AgentRel's judging weights put "technical innovation with sponsor tech" at 30%. These are Web3-specific and pattern-derived, not official. — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)

### Inferences
- Cost/benefit rule: integrate a sponsor API only if (a) it does real work in the core flow or replaces something you'd otherwise build (auth, DB, vector store, voice, deploy), and (b) its prize is reachable with less than about 1-2 hours of integration. Decorative imports score poorly and add failure points.
- Pick tracks whose required tech overlaps naturally, so one architecture qualifies for several prizes. Write one short paragraph per sponsor in the submission.
- In the first 2-3 hours, ask each target sponsor rep: "What would you love to see built with your API?" and "Would X qualify?" This de-risks both the idea and the prize. It's also useful for recon because sponsor reps often judge.
- Main-prize-first versus sponsor stacking is not a binary choice. Choose a main-track idea, then pick sponsors that fit it, rather than bending the idea around sponsors.

### Gaps
- No data on expected value (win probability by number of tracks entered).
- Current 2026 ETHGlobal and Devpost rules on track caps were not verified directly.

## Scoping: MVP definition, cutting features, "build the demo not the product", vertical slice, acceptable vs unacceptable mocks

### Takeaway
Scope to one end-to-end user journey (a vertical slice) that is scripted for the demo, keep the main branch always demoable, and make the one headline capability real. Mocking non-core parts (data feeds, payments, auth, secondary screens) is fine and widely recommended. Mocking the core claim is not. Be honest about what's mocked and what was built at the event.

### Cited Findings
- Plan one specific user flow with the demo in mind, kept as short as possible. Add visual wow because judges appreciate UI even when they don't follow the technical depth. Mock only non-core parts such as data feeds, because "mocking core functionality hurts the project". Add features only if they increase wow without friction. Separate frontend and backend and mock API endpoints until you connect them. Aim for an end-to-end proof of concept, not polished code. Keep main functional and put risky changes on feature branches. — [Browser Use](https://browser-use.com/posts/how-to-win-hackathons)
- Cut ruthlessly: one happy path, polished, with no edge cases and no error handling beyond a basic retry. Mock everything except the core claimed feature. Frame gaps as deliberate scope decisions. The "one hard feature" must work on stage or in the recording. — [Push To Prod](https://getpushtoprod.substack.com/p/how-to-win-hackathons)
- Build one user journey end to end. Example scope (Web3): one contract with 3-5 functions, a frontend that calls them, one sponsor SDK, and a testnet deploy. Failure modes: scope creep, especially around hour 20; pivoting after hour 30; "coming soon" features. Priority if time runs short: working demo > README > design > extra features > tests. — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)
- Mock dependencies not central to the idea (payments, data APIs). Cache a real API response as a fallback for rate limits. Have a skeleton by the 25% mark that takes one input and produces one output, even with placeholder screens. — [Masai School](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)
- Judges reward narrow scope ("scope shows judgment"), a clear account of what was built during the event versus existing pieces, and named weaknesses (an honest answer to "what breaks first?"). They penalize over-ambition ("a platform built in 36 hours"), blurred attribution and claiming nothing breaks. Get one end-to-end path working by the halfway mark. — [Kurbaitaev, DEV](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- In the AI era, "ship it" used to carry an asterisk (mocked interfaces, hardcoded data). At 2026 events every team shipped working code with real data, so the bar for mocks has risen. — [Semgrep](https://semgrep.dev/blog/2026/the-ai-hackathon-effect)
- A demo needs a stable deploy (not localhost), a funded test wallet or test accounts, a clean browser profile, the flow tested 3 times, and backup recordings stored locally and in the cloud. — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)

### Inferences
- Acceptable mocks: seeded or demo data, auth/login, payments, third-party data feeds, notifications/email, admin screens, scale/infra, non-hero pages, and cached LLM responses as a fallback only.
- Unacceptable mocks: the core AI behavior or the "aha" output, the sponsor integration you're claiming a prize for, and any hardcoded result presented as live.
- Since competitors now ship real data, mock less than you would have in 2022. Disclose what's mocked in the README and the pitch.
- Write the 90-second demo script before coding, then build exactly what the script touches. This is the most effective way to "build the demo, not the product".

### Gaps
- No source quantified how judges penalize discovered mocks. The evidence is anecdotal.

## Time management: hour-by-hour templates for 24h and 48h, feature freeze, pitch/video timing, sleep, integration checkpoints, buffer

### Takeaway
Lock the idea within 1-2 hours. Have a working skeleton by about 25% of the time and one end-to-end path by 50%. Feature freeze 2-3 hours before the deadline in a 24h event (more in 48h). Start the demo video and pitch well before the end (one winner started 2 hours early, while others were still coding). Submit 20-30+ minutes early. Plan sleep explicitly in the evening. With agents, staggered sleep or a short sleep block is viable and better than an all-nighter for most people, though some winners still advocate all-nighters.

### Cited Findings
- 48h template (Web3): hours 0-4 lock the idea (stop debating after hour 2), create the repo, assign roles, pick 2-3 sponsor tracks, start the submission draft. Hours 4-24 build the core (contracts), deploy to testnet, make a rough frontend of the main flow. Hours 24-40 integrate end to end and record a backup demo video. Hours 40-48 finish the submission (video, GitHub, live URL), README, architecture diagram, and a 3-minute pitch. — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)
- In a 24h event, aim for a working skeleton by about hour 6, with boilerplate, deployment and account access set up beforehand where the rules allow. Rehearse a reliable demo. A typical judging slot is about 5 minutes. — [search summary of macmyths 24h workflow](https://macmyths.com/how-to-build-a-hackathon-project-in-24-hours-a-practical-team-workflow/)
- A cautionary example: one 24h team spent nearly 2 of its 24 hours choosing an idea. — [DEV, 24-hour journey](https://dev.to/47sathwik_sureshshetty_/from-template-troubles-to-top-10-my-24-hour-hackathon-journey-4bck)
- Don't debate long. One hour of idea debate in a 7-hour event is too much; someone must make the call. Start the demo video about 2 hours before the deadline while others still code. Many teams split 95% coding and 5% pitch; Kim suggests the reverse. — [Push To Prod](https://getpushtoprod.substack.com/p/how-to-win-hackathons)
- Submit early. Reserve at least 10, ideally 20, minutes for demo prep. — [Browser Use](https://browser-use.com/posts/how-to-win-hackathons)
- In the final stretch, lock the codebase, record the demo video twice, rehearse the live demo, write the README, and submit at least 30 minutes early. — [Masai School](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)
- Feature freeze: the last 2-3 hours are for freezing features, polishing the demo, rehearsing the pitch, and clicking through everything in order. "Sleep wins" over one more feature. Sleep options are a full block (example 1am-6am with an alarm), a nap (about 90 minutes for a full cycle, or about 20 minutes), or staying up if you're a night person but stopping when focus collapses. Decide the sleep plan around 7pm while everyone is clear-headed. Stagger sleep so someone keeps building, and leave handoff notes (in progress, blocked, priorities). Cut caffeine 4-5 hours before planned sleep, move hourly, eat protein and complex carbs. Mornings are for reviewing overnight work, integrating, testing the demo flow and rehearsing. Rest when you're making more bugs than you fix. — [Builderbase ch.13](https://intercom.help/builderbase/en/articles/14836126-builder-s-guide-ch-13-surviving-an-overnight-hackathon)
- Another guide puts the freeze 1 hour before the deadline, with only bug fixes and rehearsal after that. An AI-agent playbook says to cut unfinished features by hour 21 of 24 and record a backup screen capture. These are lower-authority sources from search snippets. — [search summary incl. vibehackers hackathon-ai-strategist](https://vibehackers.io/claude-code/agents/hackathon-ai-strategist-davila7)
- Dissent: pull an all-nighter for overnight hackathons because "the best ideas often come at 2 a.m." — [Browser Use](https://browser-use.com/posts/how-to-win-hackathons)
- Agents can keep working while you rest, so sleep deprivation is "less necessary" (opinion piece from the TAIKAI platform, Apr 7 2026, no data). — [TAIKAI](https://taikai.network/blog/the-death-of-hackathon-mode)
- Rehearse the first 30 seconds aloud because "the score is set there". Record a 60-second backup screen capture and keep a screenshot in case the wifi fails. — [Kurbaitaev, DEV](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)

### Inferences (synthesized templates; percentages are drawn from the cited checkpoints, specific hours are my extrapolation)
**24h template (2 people + agents), T = hours from start**
- T-1 week: research the rules, sponsors and judges; shortlist 3-5 ideas; prepare repo templates and deploy accounts if allowed.
- T0-1.5: walk the sponsor booths, ask reps what they want, lock the idea and one-sentence identity, pick main + 2-3 sponsor tracks. Hard stop on debate at T1.5.
- T1.5-3: write the 90s demo script and spec/acceptance criteria (agents work best from a spec); split frontend and backend with mocked API contracts; deploy hello-world to production URL.
- T3-6: **Checkpoint 1 (25%)**: skeleton, one input to one output, deployed.
- T6-12: build the core "aha" feature for real, with the sponsor integration in the core path.
- T12: **Checkpoint 2 (50%)**: one end-to-end path working on the deployed URL. If it isn't, cut scope now.
- Around T12-13 (evening): agree the sleep plan. Stagger 3-4h blocks, with agents running long tasks such as tests, refactors or UI variants during sleep.
- T13-19: polish the hero flow, add wow/visual layer, seed realistic data, record a first rough demo video by T18-19.
- T19-21: **Feature freeze at T21** (3h buffer); bug fixes only after that.
- T21-23: final video (record twice), Devpost/README with architecture diagram, "built at event" vs "prior" statement, per-sponsor sections, rehearse the pitch 3+ times.
- T23-23.5: submit at least 30 minutes early.

**48h template**: same structure stretched. Idea locked by T2-4, skeleton by T12, end-to-end by T24 (a full night's sleep on night 1 is affordable), integration and backup video T24-40, feature freeze about T40-42, submission and pitch T42-47, submit at least 1h early.

- With AI agents, coding throughput is less of a bottleneck. The scarce resources are human judgment, review, integration debugging and pitch quality, so a protected sleep block is likely worth more than extra hours of agent supervision while impaired.

### Gaps
- No primary, authoritative hour-by-hour 24h or 48h template from MLH, Devpost or ETHGlobal was found. The templates above are synthesized.
- No data compares sleep strategies with outcomes.

## Role split for 2-person teams, and how AI coding agents change what's feasible

### Takeaway
2-3 people is the consensus sweet spot. For 2 people, split into a builder/deep-diver who owns the core technical "aha" and a PM/presenter/integrator who owns the sponsor conversations, frontend/demo, pitch and timekeeping, both running agents. AI agents make full-stack working prototypes the baseline (even one-day events see many working builds). The bar has risen, and the differentiators are now problem choice, domain depth, the human-understood core logic and the pitch.

### Cited Findings
- Team of 2-3 is best (4 is too many, solo is hard). Typical split: frontend, backend, flexible helper. Recruit technical teammates who can speak well and will pull an all-nighter. Run many coding agents in parallel (about 5), with some assigned to planning, research, ideation and implementation. — [Browser Use](https://browser-use.com/posts/how-to-win-hackathons)
- Three roles (one person can hold several): a PM/presenter who talks to sponsors, sets direction and keeps time; a deep diver on the hardest technical problem; a generalist for integrations and gaps. Team up with people you trust; Kim reports a 100% win rate with his regular partner. Vibe coding suits hackathons because code only needs to survive a demo. Non-engineers won prizes at an Anthropic hackathon using Claude Code. — [Push To Prod](https://getpushtoprod.substack.com/p/how-to-win-hackathons)
- Roles for 2-3 people: frontend, backend + AI integration, and a presenter who owns the pitch and demo script from hour one. Over 4 people, coordination eats time. Use agents (Claude Code, Cursor, Windsurf; v0/Bolt/Lovable for the frontend; Vercel/Railway/Render for deploy) for the roughly 80% of non-differentiating work. Hand-write, or fully understand, the roughly 20% core because judges ask pointed questions about it. — [Masai School](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/)
- In a Web3 dataset, 2-person teams "dominate mid-tier events" and 3 is recommended. For 48h, roles are a contracts developer, a full-stack developer who owns the demo, and an integrations lead (sponsor SDKs, diagram, deck). — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)
- Feasibility shift: "These days... getting all of that same work done in the span of three hours." At the Portland Claude Code Hackathon, 52 teams from 120 hackers submitted working prototypes in one day (Mar 12 2026). — [Silicon Florist](https://siliconflorist.com/2026/03/12/back-in-my-day-hackathons-used-to-take-a-whole-weekend/)
- Every 2026 internal hackathon team shipped working code, polished UI and real data, and non-engineers built working tools. — [Semgrep](https://semgrep.dev/blog/2026/the-ai-hackathon-effect)
- "The floor has risen". One person with orchestrated agents claims to match a former team of 4-5, and one solo developer built a multi-agent backend plus a native iOS app in 48h (an anecdote). — [TAIKAI](https://taikai.network/blog/the-death-of-hackathon-mode)
- Opus 4.7 hackathon winners used multi-agent Claude Code modes and Managed Agents, and paired domain expertise (physician, repair technician, teacher, carpenter's son) with Claude doing the coding. Medkit was built across four Claude Code sessions. — [Claude blog](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- In the Opus 4.6 hackathon, the lawyer winner's workflow was to prompt Claude Code for features, then have Claude write the tests. — [search summary of Claude blog Opus 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)

### Inferences
- Recommended 2-person split with agents:
  - Person A, "Core builder": owns the backend, the AI/agent pipeline and the hero feature; personally understands the core 20%; runs 2-4 agents on backend tasks and tests.
  - Person B, "Product/demo owner": owns sponsor conversations, timekeeping, the frontend (agent-generated via v0/Claude Code), seed data, deployment, demo script, video, Devpost write-up and pitch; runs 2-3 agents on UI and docs.
  - Agree an API contract and mock early so both work in parallel; integrate at the 25% and 50% checkpoints.
- Agents make it feasible in 24h for 2 people to build: a deployed full-stack web app, multi-agent backends, vision/voice multimodal features, and 2-3 real sponsor integrations. The limiting factors become human review bandwidth, integration bugs, API keys and rate limits, and demo reliability.
- Because everyone has agents, generic UI and "same app" sameness is the main risk. Spend saved time on a distinctive visual identity, real domain data and evals that prove the AI works (as MaestrIA's 74% to 81% eval did).

### Gaps
- No controlled comparison of agent-assisted and non-agent teams' win rates.
- Little sourced guidance specific to exactly 2-person teams; most sources assume 3.

## Pre-event prep: researching sponsors and judges, reading rules, preparing ideas, networking

### Takeaway
Read the rules first (eligibility, team size, AI policy, prior-work rules, submission requirements and deadlines). Research sponsors, past winners and judges' backgrounds. Keep a short list of real problems you care about. Line up a trusted teammate early through event Discord channels. Pre-configure tooling where the rules allow, but don't pre-write project code if the rules forbid it.

### Cited Findings
- Read the official rules before choosing a project: eligibility, team limits, AI policy, deadlines. Research sponsors and previous winners to see what does well, check judges' backgrounds and whether sponsor products fit. Keep an informal notes-app list of problems that bother you. — [Builderbase ch.4](https://intercom.help/builderbase/en/articles/14836111-builder-s-guide-ch-04-what-to-do-before-the-event)
- Under MLH standard rules, ideas may be conceived before the event, but work must happen during it, and reused code or prior materials are disallowed. MLH organizer guidance uses teams of 1-4. — [MLH rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon); [MLH guide](https://guide.mlh.io/general-information)
- Read the rubric before the problem statement. Criteria typically cover innovation, functionality, usability, scalability, impact and presentation, sometimes scored 1-5. — [search summary of DEV/brightidea/unstop judging guides](https://dev.to/mcongrove/how-to-win-a-hackathon-3cp6)
- One 2026 AI hackathon rubric: innovation about 20%, technical implementation 25%, problem-solving/impact 25%, presentation the rest. Confirm with organizers. OpenAI Build Week 2026 criteria: technical implementation, design/UX, potential impact, quality of idea. — [Masai School](https://www.masaischool.com/blog/how-to-win-an-ai-hackathon-in-2026-full-guide/); [Beaulieu, DEV](https://dev.to/jsb-securedme/what-ai-hackathon-winners-actually-have-in-common-1kla)
- Study sponsor docs and socials beforehand. The ETHGlobal team-formation Discord opens about 2 weeks before events; posting on X about 1 week before also works. Prepare a pitch-material checklist: a 1-2 word name, a one-line tagline, a 3-sentence problem statement with numbers, solution bullets mapped to tools, an architecture diagram, a 60-120s video, a README and a live URL. — [AgentRel](https://agentrel.vercel.app/skills/hackathon/how-to-win)
- Team up with trusted people rather than random teams. — [Push To Prod](https://getpushtoprod.substack.com/p/how-to-win-hackathons)
- Do setup (boilerplate, deployment, account access) before the event so the skeleton exists by hour 6, subject to the rules. — [search summary, macmyths](https://macmyths.com/how-to-build-a-hackathon-project-in-24-hours-a-practical-team-workflow/)

### Inferences
- Pre-event checklist for a 2-person AI team:
  - Rules: AI-tool policy, prior-code policy, team cap, required submission artifacts (video length, repo, live URL), judging format (live vs async video).
  - Rubric: map each criterion to a planned demo moment.
  - Sponsors: list each sponsor's API, prize, rep names and what they've tweeted wanting. Shortlist 2-3 that fit.
  - Judges: their backgrounds predict what impresses them (technical vs business vs domain).
  - Ideas: 3-5 pre-vetted ideas, each with a one-line identity, an aha moment and sponsor fit. Run the Masai three-test check.
  - Tooling (allowed): agent configs and CLAUDE.md conventions, accounts and API keys for sponsors and deploy targets, video-recording setup, a pitch template.

### Gaps
- No MLH participant-facing checklist was retrieved; MLH sources found are organizer-focused.
- No sourced data on how judge research affects outcomes.
