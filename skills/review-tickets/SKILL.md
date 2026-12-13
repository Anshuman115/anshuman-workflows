---
name: review-tickets
description: "Use when a feature, milestone or ticket needs independent readiness review before implementation."
disable-model-invocation: true
---

# Review tickets

/review-tickets <feature> [M# | ticket | all] defaults to the whole named feature. Use a fresh chat. If you planned the work in this context, stop with the exact new-chat invocation. Read ../../conventions.md from this skill's real directory. Read ../../delegation.md before any dispatch.

## Challenge the plan

1. Read the user goal, spec, decisions and relevant designs. Write down what a newcomer would try, without relying on developer explanations. Then read tickets, comments, dependencies and optional milestones. Include previously built steps at the boundaries; don't reschedule them. Map each outcome to ticket IDs and an observable check. Flag missing, duplicated, contradictory, unreachable or cyclic work.
2. Walk each task from entry to durable outcome. At every step ask what action is visible, what feedback proves progress, how to correct a mistake, and **what if the action succeeds but the user still cannot finish?** Example: a search returns results, but not the one I need. Can I refine or retry without picking a wrong one? An approved screenshot is not an answer. Report the missing path even if the ticket faithfully matches the design.
3. For UI, read ../../ui-checks.md. Each state needs an observable acceptance check for every dimension that applies (space, time, touch, state), or a cited shared-component test that already covers it. A design frame is not a check for motion, hit area or editing. For services/CLI, trace caller contracts, invalid or absent data, limits, repeated requests, partial writes, timeouts, retries and observable side effects. For each applicable surface identify at least one failure specific to this product beyond these prompts.
4. Check the handoff between tickets: which step owns persisted state, what counts as complete, what happens on interruption and how another session can test it safely. Check earlier milestone dependencies and whether Verify actually proves the goal.

## Hand off

Lead with the most consequential gap. Write a missing journey as **[successful system response] → [user goal still unmet] → [recovery needed]**. Only then list missing tests. Finding nothing is a valid result: cite the recovery or check already specified. Never invent a control or state the design does not have.

Record scope, reviewed versions, coverage and verdict using ../../templates/review.md. For each gap give severity, source, concrete counterexample, proposed acceptance criterion and responsible ticket. Separate missing requirements from confirmed defects. With authorization amend existing open tickets first; propose a new slice only for unowned work. Route scope or visual decisions to the owner and approved design source first. No app edits, resolving tickets or changing approved milestones. Recheck changed edges. READY only when all required outcomes are covered and blocking decisions settled; otherwise BLOCKED. Hand off READY scope to a separate /implement chat.
