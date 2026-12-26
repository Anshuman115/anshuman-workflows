---
name: split-work
description: "Use when a spec, plan or conversation should be broken into work packages with blocking edges, and optionally grouped into milestones."
disable-model-invocation: true
---

# Split work

Break a spec, plan or conversation into **work packages** (WP-01, WP-02, …): tracer-bullet vertical slices, each sized for one fresh agent session, each declaring the work packages that **block** it. Then, for larger features, offer milestones.

Read `.local/conventions.md` if present, else ../../rules/conventions.md relative to this skill's real directory. Read `.local/lessons.md`, `.local/glossary.md` and any existing `docs/adr/` if present (read only). Give each work package observable normal, boundary and recovery criteria and the public surface to exercise. Include handoffs between work packages.

## 1. Gather context

Work from the conversation. If the owner names a feature or spec path, read `.local/features/<feature>/spec.md` in full. If the owner gives an external issue number or URL, read its full body and comments. Never close or edit that external issue.

## 2. Explore the codebase

If you have not already, read the code the feature touches. Use the project's own vocabulary in titles. Look for prefactoring that makes the change easy: "Make the change easy, then make the easy change."

## 3. Draft work packages

<vertical-slice-rules>

- Each work package cuts a narrow but COMPLETE path through every layer it needs (schema, API, UI, tests): vertical, not one layer.
- A finished work package is demoable or verifiable on its own.
- Each work package fits in one fresh agent session.
- Prefactoring comes first.

</vertical-slice-rules>

Give each work package its **blocking edges**: the work packages that must finish before it starts. No blockers means it can start now.

**Parallel safety.** Two work packages that write the same files, schema, migration, registry, generated output or shared state cannot run side by side. Make one block the other, or merge them.

**Wide refactors are the exception to vertical slicing.** A wide refactor is one mechanical change (rename a column, retype a shared symbol) that breaks many call sites at once. Sequence it as **expand–contract**: expand (add the new form beside the old), migrate call sites in batches sized by blast radius (per package or directory; each batch its own work package, blocked by the expand; checks stay green because the old form still exists), then contract (delete the old form, blocked by every batch). If the batches cannot stay green alone, they share one integration branch and all block a final integrate-and-verify work package.

## 4. Check with the owner

Show the breakdown as a numbered list: title, blocked by, and what it delivers end to end. Ask whether the size is right, whether each blocking edge is real, and whether any work package should merge or split. Iterate until the owner approves.

## 5. Write the work packages

One file per work package at `.local/features/<feature>/work-packages/NN-slug.md`, numbered from 01 in dependency order, keeping existing numbers. Use ../../templates/work-package.md:

```markdown
# WP-NN: <outcome>

Status: open
Blocked by: <WP IDs or none>

## What to build
The end-to-end behaviour this work package makes work, from the user's side.

## Acceptance criteria
- [ ] Normal journey and observable result
- [ ] Boundary or invalid input and expected response
- [ ] Correction, interruption or retry and resulting state

## Verification

## Comments
```

Avoid file paths and code snippets; they go stale. Exception: a prototype snippet that pins a decision (state machine, schema, type shape) more precisely than prose.

Work packages stay local. If the feature has an external issue (Jira, GitHub), link it once in the spec; do not create one external item per work package unless the owner asks.

## 6. Milestones (only for larger features)

With five work packages or fewer, do not suggest milestones. With more, propose a grouping in one line, for example: "9 work packages. Group into M1 (WP-01 to WP-04, telemetry reaches Loki) and M2 (WP-05 to WP-09, survives outages)?" Write milestones only if the owner agrees or asks.

Before writing, check `git branch --show-current` and whether `milestones.md` already exists. Show the owner the table (ID, goal, work packages, branch, Verify) plus done and parked work packages, and write it only after they approve.

Rules:
- Flat milestones only: M1, M2, M3. No M1a or M1.1.
- A milestone ends where the owner can see or test something meaningful.
- Every work package in Mk has its blockers done or in M1..Mk, never later. Reject missing IDs and dependency cycles.
- Each work package belongs to exactly one milestone. Grouping lives only in `milestones.md`, which holds IDs only: never copy statuses into it and never add a milestone field to work package files.
- Already-done work packages go under "Done before milestones" and are never rescheduled. Work packages waiting on the owner go under "Parked" so they never block an early milestone.
- A feature spanning two repos starts from one shared milestone table the owner approves once (ID, user outcome, server routes that go live, joint check). Copy it as-is into each repo's `milestones.md` and list only this repo's work packages under each row. No table yet? Ask the owner for it.
- Never use `main` or `master` as base branch. If on one of them, ask the owner for the integration branch name.
- On a rerun, never change a milestone marked `approved`.

`milestones.md`, next to `spec.md`:

```markdown
# Milestones: <feature>
base_branch: <integration-branch>

## Done before milestones
- <WP IDs or "None">

## Parked
- <WP IDs waiting on the owner, with a one-line reason, or "None">

## M1: <user-facing goal>
- **Status:** active
- **Branch:** <prefix>-m1
- **Work packages:** WP-01, WP-02
- **Verify:** <starting state, real action, observable outcome the owner can check>
- **Approval:** (pending)
```

Set M1 to `active` and later milestones to `planned`.

Stop after writing. The owner can run /implement now. Mention /review-work only for UI-heavy work, as optional.
