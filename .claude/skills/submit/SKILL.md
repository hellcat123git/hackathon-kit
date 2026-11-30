---
name: submit
description: Draft the submission README and Devpost page with the mandatory disclosure section, map judging criteria and sponsor prizes to features, and check every link works logged out.
disable-model-invocation: true
---
1. Gather facts: both status/*.md files, docs/DEMO.md, docs/TIMELINE.md (judging criteria, sponsor prizes), `git log --oneline` since the kit import commit.
2. Delegate to the `writer` subagent twice: templates/README.submission.md → README.md, and templates/DEVPOST.md → docs/submission/DEVPOST.md. Pass it the facts and git log.
3. Verify both drafts contain the **disclosure** section: pre-event tooling = hackathon-kit (public link, generic, no product code); AI tools used and how (Claude Code with model routing, plus any runtime models); what was built during the event. Add it if missing. Never hide the kit or AI use.
4. Check the judging-criteria table: every criterion and every sponsor prize maps to a concrete feature or a `TODO(human)`.
5. Check every URL in both files is reachable logged out: `curl -sSL -o /dev/null -w "%{http_code} %{url_effective}\n" <url>`. Flag non-200 responses and redirects to a login page. Check the repo is public: `gh repo view --json visibility`.

Output (≤12 lines): files written, broken links, unmapped criteria, `TODO(human)` items. Remind the human to submit at least 30 min before the deadline.
