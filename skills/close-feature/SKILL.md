---
name: close-feature
description: "Use when the owner wants to close or archive a finished feature after final QA."
disable-model-invocation: true
---

# Close feature

Read ../../conventions.md from the real skill directory. Resolve the named feature through the current repository's tracker. This is a feature operation, not ticket resolution, milestone approval or release.

**Preflight without edits.** Inspect the spec, every ticket and comment, parked work, approved milestones, prior work, peer obligations and QA evidence. Check the integrated feature revision and clean source state. Each required milestone needs explicit owner approval and integration. Reconcile every criterion, checked or not:

| Disposition | Required proof |
| --- | --- |
| Delivered | Tracker completion and matching test, revision or runtime evidence |
| Dropped | Explicit owner decision and reason |
| Moved | Owner-approved scope change and a live destination ticket |

Require a passing **final /qa <feature> final** for the complete integrated journey at current HEAD, even without milestones. Separate green milestone reports are insufficient: a later change can break an earlier step. If absent, stale, failed, blocked, or any obligation lacks evidence, **stop before touching the tracker**. Report blockers and the fresh-session command. Never infer completion from a deadline or replace a missing run with code review.

**Close only on owner instruction.** Follow the tracker’s fields, preserving triage separately from execution. Record date, approved revisions, final QA reference, delivered outcomes, dropped/moved decisions and evidence. Tick only proven deliveries. Close the parent using tracker policy. If archival is supported, check for collisions and move just this feature and its attributed evidence, updating the archive index and internal links. Otherwise close in place. Never sweep empty folders, rewrite sibling trackers, reopen archives, commit, merge or deploy. Report what moved, what stayed and any external references to update.
