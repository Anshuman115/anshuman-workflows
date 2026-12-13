---
name: implement
description: "Use when implementing a single ticket, a spec's tickets, or a milestone's tickets in a repository."
disable-model-invocation: true
---

# Implement

Unified ticket and milestone implementation workflow. Automatically adapts when `milestones.md` is present, keeps parallel ticket work isolated on sequential short-lived milestone branches, stops at every milestone for explicit owner approval, and never touches production `main`.

Read ../../conventions.md and ../../delegation.md relative to the real skill directory. Start in a separate implementation session. Require a current /review-tickets handoff for the requested scope; unresolved blockers or changed requirements go back for review. Use the project's checkout mechanism wherever this skill says worktree. Only perform Git writes permitted by the owner and repository.

## Iron Laws (No Exceptions)

1. **NEVER merge into or push to `main` (or `master`) — EVER.** Even if the user casually says "merge to main," stop and state that `main` is owner-only production; merge only into the feature/integration `base_branch`. If checked out on `main`/`master` with no integration branch set, **STOP and ask the user** for the feature/integration branch name first.
2. **NEVER self-merge a milestone or start `M(N+1)` without explicit owner approval.** When the active milestone's tickets finish, set status to `awaiting-review` and **STOP**. Even if the user says "I'm busy for hours, don't sit idle, keep moving forward," do **not** merge `<milestone_branch>` into `base_branch` and do **not** start any ticket in the next milestone.
3. **NEVER mix out-of-milestone tickets into an active milestone branch.** If invoked with a ticket outside the active milestone, stop and warn the user; keep unrelated work on its own branch off `base_branch`.
4. **Short plain-text chat summaries only.** At milestone stops, never generate huge markdown reports or HTML files.

## Step 1: Detect Context Before Touching Code

1. Check `git branch --show-current` and `docs/agents/issue-tracker.md` (if present).
2. Locate the feature's `spec.md`, `issues/`, and check whether `milestones.md` exists alongside them.
3. If currently on `main` or `master` and no `base_branch` exists yet, **STOP and ask the user** for the feature/integration branch name to cut from `main` before doing any work.

## Step 2: Choose Execution Mode

### Mode A — Specific ticket passed (`/implement <ticket>`)
1. Fetch the ticket and state its title.
2. **If `milestones.md` exists:** Check whether `<ticket>` belongs to the currently `active` (or `changes-requested`) milestone.
   - If `<ticket>` is **outside** the active milestone, or the active milestone is `awaiting-review`: **STOP and warn the user.** Ask whether to run it on its own branch off `base_branch` (never touching `<milestone_branch>`) or pick a ticket inside the active milestone instead.
3. Check blockers, claim the ticket, use `tdd` at agreed seams in isolation, run scoped checks and `code-review`, then integrate per tracker rules. If this completes the active milestone, apply Mode B step 6. Otherwise hand off the implemented ticket and revision to fresh /qa. Never mark this as owner approval.

### Mode B — No ticket passed AND `milestones.md` exists (Milestone Mode)
1. **Report status first (before asking or coding):**
   - List `approved` (completed) milestones.
   - State the current milestone (`active`, `changes-requested`, or `awaiting-review`), its branch (`<milestone_branch>` off `base_branch`), and its remaining tickets.
2. **If status is `awaiting-review`:** Do not start tickets. Apply Step 3.
3. **Ask execution mode before starting:**
   - **One by one** (sequential tickets on `<milestone_branch>`)
   - **Parallel subagents** (isolated worktrees branched off `<milestone_branch>` for independent frontier tickets, respecting `Blocked by` and serializing tickets that touch shared schema, migrations, routes, generated files, or upload paths)
   - **Pick a specific ticket** inside the active milestone
4. Ensure `<milestone_branch>` exists (branched off `base_branch`). Keep subagent handoffs sparse via context pointers (spec, ticket path, prior commits).
5. For each ticket: build with `tdd` in its isolated worktree, rebase/merge latest `<milestone_branch>` tip into the ticket branch, verify tests, then merge reviewed ticket into `<milestone_branch>`. For `changes-requested`, fix **only** the reported failure—never pull in next-milestone tickets.
6. When all tickets in the active milestone are resolved: run the full test suite and `code-review` skill on `<milestone_branch>`, fix any review issues on `<milestone_branch>`, set milestone status to `awaiting-review`, and **STOP** with a short chat summary (scope done, tests run, and `git diff <base_branch>...<milestone_branch>` command).

### Mode C — No ticket passed AND NO `milestones.md` exists
1. Ensure you are on a feature/integration branch (never `main`/`master`).
2. **Ask the user before starting:**
   - A **specific ticket number**
   - **All ready tickets one by one**
   - **Independent ready tickets in parallel subagents** (respecting `Blocked by`)
3. Execute with isolated ticket worktrees, `tdd`, tests, and `code-review`, landing reviewed tickets onto the feature/integration branch (never `main`). Clean up ticket worktrees when done.

## Step 3: Pause, Verification, and Approval Gate (Milestone Mode)

At every implementation stop (A, B or C), hand off feature, implemented ticket IDs, integration/build revision, start command and isolated environment requirements. Do not supply a click script or ask this session to certify its own work. Request `/qa <feature> <ticket|M#|implemented>` in a new chat. Without milestones, fix failures and repeat QA before requesting acceptance; final QA is still required for closure.

At `awaiting-review`:
- **Failed or owner sends back:** Record `changes-requested`, fix only reported failures on this milestone, rerun affected checks and return to `awaiting-review` for fresh QA.
- **Missing, blocked or stale QA:** Stop. Even an owner message approving an older revision cannot clear this gate. No merge or next milestone.
- **Passing independent QA at the current clean milestone HEAD:** Show the evidence and ask for explicit owner approval. QA is not approval.
- **On explicit owner `"approved"` / `"yes, merge"` for that verified revision:**
  1. Update `milestones.md`: mark status `approved`, record approval date + verified tag/SHA (and, for a shared milestone, the other repo's tested commit).
  2. Merge `<milestone_branch>` into `<base_branch>` with `--no-ff` (sanitized summary in commit message; **never `main`/`master`**).
  3. Create an annotated Git tag on `<base_branch>` (e.g. `<milestone_branch>`).
  4. Delete `<milestone_branch>` and clean up ticket worktrees.
  5. Flip the next milestone to `active` (if any) and **stop to confirm** before starting it. After the last integration request `/qa <feature> final` in a fresh chat, then owner-directed `/close-feature`.

**Cross-repo rule:** Operate only on the current repository. Never read another repo's private tracker or merge another repo's branch automatically.

## Rationalizations to Reject

| Excuse | Reality |
| :--- | :--- |
| "Owner is busy for 3 hours and said don't sit idle, so I'll start M2." | Never start `M(N+1)` before explicit owner approval of `MN`. Stop at `awaiting-review`. |
| "User casually said 'merge to main when ready.'" | `main` is strictly owner-only production. Never merge or push to `main`; ask to merge into `base_branch`. |
| "All M1 tests are green, so I'll merge `v4-m1` into `upgrades-v4` now." | Green tests are not owner approval. Stop, report concisely, and wait for explicit merge permission. |
| "Picking ticket 01 directly saves a turn." | Always report milestone status and ask one-by-one vs. parallel before starting. |
| "I'll write an HTML verification report so it looks thorough." | Short plain-text chat summary only. |

## Red Flags — STOP Immediately

- Running `git merge` or `git push` targeting `main` or `master`
- Claiming any ticket from `M(N+1)` while `MN` is `active`, `awaiting-review`, or `changes-requested`
- Merging `<milestone_branch>` into `base_branch` without explicit owner approval in chat
- Starting `/implement` (no ticket arg) without first reporting milestone status and asking one-by-one vs. parallel
- Putting an out-of-milestone ticket onto `<milestone_branch>`
