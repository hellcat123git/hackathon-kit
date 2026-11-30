---
name: checkpoint
description: Compare progress against docs/TIMELINE.md for the current hour and propose cuts from the cut list if behind.
disable-model-invocation: true
---
1. Get the current time (`date`). Read docs/TIMELINE.md, both status/*.md files, and `git log --oneline -15`.
2. Find the checkpoint we should have reached now and compare: done / partly / not done. Use the "Demo-path status" sections as evidence, not intentions.
3. If behind: propose concrete cuts from the TIMELINE cut list (drop-first order) and say what time each buys. Never propose cutting or mocking the core feature or a sponsor feature we're entering for. The human decides; label agreed cuts with `gh issue edit <n> --add-label cut`.
4. If we're at a phase boundary (plan→build, after a merge to dev, before demo prep, freeze), tell the user to run `/compact` now.

Output (≤10 lines): current checkpoint, on track / behind by how much, proposed cuts, next checkpoint and its clock time.
