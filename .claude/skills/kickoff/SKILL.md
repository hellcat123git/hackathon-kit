---
name: kickoff
description: Event kickoff - collect event facts, fill CLAUDE.md Project line, TIMELINE and DEMO skeleton, lock a one-sentence idea, then hand off to architect for contract v1.
disable-model-invocation: true
argument-hint: "[event name]"
---
Run the hackathon kickoff. Event: $ARGUMENTS

1. **Ask** (one message, wait for answers): event name, rules link, start and end time (with timezone), theme/tracks, sponsor prizes, judging criteria, team roles (who is frontend/backend, who owns the contract). Remind them to answer the open questions in docs/RULES_CHECK.md with organizers.
2. **Fill**:
   - docs/TIMELINE.md: convert every % checkpoint to real clock times from start/end; keep the cut list and sleep plan sections.
   - Tell each person to set in `.claude/settings.local.json` → `env`: `HK_ROLE` (frontend|backend), `HK_CONTRACT_OWNER` (0|1), and `HK_FREEZE_AT` = the 80% feature-freeze time as ISO 8601 with offset. Do not edit their local file for them.
3. **Idea**: brainstorm until there is ONE sentence: "a tool that does X for Y". Use the Superpowers `brainstorming` skill if installed; otherwise ask one question at a time and propose 2-3 options. Score candidates against docs/PRODUCT_PATTERNS.md.
4. **Check** the idea against each judging criterion and sponsor prize, and the "wow in 30 s" test: what does a judge see in the first 30 s of the demo? If it fails, go back to 3.
5. **Write** CLAUDE.md section 1 ("We are building X for Y.") and the docs/DEMO.md happy-path skeleton (numbered steps with exact inputs, wow moment first).
6. **Design** (frontend person): fill docs/DESIGN.md. If Impeccable is installed, use `/impeccable init` and `/impeccable document` and merge the result into docs/DESIGN.md; otherwise fill the template by hand.
7. **Hand off** to the `architect` subagent: contract v1 (smallest contract for the DEMO.md path) plus the task breakdown in docs/plan/. Then the contract owner runs `/contract` to commit it, and tasks become issues (`gh issue create -l fe|be`, template templates/ISSUE.md).
8. Tell the user to run `/context`, note the baseline in status/<role>.md, and run `/compact` before building.

Output: the one-sentence idea, the freeze time, and the next 3 actions per lane (≤12 lines).
