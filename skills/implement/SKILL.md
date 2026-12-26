---
name: implement
description: "Use when implementing one work package, a feature's work packages, or a milestone in a repository."
disable-model-invocation: true
---

# Implement

Unified work package and milestone implementation workflow. Automatically adapts when `milestones.md` is present, keeps parallel work package work isolated on sequential short-lived milestone branches, stops at every milestone for explicit owner approval, and never touches production `main`.

Read `.local/conventions.md` if present, else ../../rules/conventions.md relative to this skill's real directory. Same for delegation.md. Implementation may run in the planning chat or a new one, as the owner prefers. /review-work is optional and never a precondition; if a work package is unclear or blocked, ask the owner instead of stopping. Use the project's checkout method wherever this skill says isolated checkout. Only perform Git writes permitted by the owner and repository.

## Iron Laws (No Exceptions)

1. **NEVER merge into or push to `main` (or `master`) — EVER.** Even if the user casually says "merge to main," stop and state that `main` is owner-only production; merge only into the feature/integration `base_branch`. If checked out on `main`/`master` with no integration branch set, **STOP and ask the user** for the feature/integration branch name first.
2. **NEVER self-merge a milestone or start `M(N+1)` without explicit owner approval.** When the active milestone's work packages finish, set status to `awaiting-review` and **STOP**. Even if the user says "I'm busy for hours, don't sit idle, keep moving forward," do **not** merge `<milestone_branch>` into `base_branch` and do **not** start any work package in the next milestone.
3. **NEVER mix out-of-milestone work packages into an active milestone branch.** If invoked with a work package outside the active milestone, stop and warn the user; keep unrelated work on its own branch off `base_branch`.
4. **Short plain-text chat summaries only.** At milestone stops, never generate huge markdown reports or HTML files.

## Step 1: Detect Context Before Touching Code

1. Check `git branch --show-current`.
2. Locate `.local/features/<feature>/spec.md`, `work-packages/` and optional `milestones.md`.
3. If currently on `main` or `master` and no `base_branch` exists yet, **STOP and ask the user** for the feature/integration branch name to cut from `main` before doing any work.
4. Read `.local/lessons.md` if present.

## Rules for every mode

- Give each worker only its own work package file and the spec sections it cites. Never hand a worker the whole plan or other work packages.
- Set the work package's `Status` to `claimed` when work starts and `done` when it is integrated.
- Before marking a work package done, check the result against the spec outcomes it serves, not only its checklist. Stubbed or unwired code that passes tests is not done.
- If a finding changes a later work package (scope, interface, order), update that work package file and tell the owner in one line.
- After each integration, recheck `Blocked by` across the remaining work packages and start the newly ready ones.

## Step 2: Choose Execution Mode

### Mode A — Specific work package passed (`/implement WP-01`)
1. Read the work package file and state its title.
2. **If `milestones.md` exists:** Check whether the work package belongs to the currently `active` (or `changes-requested`) milestone.
   - If the work package is **outside** the active milestone, or the active milestone is `awaiting-review`: **STOP and warn the user.** Ask whether to run it on its own branch off `base_branch` (never touching `<milestone_branch>`) or pick a work package inside the active milestone instead.
3. Check blockers, claim the work package, use `tdd` at agreed seams in isolation, run scoped checks and `code-review`, then integrate it and set its `Status` to `done`. If this completes the active milestone, apply Mode B step 6. Otherwise report what was done and the revision, and let the owner decide what's next. Never mark this as owner approval.

### Mode B — No work package passed AND `milestones.md` exists (Milestone Mode)
1. **Report status first (before asking or coding):**
   - List `approved` (completed) milestones.
   - State the current milestone (`active`, `changes-requested`, or `awaiting-review`), its branch (`<milestone_branch>` off `base_branch`), and its remaining work packages.
2. **If status is `awaiting-review`:** Do not start work packages. Apply Step 3.
3. **Ask execution mode before starting:**
   - **One by one** (sequential work packages on `<milestone_branch>`)
   - **Parallel subagents** (isolated checkouts branched off `<milestone_branch>` for independent frontier work packages, respecting `Blocked by` and serializing work packages that touch shared schema, migrations, routes, generated files, or upload paths)
   - **Pick a specific work package** inside the active milestone
4. Ensure `<milestone_branch>` exists (branched off `base_branch`). Keep subagent handoffs sparse via context pointers (spec, work package path, prior commits).
5. For each work package: build with `tdd` in its isolated checkout, rebase/merge latest `<milestone_branch>` tip into the work package branch, verify tests, then merge reviewed work package into `<milestone_branch>`. For `changes-requested`, fix **only** the reported failure—never pull in next-milestone work packages.
6. When all work packages in the active milestone are resolved: run the full test suite and `code-review` skill on `<milestone_branch>`, fix the review issues on `<milestone_branch>` in one fresh worker, set milestone status to `awaiting-review`, and **STOP** with a short chat summary (scope done, tests run, and `git diff <base_branch>...<milestone_branch>` command).

### Mode C — No work package passed AND NO `milestones.md` exists
1. Ensure you are on a feature/integration branch (never `main`/`master`).
2. **Ask the user before starting:**
   - A **specific work package ID**
   - **All ready work packages one by one**
   - **Independent ready work packages in parallel subagents** (respecting `Blocked by`)
3. Execute with isolated work package checkouts, `tdd`, tests, and `code-review`, landing reviewed work packages onto the feature/integration branch (never `main`). Clean up work package checkouts when done.

## Step 3: Pause and Approval Gate (Milestone Mode)

At every implementation stop (A, B or C), report the feature, implemented work package IDs, revision, the checks you ran and anything you could not verify. For checks that need the owner (a device, an account, a manual step), ask them to run or confirm them, or to skip them. /qa is optional: run it only if the owner asks, in this chat or a new one.

At `awaiting-review`:
- **Owner sends back or a check failed:** Record `changes-requested`, fix only the reported problems on this milestone, rerun affected checks and return to `awaiting-review`.
- **Ask the owner to approve** the current milestone revision, with a short summary of what was checked and what wasn't. Their approval is enough; QA is not required.
- **On explicit owner `"approved"` / `"yes, merge"`:**
  1. Update `milestones.md`: mark status `approved`, record approval date + approved SHA (and, for a shared milestone, the other repo's commit).
  2. Merge `<milestone_branch>` into `<base_branch>` with `--no-ff` (sanitized summary in commit message; **never `main`/`master`**).
  3. Create an annotated Git tag on `<base_branch>` (e.g. `<milestone_branch>`).
  4. Delete `<milestone_branch>` and clean up work package checkouts.
  5. Flip the next milestone to `active` (if any) and **stop to confirm** before starting it. After the last integration the owner can run `/close-feature`; a final /qa is optional.

**Cross-repo rule:** Operate only on the current repository. Never read another repo's private `.local/` state or merge another repo's branch automatically.

## Rationalizations to Reject

| Excuse | Reality |
| :--- | :--- |
| "Owner is busy for 3 hours and said don't sit idle, so I'll start M2." | Never start `M(N+1)` before explicit owner approval of `MN`. Stop at `awaiting-review`. |
| "User casually said 'merge to main when ready.'" | `main` is strictly owner-only production. Never merge or push to `main`; ask to merge into `base_branch`. |
| "All M1 tests are green, so I'll merge `v4-m1` into `upgrades-v4` now." | Green tests are not owner approval. Stop, report concisely, and wait for explicit merge permission. |
| "Picking WP-01 directly saves a turn." | Always report milestone status and ask one-by-one vs. parallel before starting. |
| "I'll write an HTML verification report so it looks thorough." | Short plain-text chat summary only. |

## Red Flags — STOP Immediately

- Running `git merge` or `git push` targeting `main` or `master`
- Claiming any work package from `M(N+1)` while `MN` is `active`, `awaiting-review`, or `changes-requested`
- Merging `<milestone_branch>` into `base_branch` without explicit owner approval in chat
- Starting `/implement` (no work package arg) without first reporting milestone status and asking one-by-one vs. parallel
- Putting an out-of-milestone work package onto `<milestone_branch>`
