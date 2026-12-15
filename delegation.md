# Delegation

The master copy; /setup-workflow copies it to `.local/delegation.md`, which overrides this file for that repository.

The owner chooses scope, product behavior, release and cost exceptions. The lead is the high-capability model already running the session: it thinks, designs, supervises and verifies. Cheap workers do the hands-on work. Spend the lead's context on design, dependencies, risk, integration and verification, not repetitive edits. A premium lead is not permission to spawn premium workers.

Cheap workers save real money; use them by default. They are workers, not thinkers: give them exact steps, exact values, file names and examples, never product decisions.

## Choosing a worker

Prefer, in this order:

1. **A free, capable model.** Free promotions and free tiers come and go; check what the harness offers now (for example model names ending in `:free`). Free alone never makes a model capable.
2. **A cheap, capable model.** For example DeepSeek V4.1 Flash at high effort: very cheap and fast, but a worker, not a thinker. Give it exact steps.
3. **A stronger mid-cost model** (Sol, Sonnet) for a bounded hard slice, when the owner has authorized it.
4. **Opus**, only with explicit approval for that assignment.

Before the first wave of a session, list the free models available right now that are not rated below, and ask once: “These free models are available: <names>. Which are capable enough for <kind of work>? Default: <cheap model>.” Use the ones the owner names first for that kind of work, and don't ask again this session. Never use an unrated free model for real work; ask instead. If a selected worker disappears or hits a usage limit, report it and fall back one step without retrying; never substitute silently.

Capability ratings carry across sessions as lines in this list. Availability does not: check it again each session.

- subq-savant-1.4 (free, Bifrost; omp: subagent-subq): decent for basic work such as mechanical edits, searches and summaries.
- muse-ember-1.1 (free, Bifrost; omp: subagent-muse): decent for basic work such as mechanical edits, searches and summaries.

## Learned routing

When a worker fails or has to be escalated, the lead adds one line to `.local/delegation.md`, for example "DeepSeek Flash fails Gradle build errors: send to Sol." Read these lines before each wave. Remove a line when the model behind it changes.

| Work | Default route |
| --- | --- |
| Tiny edit or decision dependent on chat context | Lead handles inline |
| Basic or mechanical work | A rated free model (OMP: subagent-subq, subagent-muse); otherwise DeepSeek Flash, high effort (OMP: subagent-ds) |
| Routine delegation that needs more care | DeepSeek Flash, high effort (OMP: subagent-ds) |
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
