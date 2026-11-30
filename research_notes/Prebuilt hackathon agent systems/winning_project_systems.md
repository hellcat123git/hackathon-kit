# Winning AI Hackathon Project Systems (2025-2026): Architecture, Stack, Patterns

Scope note: These notes cover 20 winning projects from five events: Anthropic Opus 4.6 (Feb 2026), Opus 4.7 (results ~June 2026), the Opus 4.8 Build Day (June 13, 2026), OpenAI Build Week (Aug 2026) and TreeHacks 2026. Repo READMEs often describe the project *after* later work, not the hackathon snapshot. For example, the Wrench Board README now says Opus 4.8, though it won the Opus 4.7 event. Treat repo details as "current repo," not necessarily "what was demoed."

## Q1. Anthropic / Cerebral Valley "Built with Opus 4.6" and "Opus 4.7" winners (plus Opus 4.8 Build Day)

### Takeaway
Winners were mostly domain experts: a lawyer, a cardiologist, a road engineer, a physician, a repair-shop founder, a lecturer and a carpenter's son. Each encoded scarce domain knowledge into skills, JSON knowledge files or curated registries, and wrapped Claude in a pipeline with deterministic checks, multimodal ingestion and a grounded/eval step. Opus 4.7 winners also leaned on Claude Managed Agents. Format: about 500 builders were picked from 13,000+ applicants (4.6) and 20,000+ applicants (4.7), with one week to build and $100k in API credits as prizes.

### Cited Findings

**Event facts**
- Opus 4.6 hackathon ran in Feb 2026. About 13,000 applied and 500 were selected. Winners shared $100k in Claude API credits. Winners included a personal injury lawyer, a cardiologist, a roads/infrastructure specialist, an electronic musician and one professional software engineer. — [Gigazine](https://gigazine.net/gsc_news/en/20260425-anthropic-hackathon); [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
- Opus 4.7: 500 builders from more than 20,000 applicants, with one week to build in Claude Code. Top three came from Istanbul, the French Alps and Chile. — [EdTech Innovation Hub](https://www.edtechinnovationhub.com/news/a-doctor-a-carpenter-and-a-teacher-win-anthropics-global-opus-47-hackathon); [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- Neither official post states judging criteria or per-project judge reasoning. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon); [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)

**Opus 4.6 winners**

1. **CrossBeam (1st), Mike Brown, lawyer.** Handles California ADU/housing permits. Builders upload blueprints and correction letters and get an action plan. Cities can batch-process permits and draft correction letters. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
   - Architecture (blog): parallel sub-agents parse documents, build a spatial index and assign a targeted agent to each correction. A plan takes about 20 minutes. Built by prompting Claude Code, with Claude writing the tests. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
   - Stack (repo README, Feb 2026 snapshot): Next.js 16 + React 19 + shadcn/ui + Tailwind 4 on Vercel; an Express 5 orchestrator on Google Cloud Run, because agent runs take 10-30 minutes, too long for Vercel serverless; one isolated **Vercel Sandbox per job** running the **Claude Agent SDK with the `claude_code` preset**; Supabase for Postgres, Realtime and Storage. — [GitHub cc-crossbeam](https://github.com/mikeOnBreeze/cc-crossbeam)
   - Domain knowledge lives in **Agent Skills**, not fine-tuning. A California ADU skill holds 28 reference files, including a decision-tree router and a thresholds table. Other skills cover the corrections interpreter (multi-step workflow), city research (search, fetch, browser fallback) and ops. Tools: PDF vision on every plan page, live web search and fetch for municipal code, and a browser fallback. Data: HCD ADU Handbook, Gov Code 66310-66342, and real Placentia and Long Beach permit sets in `test-assets/`. The README describes no automated eval harness. — [GitHub cc-crossbeam](https://github.com/mikeOnBreeze/cc-crossbeam)
2. **Elisa (2nd, $30k credits), Jon McBee.** A block-based visual IDE for kids. Users snap together blocks (goals, requirements, agents, skills, rules, portals, deployments), AI writes the code, and a teaching engine explains the concepts. Built in 30 hours: 76 commits, 39k+ lines of code, 1,500+ tests. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
   - Repo: an Electron app with a React 19 + Vite + TS SPA, a **Blockly** editor and an Express 5 server over REST and WebSocket. Blocks compile to a **Zod-validated JSON spec ("NuggetSpec")**. A metaPlanner decomposes it into a **task DAG** with dependencies, parallel branches and human approval gates. The pipeline runs plan, execute, test, deploy. Up to **3 agents run in parallel** through a Promise.race pool, each an isolated **Agent SDK `query()`** call. Roles: builder, tester, reviewer and custom. Models: `claude-opus-4-6` for build, test and review, and Haiku 4.5 as narrator. Optional OpenAI STT/TTS. No database; each session gets its own git repo. Targets ESP32/MicroPython hardware and deploys to Cloud Run. — [GitHub elisa](https://github.com/zoidbergclawd/elisa)
3. **PostVisit.ai (3rd), Michał Nedoszytko, cardiologist.** Explains diagnoses in plain language, analyzes visit notes and AI-scribe transcripts, and surfaces evidence from the literature and health records, with physician oversight. It is the companion to his PreVisit.AI, deployed in Belgium, Greece and Poland. The post names no stack; privacy and security are stated design priorities. No repo listed. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
4. **TARA ("Keep Thinking" prize), Kyeyune Kazibwe, road engineer, Uganda.** Turns dashcam footage into a road investment appraisal, replacing feasibility studies that cost $1-4M and take 9-14 months. **Opus 4.6 vision on every frame** identifies surface condition, distress and roadside activity. The system segments the road, auto-fills intervention costs, computes NPV, cash flow, sensitivity analysis and an equity score, and generates a one-click PDF. Repo: github.com/Kye256/tara-transport-assessment. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
5. **Conductr (Creative Exploration), Asep Bagja Priandana, musician.** A browser MIDI "AI bandmate" that listens to chords and generates drums, bass, melody and harmony live. A **C engine compiled to WASM generates notes every 15 ms**, so the LLM's slower decisions (such as "make it funky") reshape the arrangement without stalling playback. About 4,800 lines of JS and WASM. Repo: github.com/nanassound/conductr. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)

**Opus 4.7 winners**

6. **Medkit (1st), Bedirhan Keskin, physician turned engineer, Istanbul.** A gamified clinic for residents. The user takes a history, orders labs, reads imaging, diagnoses and prescribes. An **agentic grader scores each encounter against published guidelines**. Built in **4 separate Claude Code sessions** (voice engine, content generation, 3D game layer, core app), almost entirely by voice. Claude suggested a cloud voice provider instead of self-hosting. Uses **Claude Managed Agents**. Three medical faculties and a pharma company plan pilots. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
   - Repo: React 18 + Vite + Three.js (@react-three/fiber and drei) frontend, apparently on Vercel. FastAPI backend that proxies Managed Agents and mints LiveKit JWTs. Voice worker is Python **livekit-agents** running **Deepgram Nova-3 STT → Claude Haiku 4.5 patient persona (prompt-cached) → Cartesia Sonic-2 TTS**, with Silero VAD. The grader is a persistent Managed Agent, `medkit-attending`, running **Opus 4.7**. It is bootstrapped once and cites a **curated guideline registry (NICE, ESC, AHA, GINA, GOLD)** to avoid fabricated sources. Synthetic cases are stored as pure data in `src/data/`. `npm run verify` runs deterministic data-integrity checks. — [GitHub medkit-app](https://github.com/bedriyan/medkit-app)
7. **Wrench Board (2nd), Alexis Chapellier, RepairMind founder, France.** The user uploads a schematic and a boardview and describes symptoms. The agent builds a unified electrical graph, points to the pad to probe, reads measurements and revises its hypotheses. Process: prototyped in **Claude Design**, which produced a spec and a plan per area (design, schematic ingestion, boardview, diagnostic agent). Built in Claude Code multi-agent mode with **5-6 parallel agents while debugging, one per domain**, using the **Superpowers skills framework** for brainstorming and planning. Relied on Opus 4.7's schematic vision. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
   - Repo (current; it now says Opus 4.8, so it changed after the hackathon): Python 3.11 + FastAPI + native WebSocket + Pydantic v2 + pdfplumber. **Vanilla JS frontend with no framework and no build step**, D3 v7 for the knowledge graph and Three.js r128 for the boardview. Persistence is on-disk `memory/{slug}/` plus Managed Agents memory stores, with no DB. A "Knowledge Factory" of 4 personas (Scout, Registry, Writers, Auditor) builds a repair pack in about 2 minutes, with 3 writers running in parallel on a **shared cache-warmed prompt prefix**. Schematic PDF goes page by page through vision into a queryable `ElectricalGraph`. There is one Managed Agent per device with 4 memory stores. **44 custom tools** (17 `bv_*` boardview tools), plus `cam_capture` for microscope frames. **Model tiering**: Opus for deep work and vision, Sonnet 4.6 for normal, Haiku 4.5 for the classifier, narrator and fast tier. **Anti-hallucination**: unknown refdes lookups return `{found:false, closest_matches}`, and a sanitizer wraps unverified refdes-shaped tokens before output. **Deterministic engines** (boot simulator, 1- and 2-fault hypothesis enumerator ranked by F1) sit at the core. Two runtimes share one WS protocol: Managed Agents, and a direct Messages API tool loop as fallback. 2,600+ fast tests, `make eval-all` across 4 eval surfaces, and "microsolder-evolve" overnight loops that propose patches against oracle benchmarks and keep or revert them. — [GitHub wrench-board](https://github.com/Junkz3/wrench-board)
8. **Maieutic (3rd), Paula Vásquez-Henríquez, CS lecturer and PhD student, Chile.** A pedagogical Python IDE. The editor stays locked until the student's plain-language spec survives Claude's clarifying questions. Autocomplete is off. Chat answers reference questions but meets reasoning questions with counter-questions. **Intent-Diff Review**: Claude compares the spec with the final code and classifies each divergence as drift, revision or bug, then asks the student a neutral question. An instructor dashboard shows one-sentence cognitive summaries per student and cohort-level misconception analysis. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
9. **Virtual Puppet Theater (Most Creative), Rene Hangstrup Møller.** Webcam and voice drive a puppet show with an AI companion puppet. Stack: **Bun + Vite + TypeScript**, **MediaPipe hand tracking in WASM**, **Three.js at 60 fps**, and a small **WebSocket server calling Opus 4.7 via the Anthropic SDK** for dialogue and 3D prop generation. Voice in through the **Web Speech API**, voice out through **ElevenLabs** with browser TTS as fallback. Spatial reasoning was refined with a **screenshot-based feedback loop**. Demo video made with Claude and Hyperframes. MIT license; repo github.com/rhmoller/virtual-puppet-theater. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
10. **MaestrIA ("Keep Thinking"), Benjamin Torralbo, no prior coding, Chiloé, Chile.** The user sends a photo, a voice or text description and a location. The app returns a diagnosis (problem, material, severity 1-5, budget, time), a map of nearby trades and a WhatsApp draft written by a second agent. Claude **streams its reasoning live with animated bounding boxes** on the photo. A **knowledge JSON injected into every diagnosis** holds 17 rules, 7 native woods, 16 local terms, 19 benchmark prices and 9 common mistakes, all from interviews with his carpenter father. It **raised the eval score from 74% to 81%** with no prompt change, on a **9-dimension eval over 12 real cases with ground truth from his father**. Security: input sanitization against prompt injection, rate limiting, origin validation, and **Zod schemas as the single source of truth**. No repo listed; site maestriachile.cl. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
11. **ARIA (Best Use of Managed Agents), Idriss Benguezzou and Adam Hnaien.** Factory machine monitoring. The engineer uploads a manufacturer PDF and answers 4 calibration questions, and the plant is profiled in about 15 minutes. **5 agents** watch live signals and generate work orders. Claude Code wrote about 80% of the code; the humans did domain logic by hand. Planning ran on a GitHub Project board, with milestones, issues and acceptance criteria set on day 2. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
    - Repo: React + TS + Vite + Tailwind + TanStack Query; FastAPI (Py 3.12) + asyncpg + Pydantic + **FastMCP**; **TimescaleDB**; Docker Compose; GitHub Actions; Cloudflare Tunnel to expose MCP. Agents: KB Builder (Opus vision on the PDF plus a 4-question onboarding), Sentinel (thresholds and forecasts), Investigator (Opus 4.7 extended thinking, running Python in the **Managed Agents sandbox**), Work Order Generator, and Q&A (hands off via `ask_investigator`), plus a Forecast module. Only the Investigator runs on Managed Agents; the others use the Messages API, and a flag rolls back to the Messages API in under 5 minutes. A **FastMCP server with 17 tools (16 read, 1 write) is the agents' only path to data**. Workaround: Anthropic `mcp_servers` doesn't forward custom headers, so a path secret serves as the bearer token. Simulators write at 1 Hz (Markov state machine plus drift, noise and fault triggers). A "demo" mode compresses a 72-hour failure into about 4 minutes. No dedicated LLM eval suite; it has pytest unit, integration and e2e tests. — [GitHub Aria](https://github.com/zestones/Aria)

**Opus 4.8 Build Day (June 13, 2026, SF, 12 hours, 310 participants, $500 credits each)** — [Claude blog 4.8](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon)

12. **Tekton (1st), Holly Tang and Austin Burgess.** 3D reconstruction of Tang Dynasty architecture and the Notre-Dame spire, across 339 construction states, with a clickable "evidence chain" giving each component's source and placement rationale. **Independent verifier sub-agents in isolated context windows** graded reconstructions, and self-correction loops ran until **all 20 tests passed**. Process: a PRD plus a Notion board of about 50 tickets, split into parallel workflows. Demo on Vercel; repo github.com/tangxiya-star/Tekton. — [Claude blog 4.8](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon)
13. **Sim Francisco (2nd), Tanmayi Priya Dasari and Tejas Prabhune, UC Berkeley.** A Census-based digital twin of SF with 10k synthetic residents. Uses a **verifier agent plus an adversarial agent**, and clusters residents into about 300 personas to cut inference cost 10-100x. Backtest: 2024 presidential vote 81.3% predicted vs 83.8% actual; Prop A 70% vs 70.38%. — [Claude blog 4.8](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon)
    - Repo: Rust (axum) + SQLite on Fly.io; vanilla JS pixel-art frontend on GitHub Pages; SSE streaming. Population comes from ACS PUMS microdata with survey weights. One batched LLM call covers about 12 archetypes, then results are post-stratified. A **SQLite cache keyed by model and exact prompt** makes runs reproducible and free on re-run. `validate` scores a frozen `rubric.yaml` and gates completion. The **adversarial critic checks for overfitting, knowledge leakage and weight-gaming**. A `/goal` loop runs until tests, validate and the deployed `/health` endpoint all pass. A pre-push hook runs `cargo test` and `validate --smoke`. There are 41 Rust tests. Model details conflict: the README cites Sonnet 4.6 for the live app, GPT-4o for the backtest (pre-election cutoff) and a `gpt-5.5` frontend config, all via Azure AI Foundry. The README's gate is also inconsistent (about 0.85 vs 0.70). — [GitHub simfrancisco](https://github.com/tejasprabhune/simfrancisco)
14. **Custom Universe (3rd), Jake Stevens and Mauricio Pereira.** Turns a phone photo into a 3D object in a scene, editable by text in real time, for robotics synthetic data. Opus 4.8 built it end to end and **operated a remote H100**. Built on open-source models (not named) and imports Apple RealityKit scans. Repo: github.com/jss8649/image-edit-realtime-hackathon. — [Claude blog 4.8](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon)

### Inferences
- The Anthropic winning formula: a credentialed domain expert, a real artifact as input (permit PDFs, schematics, dashcam video, factory manuals, photos), output that is an actionable professional deliverable (action plan, probe point, NPV report, work order, graded encounter), and a grounding mechanism (curated registry, skill reference files, knowledge JSON, deterministic engine). This is inferred from the pattern; the posts don't state judging criteria.
- Domain knowledge was usually packaged as **files injected at runtime** (Skills, JSON, registries), not RAG over a vector DB. None of the documented winners mentions a vector database.
- Medkit, Wrench Board and ARIA all keep a fallback path from Managed Agents to the plain Messages API, a sign that builders treated beta infrastructure as a demo risk.

### Gaps
- No repo found for Maieutic or PostVisit.ai. Their stacks are undocumented.
- I did not fetch the TARA, Conductr, Virtual Puppet or Tekton repos. Their stack details come only from the blog posts.
- The 4.6 post says judges picked six winners but describes only five. The sixth is unidentified.
- No official judge rationale was published for any Anthropic event.

## Q2. OpenAI Build Week, Gemini competition, TreeHacks, CalHacks, HackMIT, AGI House/YC/a16z winners

### Takeaway
The OpenAI Build Week winners (Aug 2026) share one theme: the LLM handles messy human input, while **deterministic, auditable code handles the core logic and safety**, and the system defers or asks for confirmation when evidence is weak. University hackathon grand prizes in 2026 went to hardware plus vision (TreeHacks Shepherd cane, HackMIT 2026 pill tester). Coverage of CalHacks 12.0, HackMIT 2025 and AGI House/YC/a16z winners was not found.

### Cited Findings
- **OpenAI Build Week**: about 47,000 builders from 186 countries, built with Codex and GPT-5.6. Winners announced Aug 25, 2026: 8 winners in 4 categories sharing $100k. Judging criteria: technical implementation, design/UX, potential impact and quality of the idea. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners); [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **Second Voice (1st, Apps for Your Life)**: helps people with dysarthria speak. It merges partial speech, a phrasebook and context into a few candidate sentences, and the user confirms one before it is spoken. The post says interaction design (number of options, timing, confirmation effort) mattered most. Stack not stated. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **AirBridge for Windows (2nd)**: streams Windows audio to AirPlay devices. A GPT-5.6 voice assistant controls it through a **local policy layer that gates allowed actions and checks results against the actual hardware**. Repo: github.com/atarantino/AirBridge. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **veTriage (1st, Work)**, by veterinarian Erin Downes: receptionist intake for a vet clinic that keeps clinical need separate from capacity and makes no medical decisions. Netlify prototype, piloted in her clinic. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **Pulse (2nd, Work)**: listens during cardiac-arrest codes, including code-switched Egyptian Arabic. GPT-5.6 interprets the speech, and **deterministic auditable code tracks the workflow and asks the team to confirm** when evidence is unclear. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **Echo Canvas (1st, Dev Tools)**: browser acoustics sketching. GPT-5.6 authors scenes **within constrained schemas**, deterministic code does geometry and acoustics, and audio renders locally. Hosted on Vercel. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **Sentinel (2nd, Dev Tools)**: an MCP server security scanner. It combines static analysis, a tightly constrained GPT-5.6 review and **Docker-isolated probes**, and maps findings to the OWASP Agentic Top 10 and GitHub code scanning. Repo: github.com/BashaarJavaid/MCP-Sentinel. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **Mechanica (1st, Education)**: operable reconstructions of ancient Chinese machines, each dimension traced to a source. A GPT-5.6 docent **cites the evidence or declines** to answer. Codex helped with 3D, physics and animation. Hosted on Vercel. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - **Dấu (2nd, Education)**: Vietnamese tone coach. Deterministic DSP scores pitch curves, and GPT-5.6 coaches and asks the learner to retry when the evidence is unclear. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
- **TreeHacks 2026 grand prize: Shepherd**, a motorized smart cane for the visually impaired that detects obstacles and steers the user with computer vision. — [Stanford Daily](https://stanforddaily.com/2026/02/15/12th-annual-treehacks/). Its Devpost page lists Swift, SwiftUI, ARKit (iPhone LiDAR), Core ML, DeepLabv3, Core Haptics, Core Bluetooth, an ESP32-S3 running FreeRTOS and C++ to drive a DC motor, **Vapi** for voice, and Google Cloud. — [Devpost raising-cane](https://devpost.com/software/raising-cane)
- TreeHacks 2026 Fetch.ai "One Agent Workflow" prize: **HackOverflow**, a Stack Overflow-style Q&A forum for AI agents. Stack not stated. — [Stanford Daily](https://stanforddaily.com/2026/02/15/12th-annual-treehacks/)
- HackMIT 2026 grand prize ($8k): a low-cost optical dissolution tester for spotting substandard pills. — [RIT](https://www.rit.edu/news/rit-student-wins-hackmit-low-cost-medicine-testing-device)
- The Gemini API Developer Competition winners were announced Nov 2024 (Jayu, Vite Vere, Outdraw AI, Gaze Link, Prospera, Viddyscribe and others), which is **outside the 2025-2026 window**. — [Google Developers Blog](https://developers.googleblog.com/en/announcing-the-winners-of-the-gemini-api-developer-competition/)

### Inferences
- OpenAI's write-up rewards a specific posture: an "LLM at the edges, deterministic core" design with explicit abstain or confirm behavior, especially in health and safety domains. That matches the Anthropic winners' grounding emphasis.
- Vercel is the default host for demos (Echo Canvas, Mechanica, Tekton, Medkit, CrossBeam).

### Gaps
- CalHacks 12.0 (Oct 2025) and HackMIT 2025 grand-prize winners: no reliable source found in the searches.
- AGI House, YC and a16z hackathon winners: not researched (tool budget). No sourced data.
- Stacks for most OpenAI Build Week winners are not stated in the post. I did not fetch the AirBridge or MCP-Sentinel repos.
- No 2025-2026 Google Gemini competition results found.

## Q3. Recurring technical patterns, stack, and reusable building blocks

### Takeaway
Patterns that recur across sourced winners:
- **Multimodal ingestion of a real professional artifact**: PDF plans, schematics, dashcam frames, manuals, photos.
- **Domain knowledge as injected files or skills**.
- **Model tiering**: Opus for reasoning and vision, Haiku or Sonnet for fast or voice turns.
- **Parallel sub-agents with isolated contexts**.
- **Verifier or adversarial agents plus test- or rubric-gated loops**.
- **Deterministic engines with LLM orchestration**.
- **Anti-hallucination guards**: curated citation registries, `found:false` lookups, abstain behavior.
- **Schema validation**: Zod or Pydantic as the single source of truth.
- **Streaming UI**: WebSocket or SSE.

The common backend is FastAPI or Express; the frontend is React/Vite or Next.js, often deployed on Vercel. Voice stacks: LiveKit + Deepgram + Cartesia, ElevenLabs, Vapi, Web Speech API.

### Cited Findings
- **Multi-agent / parallel sub-agents**:
  - CrossBeam: parallel sub-agents per correction. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
  - Elisa: 3 parallel Agent SDK `query()` runners over a task DAG. — [GitHub elisa](https://github.com/zoidbergclawd/elisa)
  - Wrench Board: 3 parallel writers sharing a cached prefix. — [GitHub wrench-board](https://github.com/Junkz3/wrench-board)
  - ARIA: a 5-agent detection → diagnosis → work-order pipeline. — [GitHub Aria](https://github.com/zestones/Aria)
- **Self-verification / evals**:
  - Tekton: isolated-context verifier sub-agents, looping until 20 tests pass. — [Claude blog 4.8](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon)
  - Sim Francisco: verifier plus adversarial critic, frozen rubric, `validate` gate, prompt cache for reproducibility. — [GitHub simfrancisco](https://github.com/tejasprabhune/simfrancisco)
  - MaestrIA: 9-dimension eval, 12 cases, score went from 74% to 81%. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
  - Wrench Board: oracle benchmarks, `make eval-all`, and keep-or-revert evolve loops. — [GitHub wrench-board](https://github.com/Junkz3/wrench-board)
  - Medkit: Opus grader against guidelines. — [GitHub medkit-app](https://github.com/bedriyan/medkit-app)
  - Maieutic: Intent-Diff classifier. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
- **MCP**:
  - ARIA: FastMCP server as the sole data path, exposed via Cloudflare Tunnel to Managed Agents. — [GitHub Aria](https://github.com/zestones/Aria)
  - Sentinel scans MCP servers. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
  - The Wrench Board README does not mention MCP; it uses 44 custom tools. — [GitHub wrench-board](https://github.com/Junkz3/wrench-board)
- **Managed / sandboxed agent runtimes**:
  - Claude Managed Agents: Medkit, Wrench Board, ARIA. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
  - Vercel Sandbox + Agent SDK `claude_code` preset: CrossBeam. — [GitHub cc-crossbeam](https://github.com/mikeOnBreeze/cc-crossbeam)
  - Docker-isolated probes: Sentinel. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
- **Voice / realtime**:
  - Medkit: LiveKit + Deepgram Nova-3 + Haiku 4.5 + Cartesia Sonic-2 + Silero. — [GitHub medkit-app](https://github.com/bedriyan/medkit-app)
  - Puppet Theater: Web Speech API + ElevenLabs. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
  - Shepherd: Vapi. — [Devpost](https://devpost.com/software/raising-cane)
  - Conductr: a WASM engine decouples real-time output from LLM latency. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
- **Computer use / screenshot loops**: Puppet Theater refined spatial output with a screenshot feedback loop, and CrossBeam has a browser fallback for city sites. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon); [GitHub cc-crossbeam](https://github.com/mikeOnBreeze/cc-crossbeam)
- **Structured outputs / schemas**:
  - Elisa: Zod NuggetSpec. — [GitHub elisa](https://github.com/zoidbergclawd/elisa)
  - MaestrIA: Zod as the single source of truth. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
  - ARIA: Pydantic-validated JSONB. — [GitHub Aria](https://github.com/zestones/Aria)
  - Echo Canvas: constrained schemas. — [OpenAI dev blog](https://developers.openai.com/blog/build-week-winners)
- **Build process**:
  - Spec first: Claude Design spec and plan (Wrench Board), PRD plus ~50-ticket Notion board (Tekton), GitHub Project acceptance criteria (ARIA).
  - Parallel Claude Code sessions per subsystem: 4 for Medkit, 5-6 for Wrench Board.
  - Claude writes the tests: CrossBeam, Elisa (1,500+ tests).
  - Sources: [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon); [Claude blog 4.8](https://claude.com/blog/meet-the-winners-of-our-claude-opus-4-8-build-day-hackathon); [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)
- **Demo-ability tricks**:
  - ARIA's demo mode compresses 72 hours into about 4 minutes. — [GitHub Aria](https://github.com/zestones/Aria)
  - MaestrIA streams reasoning with animated bounding boxes. — [Claude blog 4.7](https://claude.com/blog/meet-the-winners-of-built-with-opus-4-7-claude-code-hackathon)
  - TARA generates a one-click PDF report. — [Claude blog 4.6](https://claude.com/blog/meet-the-winners-of-our-built-with-opus-4-6-claude-code-hackathon)

**Stack tally (sourced projects only)**

| Layer | Seen in |
|---|---|
| Backend | FastAPI (Medkit, Wrench Board, ARIA); Express 5 (CrossBeam, Elisa); Rust axum (Sim Francisco); Bun WS server (Puppet) |
| Frontend | React + Vite (Medkit, ARIA, Elisa, Puppet); Next.js 16 + shadcn + Tailwind (CrossBeam); vanilla JS with no build step (Wrench Board, Sim Francisco) |
| 3D / graph | Three.js (Medkit, Wrench Board, Puppet); D3 (Wrench Board); Blockly (Elisa) |
| Data | Supabase (CrossBeam); TimescaleDB (ARIA); SQLite (Sim Francisco); no DB / on-disk JSON (Wrench Board, Elisa, Medkit) |
| Hosting | Vercel (CrossBeam, Medkit, Tekton, Echo Canvas, Mechanica); Cloud Run (CrossBeam orchestrator, Elisa deploy target); Fly.io (Sim Francisco); Netlify (veTriage) |
| Agent frameworks | Claude Agent SDK, Claude Managed Agents, plain Messages API tool loops, FastMCP |

Not observed in any sourced winner: LangGraph, Vercel AI SDK, Modal. Absence in READMEs is not proof they went unused.

### Inferences (reusable building blocks to prepare ahead, subject to each event's rules on pre-existing code)
1. **Dual-runtime agent loop**: a Messages API tool loop with the same event protocol as the Managed Agents and Agent SDK paths, streamed to the UI over WebSocket or SSE. Wrench Board and ARIA both built this fallback during the event.
2. **Model-tier router**: Haiku for classify, narrate and voice; Sonnet for routine tools; Opus for vision and deep reasoning. Include prompt-caching scaffolding for shared prefixes.
3. **Eval harness**: a YAML or JSON rubric with expert ground-truth cases, an LLM-judge plus deterministic checks, a `validate` CLI that exits nonzero below a gate, and a prompt-keyed response cache for reproducible, cheap re-runs. This mirrors Sim Francisco and MaestrIA.
4. **Verifier / adversarial sub-agent template**: isolated-context grader plus a critic prompt that hunts for overfitting, leakage and fabrication, and a loop that runs until tests pass (as in Tekton).
5. **Grounding guards**: curated citation registry and lookup tools that return `found:false` plus closest matches, an output sanitizer for unverified identifiers, and an abstain/confirm UX.
6. **Document/vision ingestion pipeline**: PDF → page images → per-page vision extraction into a Pydantic or Zod schema → queryable graph or JSON.
7. **Knowledge pack format**: a Skills directory or knowledge JSON, injected at runtime and versioned so its eval lift can be measured.
8. **Voice module**: a LiveKit + Deepgram + Haiku + Cartesia worker, or a lighter Web Speech + ElevenLabs path.
9. **UI shell**: a streaming reasoning/trace panel, an artifact viewer (PDF or image with bounding-box overlays), one-click PDF report export, and a demo-mode time compressor.
10. **Small FastMCP server template**: read-heavy tools with a single write tool, plus a tunnel recipe and the path-secret workaround for Managed Agents' `mcp_servers` header limitation.

The thing that cannot be prepared in advance, and which appears to be the decisive factor, is the domain expertise and real data: the father's carpentry rules, real permit sets, oracle repair cases.

### Gaps
- Exact rules about pre-built code for the Anthropic and OpenAI hackathons were not checked here. Confirm before reusing prepared blocks.
- Number of agents and hours spent are documented only for some projects: Elisa 30 hours; Medkit 4 sessions; Wrench Board 5-6 agents; ARIA 5 agents. Others are unknown.
