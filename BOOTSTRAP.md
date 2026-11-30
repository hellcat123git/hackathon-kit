# BOOTSTRAP: instructions for Claude

You were asked to set up the current repo with hackathon-kit. The kit is the folder that holds this file (call it `<kit>`). The current repo is the hackathon repo (call it `<repo>`). Install everything **into `<repo>` only**. Never install anything globally or user-wide.

1. Check that `<repo>` is a git repo (`git rev-parse --show-toplevel`). If it isn't, ask the user whether to run `git init`.
2. Ask the user for their lane (`frontend` or `backend`) and whether they are the contract owner (`1` or `0`).
3. Preview: `bash <kit>/scripts/install-into.sh <repo> --role <role> --owner <n> --dry-run`. Show the user the files that will be copied, the files skipped because they already exist, and the plugin commands.
4. **Ask before installing plugins.** They are ponytail and superpowers (project scope, `.claude/settings.json`) and impeccable (frontend only, local scope). If the user says yes, use `--third-party yes`. Otherwise use `--third-party no`. RTK is machine-wide and its Claude Code hook is global, so it is never installed by default. Mention it only as an opt-in: `scripts/install-third-party.sh --with rtk`.
   - **Graphify (optional, ask separately):** a codebase knowledge graph. If the user wants it, add `--with graphify` to the preview and the run (it needs `--third-party yes` or `ask`). The skill and hooks stay in `<repo>`; the `graphify` CLI is machine-wide. It matters once the codebase has grown, so it can also be added later: `bash scripts/install-third-party.sh --only graphify`.
5. Run it: `bash <kit>/scripts/install-into.sh <repo> --role <role> --owner <n> --third-party <yes|no>`. It makes the single commit `chore: import hackathon-kit tooling (pre-event, generic, public)`. Pass `--no-commit` if the user doesn't want the commit yet. Don't pass `--force` unless the user asks you to overwrite their files.
6. If `gh` is set up and the repo has a GitHub remote, offer to run `bash scripts/gh-labels.sh`.
7. Tell the user to **restart Claude Code in `<repo>`** so the project plugins, hooks, statusline and MCP servers (playwright, context7) load, then run `/kickoff`.
