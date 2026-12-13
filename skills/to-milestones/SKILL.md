---
name: to-milestones
description: "Use when grouping existing implementation tickets into reviewable product milestones before implementation, mid-project, or when re-grouping milestones after tickets change."
disable-model-invocation: true
---

# To Milestones

Group existing tickets into **flat, user-verifiable product milestones** (`M1`, `M2`, `M3`...) recorded in one `milestones.md` file alongside `spec.md` / `issues/`.

Read ../../conventions.md relative to the real skill directory. Reject missing IDs, duplicate membership and dependency cycles. After planning, hand off to /review-tickets in a fresh session.

## Hard Rules (No Exceptions)

1. **Never edit existing ticket files or `spec.md`.** Ticket files (or the configured issue tracker) remain the sole source of truth for status, execution state, requirements, and comments. `milestones.md` stores only ticket IDs, milestone goals, verification checks, branch metadata, cross-repo peer pins, the shared milestone table (rule 6), and milestone gate status.
2. **Flat milestones only (`M1`, `M2`, `M3`...).** Never create nested sub-milestones (`M1a`, `M1b`, `M1a1`, `M1.1`). If the user asks for sub-milestones or a slice feels too large, combine into one flat milestone or split into sequential flat milestones (`M1`, `M2`).
3. **Never target `main` or `master` as `base_branch`.** If the repo is currently on `main`/`master` (or no feature/integration branch exists), **STOP and ask the user** for the feature/integration branch name (e.g. `upgrades-v4`, `feat/<slug>`) before finalizing `milestones.md`. Never silently invent a branch name, and never plan merges into `main`/`master`.
4. **Freeze `approved` milestones on reruns.** When updating an existing `milestones.md`, never rewrite or alter any milestone whose status is `approved`. Only re-group open/future milestones and flag broken dependencies.
5. **Preserve prior work and repo boundaries.** Never revert or reschedule already-resolved tickets—list them under `Completed Prior to Milestones`. Never read or edit another repository's tracker; for cross-repo milestones, link only via shared milestone ID + peer contract + tag/SHA pin.
6. **Features spanning two repos start from one shared milestone table.** The owner approves it once: one row per milestone with ID, user outcome, server routes that go live and the joint check, no ticket IDs. Copy it verbatim into `milestones.md` and place only this repo's tickets under each row; never invent or reorder milestone contents. A screen built earlier on sample data goes live in the row that turns its route on. No table yet? Stop and ask the owner for it.

## Process

### 1. Inspect Tracker, Branch, and Existing State
- Read `docs/agents/issue-tracker.md` (if present) and locate the feature's `spec.md` and `issues/` directory (or configured tracker).
- Check `git branch --show-current`.
- Check whether `milestones.md` already exists right next to `spec.md` / `issues/`.

### 2. Confirm `base_branch` and Branch Naming
- If on `main` or `master`, stop and ask the user for the feature/integration `base_branch` name to cut from `main`.
- Otherwise, propose the current integration branch as `base_branch` and sequential short-lived milestone branches (`<prefix>-m1`, `<prefix>-m2`, ... — e.g. `v4-m1` off `upgrades-v4`).
- Non-participating repos in a cross-repo milestone create no milestone branch.

### 3. Partition Tickets and Validate the DAG
Read all tickets without editing them:
- **Already resolved:** Put in `Completed Prior to Milestones`.
- **Evidence-blocked / `needs-info` / deferred / final all-spec gates:** Park in later milestones or `Parked / Needs Evidence` so they never block an early usable checkpoint, and partial checkpoints never imply the full spec is complete.
- **Open / in-flight tickets:** Group into flat, user-facing milestones where each stop lets the owner review a clean cumulative diff (`git diff <base_branch>...<milestone_branch>`) and verify a real working increment.
- **Dependency validation (mandatory):** For every ticket `T` in milestone `Mk`, every ticket in `T`'s `Blocked by` must be already resolved or in `M1..Mk`—never in `M(k+1)` or later. Surface any boundary conflict to the user to resolve (pull blocker earlier or move `T` later).

### 4. Confirm With the User
Present a concise summary before writing:
- `base_branch` and milestone branch naming
- Flat milestone table: ID, user-facing goal, ticket IDs, branch name, verification check
- `Completed Prior to Milestones`, `Parked / Needs Evidence`, and any dependency boundary conflicts

Iterate until approved.

### 5. Write `milestones.md`
Place `milestones.md` **right next to `spec.md` / `issues/`** so it inherits the repo's existing privacy/gitignore policy. Use this exact shape:

```markdown
# Milestones: <feature>
base_branch: <integration-branch>
protected_branch: main   # never merge or push

## Agent Rules
- Start new tickets ONLY from the `active` milestone on its milestone branch.
- Warn and keep off the milestone branch if asked to run a ticket outside `active`.
- When active tickets finish, set `awaiting-review` and STOP. Never auto-start the next milestone.
- Require independent /qa on the current milestone revision and explicit owner approval before merging into the integration branch. Never merge into `main`/`master`.

## Completed Prior to Milestones
- <ticket IDs already resolved before adopting milestones, or "None">

## Parked / Needs Evidence
- <ticket IDs blocked on evidence/needs-info or final full-spec gates, with 1-line reason>

## M1: <Short User-Facing Goal>
- **Status:** active
- **Branch:** <prefix>-m1
- **Tickets:** <comma-separated ticket IDs only — statuses stay in ticket files>
- **Verify:** <Starting state, real action, observable outcome, failure/recovery and affected earlier journeys for independent QA>
- **Cross-repo peer:** <Optional: peer repo name + shared milestone ID + contract + tag/SHA pinned at review>
- **Approval:** *(pending)*
```

Set `M1` to `active` (or `planned` if the user isn't starting yet) and subsequent milestones to `planned`. Leave all ticket files untouched.

## Rationalizations to Reject

| Excuse | Reality |
| :--- | :--- |
| "Adding `Milestone:` to each ticket file keeps things in sync." | It mutates existing tickets and creates two places to maintain. `milestones.md` alone owns milestone membership. |
| "The user said M1a and M1b, so I'll nest sub-milestones." | Nesting spirals into `M1a1`, `M1b2`. Propose one flat `M1` or two flat sequential milestones (`M1`, `M2`). |
| "We're on `main`, so I'll invent `feat/<slug>` or plan PRs into `main`." | Never guess `base_branch` and never target `main`. Ask the user for the feature/integration branch first. |
| "Copying ticket statuses into `milestones.md` makes it easier to scan." | Copied statuses go stale immediately. Ticket files stay the single source of truth. |

## Red Flags — STOP and Fix

- Editing any `issues/*.md` file or `spec.md`
- Writing `M1a`, `M1b`, `M1.1`, or sub-milestone branches
- Setting `base_branch: main` or `base_branch: master`
- Modifying any milestone already marked `approved`
- Reading or writing another repository's local tracker
