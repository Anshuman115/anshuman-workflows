---
name: what-now
description: "Use anytime the owner asks where things stand, what was done, or which command to run next, including at the start of a fresh session."
disable-model-invocation: true
---

# What now

Read-only. Look at the current chat and the repository, then tell the owner where things stand and the one command to run next. Never edit files, start work or run another skill without the owner's yes.

## 1. Gather the state

- The current chat: the goal being discussed, decisions made, and the last thing done.
- `git rev-parse --show-toplevel`, `git branch --show-current` and `git status --short`, to check you are in the repo the chat is about.
- `.local/`: does it exist, and which features are in `.local/features/`? For the relevant feature, read `spec.md`, each work package's `Status` and `Blocked by`, and `milestones.md` if present.

The chat and the work package files are the record of progress. Treat commits only as a hint: a partial commit is not a finished work package. If the chat and the files disagree, the repo differs from the one in the chat, or several features could be meant, ask one short question instead of guessing.

## 2. Report

```
<Feature>: <stage>
Done: WP-01, WP-02. Claimed: WP-03. Ready: WP-04. Blocked: WP-05 (waits on WP-03).
Milestone: M1 active, 2 of 3 done.            (only if milestones exist)

Next: /implement WP-04 — <one-line reason>
```

Keep it to these lines. Mention one alternative only when it is a real choice.

If a phase just ended, add one line on where to run the next step: stay in this chat when the next step needs this chat's reasoning (grill-me to write-spec is the usual case); start a fresh chat when none of it matters any more; write a handoff only when the work moves to another repo, harness or person.

## 3. Pick the next command

| Situation | Next |
| --- | --- |
| No `.local/` in this repo | /setup-workflow |
| Work from `.scratch/`, `specs/`, `openspec/` or another workflow exists | /migrate-workflow |
| Small fix (one file or one obvious change, no product decision) | No workflow: just do it and run the repo's check |
| New feature or unclear idea | /grill-me |
| Decisions agreed, no `spec.md` | /write-spec |
| Spec exists, no work packages | /split-work |
| UI-heavy plan, owner wants a second look | /review-work (optional) |
| Ready work packages, or an active milestone | /implement |
| Milestone `awaiting-review` | Owner approves or sends back; then /implement |
| All work packages done or dropped | /close-feature |
| Owner wants runtime testing, mainly UI | /qa (optional) |
| A bug to diagnose | diagnosing-bugs |
| Repo lost or messy after many sessions | understand-repo, then untangle-codebase |
| Module or architecture design question | improve-codebase-architecture or codebase-design |
| Agents keep repeating a mistake | /correct |
| Want a second opinion on a decision | discuss-with-agy |
| A design question needs trying out | /prototype |

Skip any skill that is not installed in this session.

## 4. Offer to run it

End with: "Run it now?" If the owner says yes, read that skill and follow it. If the host cannot start it from here, give the exact command to type and stop.
