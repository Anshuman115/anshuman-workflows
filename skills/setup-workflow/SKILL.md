---
name: setup-workflow
description: "Use once per repository to set up this workflow's private .local/ folder with the owner's conventions and delegation rules."
disable-model-invocation: true
---

# Setup workflow

Prepare the current repository for this workflow. Safe to rerun: it never overwrites an existing file.

1. Find the repository root with `git rev-parse --show-toplevel`. Not a Git repo? Ask the owner where `.local/` should go.
2. If `.scratch/`, `docs/agents/`, `specs/`, `openspec/`, `.planning/` or `docs/plans/` exists, say that /migrate-workflow can move that work over, and ask before going on.
3. Create `.local/`. Add the line `.local/` to `.git/info/exclude` if it is not there. Then run `git check-ignore .local/x` and confirm it is ignored. If the project's `.gitignore` would commit it, stop and tell the owner.
4. Copy ../../conventions.md and ../../delegation.md (relative to this skill's real directory) into `.local/` only when those files do not exist yet. On a rerun, if a master copy has changed since the `.local/` copy was made, show what changed and ask before merging it in; keep the repo's own additions.
5. Read the project's own agent instructions (`AGENTS.md`, `CLAUDE.md` and similar) and its manifest. Ask the owner, in one short round, only for what the repo does not show:
   - the check command to run after a change (analyze, lint, typecheck or a narrow test);
   - repo-specific rules to add to `.local/conventions.md` (for example "no flutter build unless asked").
   Append the answers under a `## This repository` heading in `.local/conventions.md`.
6. Report in three lines: what was created, what was already there, and the next command (/what-now, or /grill-me for a new feature).

Never create empty feature folders, `glossary.md` or `lessons.md` up front; later skills create them when there is something to write. Never commit, and never edit files the project tracks.
