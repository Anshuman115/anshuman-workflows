---
name: qa
description: "Optional. Use only when the owner asks for runtime testing of implemented work packages, a milestone or a feature; mainly worth it for UI work."
disable-model-invocation: true
---

# QA

Optional: run only when the owner asks. It pays off mostly on UI work. Arguments: feature slug and a selector (work package number, milestone ID, `implemented` or `final`); if the selector is missing or unclear, ask. A fresh chat is preferred; in the planning or implementation chat, say the run is not independent and carry on. **Never run against production. QA cannot approve or merge.** Read `.local/conventions.md` if present, else ../../rules/conventions.md relative to this skill's real directory. Same for delegation.md.

Scale the run to the request. The owner may ask for a few named checks; run those and stop. The steps below describe a full run.

1. Read the spec, work package comments and milestone Verify checks. Note the source revision and build you test. List what you will test and what you will skip; if the scope is unclear, ask. Include affected earlier journeys when the owner wants them.
2. Use disposable or test data, accounts and devices. No production, personal data, live payments, unsolicited notifications or destructive resets. If a check needs isolation, hardware or access you don't have, ask the owner: run it themselves, give access, or skip it. No device for a UI? Run the real screens in the project's widget or component harness and label that evidence `harness`.
3. Try the task without developer click instructions. Exercise the surfaces in scope:

| Surface | Evidence |
| --- | --- |
| Web / mobile | Read ../../ui-checks.md. List the states in scope, then check the user journeys and the space, time, touch and state dimensions over them. Split the passes across workers only when the scope is large. Use the real build, or the harness when no device is available. Rerun every failure yourself before listing it. |
| API / job | Send real requests with curl or project client; check status, body, durable readback and absence of duplicate or rejected writes. Exercise retries and partial failure. |
| CLI | Run the binary in a temporary directory. Check exit code, stdout, stderr and files after success, malformed input, interruption and rerun. |

4. Where it fits, stress inputs and sequences: empty, one, missing, Unicode, long values, limit ±1, repeated taps or submissions, offline and reconnect, out-of-order completion. No unbounded load.
5. Report in chat: PASS, FAIL or SKIPPED per check, with a short reproduction for each failure and the affected work package. Save a report per ../../templates/qa.md only when the owner wants a record. Never edit product code, mark work packages complete or grant approval; the owner decides what happens with the results.
6. **Retest.** After a failed run, rerun only its reproductions, the checks around the changed files and one happy path, unless the owner asks for more. List smaller new findings as proposed follow-up work packages for the owner to accept or reject.
