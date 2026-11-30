# Hackathon Judging Criteria, What Wins, and Common Failure Modes

Research date: 2026-11-30. Search budget: about 15 tool calls. Several primary pages returned 403 (ethglobal.com guides, JetBrains blog), so some findings rest on search-result snippets. These are marked "(snippet)".

## 1. What are the official judging criteria and weightings at major hackathons?

### Takeaway
Most rubrics use 3-5 roughly equal categories: technical work, originality, impact or usefulness, design/UX, and completeness. The one AI-company rubric with published weights (Anthropic / Cerebral Valley "Built with Opus 4.6", Feb 2026) puts Demo first at 30%, with use of the sponsor model at 25%. MLH weights its four criteria equally and says pitch, code quality and idea quality are not scored.

### Cited Findings
**MLH (standard rules)**
- Four criteria, **weighted equally**:
  - **Technology**: what it does technically and how it was built.
  - **Design**: how users experience it and how it is presented.
  - **Completion**: how much of the proposed project works by the deadline.
  - **Learning**: whether the team stretched itself.

  An unfinished project is not automatically disqualified. MLH guidance says code quality, pitch skill and idea quality are *not* scored. Member events may use their own rules. — [MLH criteria via search summary (snippet)](https://github.com/annaowens/DiamondHacks21/blob/master/Judging%20Criteria.md); [DiamondHacks21 Judging Criteria](https://github.com/annaowens/DiamondHacks21/blob/master/Judging%20Criteria.md)
- MLH's organizer judging plan says to judge for "learning and creative problem-solving" over commercial potential. It recommends **stack ranking**: each judge picks a top 3, worth 3/2/1 points, which evens out strict and lenient judges. Organizers then validate the top 3-5 and check winners for cheating. — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)

**Anthropic / Cerebral Valley "Built with Opus 4.6" (Feb 10-16, 2026)**
- Stage 1 was async: six Anthropic judges scored each project independently.
  - **Demo 30%**
  - **Impact 25%**
  - **Opus 4.6 Use 25%**
  - **Depth & Execution 20%**
- Stage 2: the top 6 teams showed pre-recorded 3-minute demos live, then judges deliberated.
- Submission and rules:
  - Demo video of 3 minutes or less, plus a 100-200 word summary and a public repo.
  - Everything in the demo must be open source.
  - New work only; teams of at most 2.
- Prizes, all in API credits: $50k / $30k / $10k, plus $5k "Most Creative Opus 4.6 Exploration" and $5k "Keep Thinking".

  — [Rules copy on Hugging Face (third-party repost, not verified against the original)](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)

**Other Anthropic hackathons (Devpost-hosted)**
- **Anthropic USC hackathon:** Use of Claude, Impact, Creativity, Design. Claude API integration was required. No weights shown. — [anthropic-usc-hackathon.devpost.com (mirror, snippet)](https://kelaenderkoe.pages.dev/Function-https-anthropic-usc-hackathon.devpost.com)
- **Anthropic London:** creativity, implementation, social impact/future potential. — [anthropiclondon.devpost.com (mirror, snippet)](https://kelaenderkoe.pages.dev/Using-https-anthropiclondon.devpost.com)
- **"Built with Opus 4.7" winners:**
  - 1st: Medkit, a clinical simulator where an agentic grader checks each encounter against published guidelines, built with Managed Agents.
  - 2nd: Wrench Board, a repair-diagnosis agent that reads schematics and boardviews and works from measurements.
  - 3rd: Maieutic, a spec-first Python IDE for students.
  - Special prizes: Most Creative (webcam- and voice-driven puppet theater), Keep Thinking (home-repair app whose eval score rose from 74% to 81% after adding a domain knowledge file), and Best Use of Managed Agents (5-agent factory maintenance system).
  - The post gives no judging rationale. — [Claude blog: Opus 4.7 winners](https://www.claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)

**OpenAI Build Week**
- Criteria: technical implementation, design & UX, potential impact, quality of the idea. No weights given.
- More than 8,000 projects from about 47,000 builders in 186 countries.
- $100k cash across 8 winners: 4 categories (Apps for Your Life, Work & Productivity, Developer Tools, Education), 2 winners each.
- Winners lean toward narrow real-world problems with a clear user. One example, veTriage, was already in a pilot at a vet clinic. — [OpenAI Build Week winners](https://developers.openai.com/blog/build-week-winners)

**Google Gemini API Developer Competition (2024)**
- Categories are scored to a **total of 65 points**. **Code implementation quality is worth 5 points.**
- A Google staff reply says judges score only on the app criteria and the "prominent use of the Gemini API".
- Awards: Best overall, Most impactful, Most useful, Most creative. — [Google AI forum](https://discuss.ai.google.dev/t/do-we-need-to-submit-the-full-code-how-will-judges-verify-partial-code/33566); [forum on category judging](https://discuss.ai.google.dev/t/number-of-entries-judging-process-on-usefulness-category/2275); [Google Developers Blog](https://developers.googleblog.com/en/celebrating-innovation-gemini-api-developer-competition)

**Lablab.ai**
- Four criteria, each scored 1-5 by default. Events and tracks may override them.
  - **Presentation**: judged on the PDF and video.
  - **Business Value**: practical or commercial viability.
  - **Application of Technology**: the lowest band is no demo video, link or repo.
  - **Originality**: the lowest band is copying existing solutions.
- A 2023 winner post says they don't support "overproduction of different apps clones". — [Lablab.ai Rule Book](https://lablab.ai/hackathon-rules); [Lablab Submission Guidelines](https://lablab.ai/delivering-your-hackathon-solution)

**ETHGlobal** (official judging guide returned 403; details come from event pages)
- Common Web3 criteria are Technicality, Originality, Practicality, and sometimes Usability/Aesthetics/"Wow". — [Devfolio judging guide](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)
- One Web3 guide says to go beyond "a simple front-end wrapper on a single smart contract", and that a narrow complete end-to-end journey beats broad half-finished features. — [BlockEden: web3 hackathons done right (2025)](https://blockeden.xyz/blog/2025/07/07/web3-hackathons-done-right/)
- Older weighting example (2018, not ETHGlobal): technical judge weights Technicality x1, Originality x0.75, Practicality x0.25, Wow x0.75. Business judges weight practicality more. — [dod.ngo 2018](https://dod.ngo/blog/2018/our-judging-process)
- Finalist format (ETHOnline 2023, older):
  - Async round 1, from which about the **top 20%** advance.
  - Live round: **7 minutes = 4-minute demo + 3-minute Q&A**.
  - Required demo video of **2-4 minutes**.
  - Projects that rely entirely on AI with no meaningful team contribution may be ineligible. — [ETHOnline 2023 details](https://ethglobal.com/events/ethonline2023/info/details)

**Devpost-hosted events**
- Devpost has no single rubric. Each organizer sets its own.
- Example: Okta's Devpost hackathon used 3 equally weighted criteria (creativity/originality, implementation, potential impact). Implementation was scored partly on how many sponsor features were used. — [Okta dev forum](https://devforum.okta.com/t/what-are-the-judging-criteria-for-the-hackathon/15842)
- Example: HackCC 2025 used Technical Complexity, Potential Impact, and Design/Implementation/Execution. — [HackCC 2025 rules (mirror)](https://kelaenderkoe.pages.dev/patterns-https-hackcc-2025.devpost.com/rules)

**TreeHacks**
- 2025 Grand Prize: "exceptional innovation, functionality, and overall excellence". Separate prizes for Most Creative, Most Technically Complex and Best Beginner Hack. — [TreeHacks prize list (snippet)](https://docs.google.com/document/d/e/2PACX-1vQUJ48neTjBmwn6jNt2GsRiY3Ylp-3SAucrJfod1AijcWgAisK-8kVjwkafcml2tC4aBfGkFNKiBktp/pub)
- 2026 listing names "Creativity" as a criterion. — [startupnetworks TreeHacks 2026](https://www.startupnetworks.co.uk/links/link/29501-treehacks-2026/)

**Generic weighted example**
- Technical 40%, Idea 30%, Design 20%, Wow factor 10%. — [Global Travel Hackathon criteria](https://github.com/Global-Travel-Hackathon/Evaluation-Criteria)

### Inferences
- Across all sources, the common core is: does it work (technical/completion), is it new (originality), does it matter (impact/usefulness), and is it usable (design).
- AI-company events add an explicit "use of our model/API" criterion. Opus 4.6 weighted it 25%; Gemini required "prominent use".
- AI-company events increasingly judge async from a 2-3 minute video before any live round, so the video does most of the scoring in round 1.

### Gaps
- No official rubric found for HackMIT, Cal Hacks, AGI House or Cerebral Valley (beyond the Opus 4.6 event).
- No weights found for Google 2025-2026 Gemini competitions; the 65-point breakdown per category was not retrieved.
- The official ETHGlobal judging guide could not be fetched (403).

## 2. What do judges say makes a project win? Time per project? Expo vs stage?

### Takeaway
Judges see each project for about **3-5 minutes**. What decides the score is a working live demo, a one-sentence statement of what the product is, and narrow scope done completely. Most teams land mid-range on the rubric itself.

### Cited Findings
**Time per project**
- MLH recommends **4 minutes per project**: 2 min presentation+demo, 1 min Q&A and scoring, 1 min judge travel. Another MLH page says judges have "only 3 minutes per team". — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
- MLH recommends about 3 judges per project. Judges needed = ⌈P × n × t / T⌉, e.g. 175 projects in 120 min → 18 judges. Benchmark is about 1 project per 4 checked-in hackers (2026 season). — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
- HackBeanpot: 5 minutes demo, then 2-4 minutes of Q&A. — [search snippet via MLH/organizer results](https://guide.mlh.io/general-information/judging-and-submissions/draft-up-a-judging-plan)

**Format**
- MLH recommends **science fair / expo** judging: teams at tables, judges circulate. It advises against judging rooms as unfair, since teams are only compared to others in the same room.
- Optional finalist stage presentations need about 7 min per team (3-5 min presenting plus setup). — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)

**Judge observations (Kurbaitaev, judged 3 events July 2026: MLH x DigitalOcean, Devpost online, SF)**
- Whether the demo ran live was "the single largest score differentiator".
- Teams that said what the product is in the first sentence scored higher.
- Narrow, well-executed scope beat ambitious scope.
- The memory test: can a judge repeat a one-line identity for the project to another judge?
- Judges asked who it is for, what was built during the event, and what breaks first at scale.
- Admitting a known weakness *raised* scores.
- Not rewarded: UI polish beyond legibility, framework choice, team credentials, slide decks.
- A team took about 40 seconds to reach the product, a third of its slot.
- Advice:
  - Get one end-to-end path working by the halfway mark.
  - Rehearse the first 30 seconds.
  - Record a 60-second backup screen capture.
  - Prepare an answer to "what breaks first". — [DEV: What Judges Actually Score](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)

**Other sources**
- JetBrains judges (June 2026): the pitch decided most winners, and a strong project with a confusing demo loses to a simpler one judges understand. (snippet; page 403) — [JetBrains AI blog](https://blog.jetbrains.com/ai/2026/06/how-to-win-a-hackathon-notes-from-the-judging-table/)
- ODSC 2025 Google Cloud winners: judges remember narratives more than features. Make the problem land within 30 seconds; a strong, interesting UI helps stand out. (snippet) — [ODSC insights](https://opendatascience.com/insights-from-the-winners-of-the-2025-odsc-google-cloud-hackathon/)
- Organizer rubric: the bottom tier is "team can't explain it". Judges should score each project independently. — [Hackathon organizer guide rubric](https://kireetcheri.github.io/hackathon-organizer-guide-equity-edition/equity-pack/judging/rubric)

**Conflict**
- MLH says pitch is not scored, yet the JetBrains and Kurbaitaev judges say the presentation largely decides outcomes. Both are true in practice. Even with pitch absent from the rubric, judges can only score what they understand in about 3 minutes. — [MLH via DiamondHacks](https://github.com/annaowens/DiamondHacks21/blob/master/Judging%20Criteria.md) vs [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)

### Inferences
- Expo format rewards a demo you can repeat in 2 minutes, many times, to judges arriving mid-flow. Stage format rewards one rehearsed narrative and adds setup and wifi risk.
- Stack ranking (MLH) means being memorable relative to neighboring projects matters more than absolute scores.

### Gaps
- No quantitative data, such as surveys, on how judges' attention splits between video, Devpost page and live demo.

## 3. AI hackathons 2025-2026: wrappers vs impressive AI use

### Takeaway
No official rubric penalizes "wrappers" by name. Recent winners at Anthropic and OpenAI events, though, are domain-specific systems that act and verify rather than chat:
- multi-agent setups and agentic graders
- tools that ingest specialized data (schematics, clinical guidelines)
- real-world pilots
- evals that show measured improvement
- novel interfaces (webcam/voice, spatial audio)

### Cited Findings
- Opus 4.7 winners featured agentic grading against published guidelines, multi-agent diagnosis from schematics and measurements, a 5-agent live-signal monitoring system, and a webcam+voice puppet interface. The Keep Thinking winner showed an eval jump from 74% to 81%. — [Claude blog](https://www.claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- The Opus 4.6 rubric gives 25% to "Opus 4.6 Use" and 20% to "Depth & Execution", so how deeply the model is used is scored directly. — [Hugging Face rules copy](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)
- OpenAI Build Week winners include an MCP security scanner using static analysis, constrained AI review and isolated probes. Several are human-in-the-loop designs, such as a speech app where the user confirms before it speaks. — [OpenAI Build Week winners](https://developers.openai.com/blog/build-week-winners)
- Community complaint (Reddit, Sep 2024): winners are often "a React chat wrapper with no backend". This is opinion, not a judging result. — [r/csMajors thread](https://lr.eu.psf.lt/r/csMajors/comments/1fsxmdv/why_do_hackathons_chat_wrapper_competition/lpo9caw/?context=3)
- Lablab penalizes clones under Originality. — [Lablab Rule Book](https://lablab.ai/hackathon-rules)
- ETHGlobal: projects relying entirely on AI without meaningful team contribution may be ineligible for prizes. — [ETHOnline 2023 details](https://ethglobal.com/events/ethonline2023/info/details)
- A 2026 hackathon's judges probed "where data lives and what the AI layer actually sees", looking past the model call to the system design. (snippet) — [TechTimes spring 2026](https://www.techtimes.com/articles/319046/20260625/spring-2026-hackathon-tested-ai-projects-through-product-review.htm)

### Inferences
- A thin chat UI over one API call scores poorly on Depth/Technicality and Originality, which together are often 40-50% of a rubric.
- Signals that now read as impressive: the agent takes real actions, the output is verified with an eval or grader, the data is domain-specific, the interface is multimodal or non-chat, and there is a named real user or pilot.

### Gaps
- No direct judge interviews found that explicitly discuss "wrappers" in 2025-2026.
- Nothing found on Cerebral Valley, AGI House or Google 2025-26 judge commentary.

## 4. Common reasons projects lose

### Takeaway
The top cause is a demo that doesn't run live. After that:
- too-broad, half-built scope
- slow or unclear openings
- an unclear problem or user
- weak async submissions: no video, repo or demo link
- ignoring the criteria or sponsor requirements

### Cited Findings
- Failure modes Kurbaitaev observed:
  - slides instead of a working demo
  - several half-built paths instead of one complete path
  - opening with market size or a personal story
  - spending demo time on stack choices
  - claiming nothing breaks at scale
  - blurring what was built during the event
  - an elaborate UI that makes judges wonder where backend time went
  - wifi failure, which happened at most events he judged

  — [DEV: Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- Lablab's lowest bands: no demo video, link or repo (Application of Technology), and no problem description (Presentation). — [Lablab Rule Book](https://lablab.ai/hackathon-rules)
- Hard limits that can disqualify or cap a score:
  - Opus 4.6: video of 3 minutes or less, 100-200 word summary, fully open source, new work only. — [Hugging Face rules copy](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)
  - ETHGlobal: 2-4 minute video. — [ETHOnline 2023](https://ethglobal.com/events/ethonline2023/info/details)
- Organizers run a cheating check on winners before announcing. — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
- A confusing demo loses to a simpler project judges understand. (snippet) — [JetBrains](https://blog.jetbrains.com/ai/2026/06/how-to-win-a-hackathon-notes-from-the-judging-table/)
- Not using enough sponsor tech costs points directly where the rubric scores it. Okta scored implementation partly on the number of Okta features used; Gemini required prominent Gemini API use. — [Okta forum](https://devforum.okta.com/t/what-are-the-judging-criteria-for-the-hackathon/15842); [Google forum](https://discuss.ai.google.dev/t/do-we-need-to-submit-the-full-code-how-will-judges-verify-partial-code/33566)

### Inferences
- Running over time is effectively fatal when slots are 2-4 minutes, since judges move on.

### Gaps
- No source quantifies how often each failure mode occurs.
- Nothing specific found on Devpost page quality or video production failures.

## 5. How sponsor/track prizes work vs grand prizes

### Takeaway
Sponsor prizes are usually judged separately, often async, by sponsor staff or subject experts, and mainly on depth of use of their tech. You must opt in at submission, and the prizes are often decoupled from the main finalist judging.

### Cited Findings
- ETHGlobal:
  - Hackers pick **up to 3 partner prizes** at submission, and partners judge async.
  - Partners can only see projects through the prizes selected.
  - Round-1 finalist screening does not affect partner prize eligibility, and partners don't see those results. — [ETHOnline 2023 details](https://ethglobal.com/events/ethonline2023/info/details); [LFGHO details](https://ethglobal.com/events/lfgho/info/details)
- MLH: for small categories such as AI or hardware, 1-2 subject-matter experts review only those projects. For large categories such as best design, overall judging narrows the field first. — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
- Gemini 2024: category awards (impactful, useful, creative) sat alongside Best Overall, and all criteria counted toward the result. — [Google AI forum](https://discuss.ai.google.dev/t/number-of-entries-judging-process-on-usefulness-category/2275)
- Anthropic-style events run special prizes alongside the podium:
  - Opus 4.6: Most Creative Exploration and Keep Thinking, $5k each. — [Hugging Face rules copy](https://huggingface.co/datasets/introvoyz041/postvisit/blob/main/data/docs/hackathon-rules.md)
  - Opus 4.7 added a sponsor-feature prize: Best Use of Managed Agents. — [Claude blog](https://www.claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)

### Inferences
- Sponsor prizes favor deep, visible use of one sponsor's product. Grand prizes reward the overall rubric and presentation.
- Stacking up to 3 relevant sponsor prizes on top of a grand-prize bid is the standard ETHGlobal strategy.

### Gaps
- No data found on how many sponsor-prize entrants each track gets, or on sponsor judges' time per project.
