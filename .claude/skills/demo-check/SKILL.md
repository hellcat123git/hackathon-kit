---
name: demo-check
description: Go/no-go demo readiness check - run demo-verifier locally and on the deploy URL, verify seed data, cached AI responses, backup video and offline fallback.
disable-model-invocation: true
---
1. Run `make demo-check` and note the result.
2. Delegate to the `demo-verifier` subagent: run the docs/DEMO.md happy path against the local build and the deploy URL listed in docs/DEMO.md.
3. Check the docs/DEMO.md pre-demo checklist items that a machine can check: seed data loads, cached model responses exist and demo mode uses them, backup video file exists at the path in DEMO.md, offline fallback works (demo mode with network calls to model APIs disabled). List the rest (hotspot, zoom, notifications, tabs) for the human.
4. Record the result in status/<HK_ROLE>.md under "Demo-path status".

Output (no preamble): `GO` or `NO-GO`, then one line per failing step or missing item with its fix, then the human checklist (≤15 lines total).
