# Timeline

`/kickoff` fills the clock-time column from the event start and end, and sets `HK_FREEZE_AT` to the 80% time. `/checkpoint` compares progress against this table.

Event: ____ · Start: ____ · End / submission deadline: ____ · Length: ____ h

| % of event | Clock time | Checkpoint | Done? |
|---|---|---|---|
| 0–5% (by about hour 2) | | Idea locked (one sentence), roles, contract v1, `DESIGN.md`, deploy target live with "hello" | |
| 25% | | Skeleton working end to end on mocks; deploy pipeline green | |
| 50% | | **One full real path working** on the deploy URL. If not: cut scope now | |
| 50–80% | | Depth: verifier and evals, polish, demo mode, seed data | |
| 80% | | **Feature freeze** (`HK_FREEZE_AT`); `demo` branch cut by a human; record the backup video | |
| 80–95% | | Rehearse the pitch 3+ times, Devpost page, README, Q&A prep | |
| 95% | | **Submit** (at least 30 min early); check all links while logged out | |

Run `/compact` at each phase change (plan→build, after each merge to `dev`, before demo prep).

## Cut list (drop first → drop last)
Fill at kickoff; reorder at each checkpoint. Never cut the core claim or the entered sponsor feature: those aren't on this list.

| Rank | Feature / task | Issue # | Cost if kept | Cut? |
|---|---|---|---|---|
| 1 (drop first) | | | | |
| 2 | | | | |
| 3 | | | | |
| 4 | | | | |
| 5 (drop last) | | | | |

## Sleep plan
Stagger sleep in 3–4 h blocks so one human is always awake for review and integration. Decide it by the 50% checkpoint.

| Person | Sleep from | Sleep to | Agent tasks left running (low-risk, no watching needed) |
|---|---|---|---|
| Backend | | | e.g. tests, seed data generation |
| Frontend | | | e.g. UI variants, screenshots |

Before sleeping: update `status/<lane>.md` as a handoff note, push WIP to your lane branch. Agents never push to `demo`, submit, or post.
