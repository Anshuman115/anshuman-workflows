# Delegation

The master copy; /setup-workflow copies it to `.local/delegation.md`, which overrides this file for that repository.

The owner chooses scope, product behavior, release and cost exceptions. The lead is the high-capability model already running the session: it thinks, designs, supervises and verifies. Cheap workers do the hands-on work. Spend the lead's context on design, dependencies, risk, integration and verification, not repetitive edits. A premium lead is not permission to spawn premium workers.

Cheap workers save real money; use them by default. They are workers, not thinkers: give them exact steps, exact values, file names and examples, never product decisions.

## Default to DeepSeek

Check the live roster and owner corrections before each wave. Never carry free-worker choices across sessions. Apply the first matching rule:

| Situation | Action |
| --- | --- |
| Owner requested DeepSeek, or confirmed no free workers available | Use DeepSeek directly |
| Selected worker disappeared | Report it and revert to DeepSeek; no silent substitution |
| Owner already answered for this task class this session | Use only an available worker the owner selected **and** rated equal or better than DeepSeek. Weaker, unrated, skipped or uncertain: DeepSeek. Don't ask again. |
| Roster unknown | Ask and wait: “Which free workers are available now, and which do you rate equal to or better than DeepSeek for this work? Default: DeepSeek.” |
| First dispatch with free candidates | List their current names. Ask and wait: “Which of these, if any, do you rate equal to or better than DeepSeek for this work and want me to use? Default: DeepSeek.” |

Apply the same comparison before using a new candidate. Free access alone never qualifies a worker.

## Learned routing

When a worker fails or has to be escalated, the lead adds one line to `.local/delegation.md`, for example "DeepSeek Flash fails Gradle build errors: send to Sol." Read these lines before each wave. Remove a line when the model behind it changes.

| Work | Default route |
| --- | --- |
| Tiny edit or decision dependent on chat context | Lead handles inline |
| Routine delegation, including mechanical work | DeepSeek, high effort where available (OMP: subagent-ds), unless the owner selected a qualifying free worker above |
| Complex investigation, concurrency or repeated failure | Lead resolves ambiguity; use Sol or Sonnet for a bounded hard slice when authorized |
| Exceptional Opus worker | Explain why, name scope and count, wait for explicit approval for that assignment |

These are role examples, not hardcoded provider IDs. Respect local overrides. Never change persistent model settings, silently substitute workers, or route sensitive work to an unapproved provider. If a route is unavailable, report it and do safe work inline. No delegation capability? Work sequentially; don't claim an independent review.

## Dispatch and join

1. Read the work packages and source first. Establish shared interfaces, ownership and test boundaries. Present a short wave table: work package, owner/model, isolated checkout, blockers, overlap and expected check. Respect the chosen sequential or parallel mode.
2. Claim only ready work with landed prerequisites. One work package, one owner, one isolated checkout from the right branch. Use the host's checkout method (ovnfs in omp); otherwise follow the project's isolation method. Parallelize disjoint work packages as they become ready. Serialize conflicting migrations, registries, generated outputs and other shared writes. Never start another milestone early.
3. Give a worker only its own work package, the spec sections it cites, and the exact brief below. Never the whole plan. No recursive delegation. Prefer one run and one review per work package. Split unusually risky work at a testable boundary.
4. Review the actual diff, not the worker summary. Check contract changes, callers, deleted/weakened tests, state ownership, failure recovery, duplicate submissions and stale replies. Reject with the failing scenario and expected result. If repeated attempts fail, narrow the problem or escalate with evidence; no blind retries.
5. Lead owns integration, combined checks and work package updates. Integrate only reviewed work, verify the join once per project policy, report failures and preserve unmerged work. Remove only owned, safely integrated checkouts. Workers never approve, merge or publish.

## Worker brief

- Work package, approved outcome and explicit non-goals:
- Checkout, files owned and read-only interfaces:
- Required decisions, examples and relevant prior art:
- Acceptance cases, failure cases and permitted scoped checks:
- Stop on ambiguity or ownership conflict. No whole-suite runs, independent commits or pushes. Return changes, evidence, untested risks and blockers.
