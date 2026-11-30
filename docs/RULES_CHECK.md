# Rules check

Ask the organizers **before the event** (Discord, email, or the help desk). Screenshot every answer and save it in a private folder (not in the repo if it shows names). Re-read the official rules page for anything they point you to.

Event: ____ · Rules link: ____ · Asked on (date): ____ · Channel: ____

| # | Question | Answer | Screenshot saved? |
|---|---|---|---|
| 1 | We use generic, public dev tooling (Claude Code agent configs, hooks, skills, doc/pitch templates, no product code): https://github.com/hellcat123git/hackathon-kit. It's imported as one labeled first commit and disclosed in the README. Is that allowed? | | |
| 2 | Is AI-assisted coding allowed, and how must it be disclosed? | | |
| 3 | Is there an open-source requirement (repo public, license)? | | |
| 4 | What's the team size limit? | | |
| 5 | What are the required submission items (video length, repo, live URL, Devpost fields) and the deadlines? | | |
| 6 | How do sponsor prize opt-ins work (how many, how judged)? | | |

## Why this matters
- MLH and many other events require all project work to be done at the event. Libraries, frameworks and public templates are allowed. Open-sourcing your own scaffold just to reuse it is banned (MLH).
- Treating this kit as tooling (like a linter config) is **our inference**; no organizer has ruled on agent configs. Hence question 1.
- MLH disqualifies teams that don't credit AI use. `/submit` writes the disclosure.

## If the answer to Q1 is "no" or unclear
Don't import the kit. Start the repo empty and follow the docs by hand, or ask what form of tooling is acceptable.

## At kickoff
- First commit is exactly: `chore: import hackathon-kit tooling (pre-event, generic, public)`.
- Every submission includes the Disclosure section from `templates/README.submission.md`.
