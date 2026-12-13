---
name: qa
description: "Use when implemented tickets, a milestone or an integrated feature need independent runtime testing."
disable-model-invocation: true
---

# Independent QA

Use exactly two arguments: feature slug and **one** selector (ticket number, milestone ID, `implemented` or `final`). For M1 use `/qa <feature> M1`, never `/qa M1 final` or multiple selectors. **Same chat as planning or implementation? Stop and give the new-chat command. Production-only? BLOCKED, never run against it. QA cannot approve or merge.** Read ../../conventions.md from this skill's real directory and ../../delegation.md before dispatch.

1. Resolve the spec, decisions, ticket comments and milestone Verify checks. Pin clean source HEAD, actual build identity, peer versions and environment. Reconcile execution with landed changes, not labels alone. List implemented IDs and exclusions; ambiguous or missing required work blocks a pass. Don't grade future tickets. Include affected earlier journeys. Final means all required feature journeys together on the current integrated revision, including previously completed work, not a sum of prior reports.
2. Start from a disposable profile, account, database and local server as applicable. Verify endpoints, test credentials, side effects and reset path before launch. No production, personal data, live payments, unsolicited notifications, shared hardware or destructive resets. Use approved test devices only. Missing isolation, runner or required hardware means BLOCKED for that check; continue other safe cases. Never substitute mocks for a claimed integration. No device for a UI? Still run the real screens, routes and controllers in the project's widget or component harness with its existing test doubles for hardware, and label that evidence `harness`.
3. Attempt the task without developer click instructions. Record friction before inspecting implementation. Exercise every applicable public surface:

| Surface | Evidence |
| --- | --- |
| Web / mobile | Read ../../ui-checks.md. List every state in scope. Then run five focused passes over all of those states: the user journeys, then space, time, touch and state. Give each pass a fresh worker whose brief holds only the scope, the state list, its own ui-checks row and the isolation rules; without workers, finish one pass before starting the next. Use the real build, or the harness when no device is available. Each probe is a throwaway test that reproduces its result. Merge the passes into one coverage grid and rerun every reported failure yourself before listing it. |
| API / job | Send real requests with curl or project client; check status, body, durable readback and absence of duplicate or rejected writes. Exercise retries and partial failure. |
| CLI | Run the binary in a scratch directory. Check exit code, stdout, stderr and files after success, malformed input, interruption and rerun. |

4. Stress **inputs and sequences**, not infrastructure. Use empty, one, missing, Unicode, a 100-character name, real limit ±1 and exact limit, repeated taps/submissions, offline/reconnect and out-of-order completion where applicable. Record seeds for generated data. Follow each through save, reopen and downstream views. Explore a product-specific detour. No unbounded load.
5. Save redacted evidence per ../../templates/qa.md. PASS requires observed expected outcomes for every required check. FAIL includes minimal reproduction and affected ticket. Mark blocked or untested explicitly, never green. Clean up only your own resources. Return failures to /implement. Never edit product code, mark tickets complete or grant approval.
6. **Retest.** When an earlier report for the same selector failed, this run is a retest: read that report and run only its reproductions, the checks covering files changed since its revision, and one happy-path journey. Carry untouched passes forward with a link to that evidence. A new finding fails the retest only if it is P1: data loss, skipped or wrong writes, a crash, a security hole or a blocked required journey. List smaller ones as proposed follow-up tickets for the owner to accept or reject. `final` is never a retest: it runs every required check on the integrated revision.
