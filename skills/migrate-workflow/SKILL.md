---
name: migrate-workflow
description: "Temporary. Use when a repository still holds work from an older workflow (Matt Pocock .scratch, Spec Kit, OpenSpec, GSD, Compound Engineering, BMAD, or this workflow's v1 tickets) and it should move into .local/."
disable-model-invocation: true
---

# Migrate workflow

Temporary skill: delete it once every repository is migrated. Move existing planning work into this workflow's `.local/` layout without losing anything and without touching files the project tracks. Never edit a tracked file, including `.gitignore`, `CLAUDE.md` and `AGENTS.md`.

## 1. Set up

If `.local/` does not exist, follow /setup-workflow first (it creates `.local/`, excludes it from Git and copies conventions and delegation).

## 2. Inventory

Look for these sources and note for each one whether Git tracks it (`git ls-files <path>`):

| Source | Typical layout |
| --- | --- |
| Matt Pocock / this workflow v1 | `.scratch/<feature>/spec.md`, `issues/NN-*.md` or `tickets/`, `milestones.md`, `evidence/`, `.scratch/archive/` |
| Matt Pocock setup | `docs/agents/issue-tracker.md`, `triage-labels.md`, `domain.md`, `CONTEXT.md`, `docs/adr/` |
| GitHub Spec Kit | `specs/NNN-<feature>/spec.md`, `plan.md`, `tasks.md`, `.specify/` |
| OpenSpec | `openspec/changes/<change>/proposal.md`, `design.md`, `tasks.md`, `openspec/specs/` |
| GSD | `.planning/` (`PROJECT.md`, `ROADMAP.md`, `STATE.md`, phase folders) |
| Compound Engineering | `docs/plans/`, `docs/brainstorms/`, `docs/solutions/`, `.compound-engineering/` |
| BMAD | `_bmad/`, `docs/prd.md`, `docs/architecture.md`, `docs/stories/` |
| Anything else | A folder of specs, plans or task lists the owner points to |
| Agent instructions | Lines in `CLAUDE.md` or `AGENTS.md` that point at any of the above |

Show the owner one table: source, features found, tracked or private, and the proposed destination. Wait for approval. Migrate one feature first if there are many.

## 3. Map

| From | To |
| --- | --- |
| Feature spec, PRD, proposal | `.local/features/<feature>/spec.md`. Keep the text. Append plan or design documents under `## Implementation decisions`, and any ADR that belongs to the feature under `## Decisions and rationale`. |
| Ticket, issue, story, task file | `.local/features/<feature>/work-packages/NN-slug.md`, keeping its number, title, body, checkboxes, comments and `Blocked by`. Rename the heading to `WP-NN`. |
| One `tasks.md` checklist | Keep it as `.local/features/<feature>/notes/tasks-original.md`. Split it into work packages only if the owner asks (then use /split-work). |
| Old status fields | One `Status:` line: resolved, closed or complete → `done`; claimed or in progress → `claimed`; wontfix → `dropped`; everything else → `open`. Remove triage and execution lines. In an archived feature nothing stays `open` or `claimed`: read the spec's closing notes and use `done` for delivered work, `dropped` for work closed without it. |
| `milestones.md` | Copy as is. Replace "Tickets:" with "Work packages:" and ticket IDs with WP IDs. Keep approvals and SHAs. |
| QA or review reports, evidence | Keep next to the feature, under `.local/features/<feature>/notes/`. |
| Archived features | `.local/archive/<feature>/`, one line each in `.local/archive/index.md`. |
| Private ADRs (`docs/adr/`, untracked or ignored) | Fold each into the spec of the feature it belongs to, archived or not, under `## Decisions and rationale` as `### ADR NNNN: <title>` with the text unchanged. If it belongs to no feature, ask which spec, or offer one line in `.local/lessons.md`. Then delete the ADR files. Tracked ADRs stay where they are. |
| Private setup files (`docs/agents/issue-tracker.md`, `triage-labels.md`, `domain.md`) | Delete once the migration is done; they describe the old tracker. Keep any other file in `docs/agents/` that holds project knowledge. |
| Learnings (`docs/solutions/`, retros) | Offer to add one line per real lesson to `.local/lessons.md`. |
| Glossary (`CONTEXT.md`, `GLOSSARY.md`) | Private (untracked or ignored): move to `.local/glossary.md`. Tracked: leave it where it is. |
| Links inside migrated files | Rewrite old paths to the new ones: `.scratch/<feature>/` → `.local/features/<feature>/` or `.local/archive/<feature>/`, `issues/NN-` → `work-packages/NN-`, an ADR path → its spec section, `GLOSSARY.md` → `.local/glossary.md`. Keep the historical wording otherwise. |

## 4. Move or copy

- **Private, untracked sources** (for example `.scratch/`): move them. After the move, remove the old line from `.git/info/exclude` only if nothing is left under it. If a tracked `.gitignore` holds the line, leave it and tell the owner.
- **Tracked sources**: copy, never move or delete. Ask whether the owner wants the originals removed with `git rm`; if yes, leave that change unstaged-for-commit and tell them. Never commit.
- Never overwrite an existing file in `.local/`. On a name clash, ask.
- **Agent instructions**: never edit a tracked `CLAUDE.md` or `AGENTS.md`. Write `CLAUDE.local.md` at the repo root from ../../templates/claude-local.md and add it to `.git/info/exclude`; if it exists, add only the missing lines. If the tracked file points at the old layout, add one line naming the stale sections and saying `.local/` replaces them, and keep the file short. Claude Code loads `CLAUDE.local.md` after `CLAUDE.md`. omp loads it when it is listed in `contextFiles.extra`; tell the owner if that is not set.

## 5. Verify and report

1. `git status --short` shows nothing new from `.local/` and no change to a tracked file.
2. Every source file maps to exactly one destination, or is listed as left in place.
3. Each migrated feature has a `spec.md`, and each work package has a `Status` and a `Blocked by` line.
4. `rg '\.scratch/|docs/adr/|issues/[0-9]' .local` finds nothing.

Report: features migrated, files moved, files copied, files left in place, and anything the owner must decide. Then suggest /what-now.
