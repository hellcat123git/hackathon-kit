# <Product name>

<One-line pitch: "<Product> is X for Y.">

- **Demo video:** <link, unlisted, ≤ event limit>
- **Live URL:** <link>
- **Test login:** <user> / <password> (test account only)

![screenshot or GIF](<path>)

## The problem
<Persona + pain in 2–3 sentences, with one number if you have it.>

## How it works
<3–5 sentences: input → pipeline → verifier → output.>

```mermaid
flowchart LR
  User --> Frontend --> Backend --> Model[(Model tiers)]
  Backend --> Verifier
```
<Replace with the real architecture.>

**Models:** <e.g. Haiku triages, Sonnet generates, Opus verifies, and why.>
**Eval:** <n cases; score before → after.>

## Judging criteria
| Criterion | Where we show it |
|---|---|
| <criterion> | <feature / demo moment> |

## Sponsor tech used
### <Sponsor 1>
<What it does in the core path, and why it matters.>

## Run locally
```bash
<setup and run commands>
```

## Disclosure
- **Pre-event tooling:** we imported [hackathon-kit](https://github.com/hellcat123git/hackathon-kit) as the first commit (`chore: import hackathon-kit tooling (pre-event, generic, public)`). It is generic, public dev tooling: Claude Code agent configs, hooks, skills, and doc/pitch templates. It contains **no product code**.
- **Third-party libraries, templates and assets:** <list, with licenses>
- **AI tools used and how:** <e.g. Claude Code (models used, for what: planning, implementation, review); AI-generated assets; any AI in the product itself.>
- **Built during the event:** <everything in the product: list the main parts. All application code was written between <start> and <end>.>
- **Real vs mocked:** <what is live, what is cached or mocked in the demo.>

## What we learned
<2–3 bullets.>

## What's next
<What breaks first; the one next step.>
