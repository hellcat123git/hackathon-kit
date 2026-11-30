# Product patterns checklist

Read by `architect` and `/kickoff`. Guidance only: never pre-written code. Patterns come from 2026 Anthropic and OpenAI hackathon winners (sources: `docs/research/Prebuilt hackathon agent systems.md`, "Winners pair a real artifact with grounding and a verifier").

Tick each box at kickoff, or write why it doesn't apply.

## Idea
- [ ] **Narrow and expert.** A real problem a judge can repeat in one sentence: "a tool that does X for Y". Ideally from a field one of you knows.
- [ ] **AI is load-bearing.** Remove the model and the product breaks.
- [ ] **Aha moment lands within 60 s** of the demo starting.
- [ ] **Core doesn't depend** on a flaky external service or a particular person being online.
- [ ] **Doesn't look like the default AI landing page** (see `docs/DESIGN.md` "Never" list).

## Architecture
- [ ] **Real input.** The product takes a real artifact (PDF, image, schematic, audio, document), not only a chat box.
- [ ] **Knowledge as files.** Expert knowledge lives in curated files or skill folders loaded into the prompt. No vector DB unless you clearly need one.
- [ ] **AI that acts and checks itself.** A pipeline or agents with tools, plus a **verifier/critic** against a fixed rubric.
- [ ] **Grounding guards.** Lookups return "not found + closest matches" instead of letting the model invent an answer.
- [ ] **Structured outputs.** Validate with Zod or Pydantic. Stream progress to the UI (SSE or WebSocket) with a visible "trace" panel showing the AI working.
- [ ] **Fixed-logic core, LLM at the edges** for anything safety-critical. Decide in the spec which part is deterministic.
- [ ] **Small eval set** (10–30 expert cases), one command prints a score, so the pitch has a before/after number.
- [ ] **Demo mode.** Seed data, cached model responses (reproducible, works without Wi-Fi), and a feature flag to switch to them. Say so on stage when replaying.
- [ ] **Fallbacks.** A managed or agent runtime falls back to plain API calls; a spare API key is ready.

## Rule
Scope = what the demo script in `docs/DEMO.md` touches. Mock what isn't central (payments, auth, secondary screens). **Never mock the core claim or the sponsor feature.**

Runtime model choice: `docs/MODEL_ROUTING_PRODUCT.md`.
