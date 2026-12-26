---
name: setup-workflow
description: "Use once per repository to set up this workflow's private .local/ folder with the owner's shared rules, such as conventions and delegation."
disable-model-invocation: true
---

# Setup workflow

Prepare the current repository for this workflow. Safe to rerun: it never overwrites an existing file.

1. Find the repository root with `git rev-parse --show-toplevel`. Not a Git repo? Ask the owner where `.local/` should go.
2. If `.scratch/`, `docs/agents/`, `specs/`, `openspec/`, `.planning/` or `docs/plans/` exists, say that /migrate-workflow can move that work over, and ask before going on.
3. Create `.local/`. Add the lines `.local/` and `CLAUDE.local.md` to `.git/info/exclude` if they are not there. Then run `git check-ignore .local/x CLAUDE.local.md` and confirm both are ignored. If the project's `.gitignore` would commit either, stop and tell the owner.
4. Copy every `.md` file in ../../rules/ (relative to this skill's real directory) into `.local/` under the same name, only when that file does not exist there yet. List the folder instead of assuming its names: the owner adds rule files over time, and a rerun brings in the new ones. If a master copy has changed since the `.local/` copy was made, show what changed and ask before merging it in; keep the repo's own additions.
5. Write `CLAUDE.local.md` at the repo root from ../../templates/claude-local.md if it does not exist; if it does, add only the missing lines. For every rule file copied in step 4 that it does not mention, add one line, ``- Follow `.local/<file name>`: <what it covers>.`` Keep the rest to a few lines. Then make it discoverable: if `CLAUDE.md` exists and does not mention `CLAUDE.local.md`, append one line, `Also read CLAUDE.local.md: this repository's private workflow notes.`, and show the diff. Never create a new `CLAUDE.md` and never commit either file. On a rerun, skip what is already there.
6. Read the project's own agent instructions (`AGENTS.md`, `CLAUDE.md` and similar) and its manifest. Ask the owner, in one short round, only for what the repo does not show:
   - the check command to run after a change (analyze, lint, typecheck or a narrow test);
   - repo-specific rules to add to `.local/conventions.md` (for example "no flutter build unless asked").
   Append the answers under a `## This repository` heading in `.local/conventions.md`.
7. Report in three lines: what was created, what was already there, and the next command (/what-now, or /grill-me for a new feature).

Never create empty feature folders, `glossary.md` or `lessons.md` up front; later skills create them when there is something to write. Never commit, and never edit files the project tracks.
