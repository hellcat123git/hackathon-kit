# Product runtime model routing

This is about which model **the app calls at runtime** (judges score it as "use of AI"). It is not about which model writes the code; that is dev routing in `CLAUDE.md` and the subagent frontmatter. Guidance only; the code is written at the event.

| Task in the product | Model tier |
|---|---|
| Classification, extraction, routing, short voice turns, simple formatting | Haiku |
| Default generation, tool-using agents, most pipeline steps | Sonnet |
| Hard reasoning, vision on complex documents, the verifier/critic, planning | Opus |

## Rules
- Get the **current model IDs** from the Claude API docs at the event (`claude-api` skill). Don't hardcode IDs from memory.
- Use **prompt caching** for long system prompts and knowledge files.
- Use **structured outputs and tool use** instead of parsing free text.
- **Log tokens per request** in dev, so the pitch can quote cost per run.
- **Say the routing in the pitch** ("Haiku triages, Opus verifies"). Judges score deliberate model use.
- Put the model ID per task in one config place, so a swap is a one-line change.

## Fill at kickoff
| Pipeline step | Tier | Why | Cached prompt? |
|---|---|---|---|
| | | | |
