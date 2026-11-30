---
name: escalate
description: Escalate a bug to the Opus escalation-debugger with a ≤30-line problem brief. Use when 2 attempts on the same bug or failing test made no progress.
---
Escalate: $ARGUMENTS

1. Write a problem brief of **≤30 lines**, in this format:
   - Symptom: exact error message or wrong behavior
   - Repro: one command or numbered steps
   - Expected vs actual
   - Tried: each attempt in 1 line, with why it failed
   - Relevant: `file:line` list (≤8), lane (HK_ROLE)
   Get stack traces through `log-summarizer` if they're long; don't paste raw logs.
2. Invoke the `escalation-debugger` subagent with **only the brief**, not the conversation history.
3. Relay its result. If it reports NOT FIXED, stop and ask the human; suggest a cut from the docs/TIMELINE.md cut list.

Output: the brief (so the human can see it), then the debugger's result.
