---
name: review-work
description: "Optional. Use only when the owner asks to review a feature, milestone or work package before implementation; mainly worth it for UI work."
disable-model-invocation: true
---

# Review work packages

/review-work <feature> [M# | WP-NN | all] defaults to the whole named feature. Optional: run it only when the owner asks. It pays off mostly on UI work; for backend, device or config work keep it short and focus on gaps that would cause rework. A fresh chat is preferred. If you planned the work in this context, say the review is not independent and carry on. Read `.local/conventions.md` if present, else ../../rules/conventions.md relative to this skill's real directory. Read `.local/delegation.md` if present, else ../../rules/delegation.md relative to this skill's real directory before any dispatch.

## Challenge the plan

0. Two quick passes on the spec and work packages first. Coherence: do they contradict each other or leave an outcome with no work package? Feasibility: can each work package actually be built and checked in one session with what the repo has?
1. Read the user goal, spec, decisions and relevant designs. Write down what a newcomer would try, without relying on developer explanations. Then read work packages, comments, dependencies and optional milestones. Include previously built steps at the boundaries; don't reschedule them. Map each outcome to work package IDs and an observable check. Flag missing, duplicated, contradictory, unreachable or cyclic work.
2. Walk each work package from entry to durable outcome. At every step ask what action is visible, what feedback proves progress, how to correct a mistake, and **what if the action succeeds but the user still cannot finish?** Example: a search returns results, but not the one I need. Can I refine or retry without picking a wrong one? An approved screenshot is not an answer. Report the missing path even if the work package faithfully matches the design.
3. For UI, read ../../ui-checks.md and look for states with no observable check for space, time, touch or state. A design frame is not a check for motion, hit area or editing. For services/CLI, look at caller contracts, invalid or absent data, limits, repeated requests, partial writes, timeouts and retries. Report what matters; don't pad the list.
4. Check the handoff between work packages: which step owns persisted state, what counts as complete, what happens on interruption and how another session can test it safely. Check earlier milestone dependencies and whether Verify actually proves the goal.

## Hand off

Lead with the most consequential gap. Write a missing journey as **[successful system response] → [user goal still unmet] → [recovery needed]**. Only then list missing tests. Finding nothing is a valid result: cite the recovery or check already specified. Never invent a control or state the design does not have.

Give each gap a severity, a concrete counterexample, a proposed acceptance criterion and the work package it belongs to. Ask the owner about each gap: fix the work package, accept the risk, or ignore. Record the answers in the work package files, or in ../../templates/review.md when the owner wants a record. With the owner's OK, amend open work packages; propose a new work package only for unowned work. No app edits, resolving work packages or changing approved milestones. The result is advice, not a gate: the owner decides when to start /implement, in this chat or another.
