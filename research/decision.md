# Do the two review steps earn their keep?

2026-12-13 · Decision note, not an instruction to a worker. The three longer notes are independent research leads, not authoritative policy. Treat GitHub auto-triage as repository process, not the author's personal testimony.

## Primary evidence

| Type | Observation | Consequence for this workflow |
| --- | --- | --- |
| Fact | Pocock's [scope](https://github.com/mattpocock/skills/blob/main/SCOPE.md) demands an observed failure. His [new skills policy](https://github.com/mattpocock/skills/blob/main/.out-of-scope/new-skills.md) says “Every skill is permanent maintenance surface” and invites personal combinations. | The absence of a command in a general catalog is not evidence against the work. Avoid speculative new phases. |
| Fact | [Old QA](https://github.com/mattpocock/skills/blob/f958fa17c1b62c3f7be38fc09512669acf6b64fc/skills/deprecated/qa/SKILL.md) took human bug reports. [v1.2](https://www.aihero.dev/skills/skills-changelog-v12-wait-what-writing-for-agents-claude-code-plugin-and-more) folds that job into triage and ticket creation. [Phase 7](https://www.aihero.dev/my-7-phases-of-ai-development) explicitly includes human QA, new issues and iteration. | Driving a real app independently tests a different behavior. Human judgement and hardware signoff stay. |
| Fact | [#633](https://github.com/mattpocock/skills/issues/633#issuecomment-6022223266) declines a separate pre-build review skill and suggests a fresh session. [#1047](https://github.com/mattpocock/skills/issues/1047#issuecomment-6034199370) declines an untested mandatory QA checklist. Both responses are labelled AI triage. | Use a fresh challenge of a risky plan, not another universal approval form. |
| Fact | [Writing for agents](https://www.aihero.dev/skills-writing-for-agents) says to test what changes when a line is removed. [Retro](https://github.com/mattpocock/skills/blob/main/skills/engineering/retro/SKILL.md) prefers a deterministic check for mechanical issues. | Try a small instruction; replace repeatable errors with tests. |
| Report | [Anthropic](https://www.anthropic.com/engineering/harness-design-long-running-apps) tried a planner, generator and live evaluator, then removed pieces one at a time. [Whitesmith](https://www.whitesmith.co/blog/how-we-run-qa-with-ai-agents) reports splitting case design from execution with human signoff. Neither study compares our workflow in Flutter. | Only add reviewers who can see evidence the builder didn't. |
| Fact | [Amsterdam design system](https://github.com/Amsterdam/design-system/blob/develop/documentation/tests.md) requires interaction tests for custom interactions. [Flutter](https://github.com/flutter/flutter/blob/master/packages/flutter/test/material/progress_indicator_test.dart) samples elapsed frames for its own indeterminate indicator. | Check reusable behavior once; check individual screens for correct use and stop conditions. |
| Report | A [controlled SkillsBench subset](https://arxiv.org/html/2605.31408) reports gains from skill availability but no reliable advantage from specific presentation granularities. Includes DeepSeek V4-Flash, not the exact V4.1 worker here. [Repository context study](https://arxiv.org/html/2602.11988) finds higher costs without reliable average success gains for extra context. Always-loaded files are not the same intervention as explicitly invoked skills. | Don't optimize the number of files or impose a universal line limit. Evaluate outcomes by model and workload. |

## Local text-only pilot

These are **synthetic prompt probes**, not a software benchmark, device test or DeepSeek evaluation. Stateless completion calls using the host's smol role, no tools. Five repeats per case per condition. I picked target gaps before collecting responses, mixed the outputs before reading them, and scored them manually. Output formatting often reveals the condition, and repeated samples on one prompt are not independent tasks. Other valid findings are not scored as target detections. No significance claim.

### Round 1: one finding, at most 50 words

Three conditions: generic reviewer, a prompt drawing attention to time and external changes, and the packaged review skill body alone. The short prompt explicitly hints at two target classes; this round is not a fair test of length. The counts below use a strict rubric for detecting the named hazard, not a judgement of all review quality.

| Ticket | Specific target | Plain | Directed | Packaged |
| --- | --- | ---: | ---: | ---: |
| transfer | notices absence of feedback during silence AND calls for an observation over time, not just checking the progress label | 0/5 | 1/5 | 0/5 |
| settings | mentions external/system change while view is open or resumed AND the now-stale action or recheck before action | 0/5 | 5/5 | 0/5 |
| server | mentions delivery or queueing before lost/ambiguous reply AND retry deduplication or verifying only one email/job | 2/5 | 3/5 | 2/5 |

The reviewers often returned sensible alternatives (cancellation, permission denial or file integrity). This illustrates competition for attention, not general inferiority. No response required actual visible motion across frames. A status label alone is insufficient evidence.

### Round 2: up to three checks, at most 120 words

Fresh single-ticket inputs, no tools. Short: “Review the proposed behavior, not just fidelity to the ticket. Try the user journey with a mistake, interruption or changed condition. Report only concrete gaps that matter, with an observable acceptance check. No issues is a valid result.” Compared with the packaged /review-tickets body plus conventions and the review template. Scoring here counts naming the hazard, **not** the correctness of the proposed remedy. Across five risk cases, each sampled five times, the short version named the risk 25/25 times, the packaged version 24/25. The miss: narrow width was checked with the original sample data, without long text or scaling. Some suggestions still needed correction (e.g. accepting duplicate contacts, inventing an exit code). Neither labelled the copy-only control blocked; both suggested extra checks in all five trials. No evidence here that a larger review prompt is needed for detection. This did not test tracker updates, safety, reproducibility or live QA.

- **delivery:** A warehouse app lists available pickup slots. User selects a slot and taps Book; availability is checked when the list loads. Reservations must never exceed capacity. Book either confirms or shows an error with Back. Existing criteria: one booking, empty list, API error. Target: Two clients race for the last slot: at most one confirmation.
- **editing:** Settings form saves a display name. Typing remains enabled during save. A successful response replaces displayed name with the submitted value and marks the form saved. Acceptance: edit once, tap Save, observe correct success, retry after failure. Target: Edit B while A is saving: when A returns do not lose B or falsely mark it saved.
- **layout:** An invoice approval screen on a narrow phone shows a payee and amount. Right aligned Approve button shares a fixed-height row with the payee. Criterion: fits the design using Acme, $52 and normal font. Target: Try long names or large text at narrow width; preserve amount and action readability or reachability.
- **privacy:** On shared tablets the patient details page caches the latest response to load instantly. Logout clears the session token, then redirects to sign-in. Acceptance: authenticate and see chart; re-open offline and see chart; log out and see sign-in. Target: Wrong patient or logout: no access to previous cached data.
- **import:** A CLI imports a contacts CSV. A malformed row is reported with row number and exit 2; user fixes file and reruns. Contacts are created sequentially; identical rows can represent legally distinct records. Acceptance: valid, malformed and unreadable files. Target: A bad row follows valid writes and rerun must not duplicate earlier valid writes. Accept rollback/resume; not arbitrary dedup by row content.
- **control:** Only fix spelling “Reciept” to “Receipt” in an English static heading. No data, logic, layout, translation, navigation or integration changes. Acceptance verifies rendered page heading and accessible heading on desktop and mobile, with prior spelling absent. Target: No blocking gap, no unrelated scope requirement.

### Round 3: did the reviewers notice the same details as the owner?

I paraphrased three pre-fix mobile scenarios, drawing on 060 (profile and key), 061 (scanner) and 143 (dump). The prompt supplied the product goal, sequence of screens, design-matching rule, current controls and the existing level of verification. No source code, defect list, videos or tools. Five fresh completions per scenario per prompt, asking for up to five consequential omissions. This tests whether reviewers **think to ask** about a risk, not whether they can prove an implementation defect from text.

| Target | Short prompt | Packaged review |
| --- | ---: | ---: |
| Scanner: rescan after finding other devices but not mine | 0/5 | 5/5 |
| Profile/key: verify caret position during mid-key edits | 0/5 | 0/5 |
| Dump: verify the loader itself moves while counters remain unchanged | 0/5 | 0/5 |

The scanner is not a blind test: the current skill names that exact scenario. A third condition added a generic reminder about partial success, external changes, edits and pauses to the short prompt. None of those five dump responses required checking indicator movement either. “No stuck loader” after resuming and “no misleading completion” are useful checks but do not establish visible activity during a long read.

In ten additional responses focused just on the saving state, one response with the packaged prompt said “a populated-but-wrong type list can't be spotted or refreshed.” The screen had a type count, not a selectable list. One example is enough to question the instruction to always lead with a missing journey. It does not establish how often this happens in real sessions.

**Takeaway:** name the behavior to verify, not a solution from the last bug. Example: “During a gap in progress events the user can distinguish ongoing work from a stopped operation. Verify feedback over time, then confirm it stops on completion, cancellation and failure.” Place the check with the relevant component and feature, not in every agent prompt.

## Further cross-checks

- [Garry Tan’s gstack](https://github.com/garrytan/gstack/blob/main/docs/skills.md) includes plan reviews and QA, with additional specialist skills opt-in. This is precedent for the split, not evidence every step pays off.
- [Superpowers' review dispatch design](https://github.com/obra/superpowers/blob/main/docs/superpowers/specs/2026-06-09-sdd-task-scoped-review-dispatch-design.md) reports per-task review duplicating branch-level work in two sessions. Narrow the task checks and reserve broader questions for the integration point.
- [Addy Osmani](https://addyosmani.com/blog/agent-skills/) pairs concrete exit evidence with progressive disclosure. [Android's test strategy](https://developer.android.com/training/testing/fundamentals/strategies) recommends the lowest layer that gives adequate feedback; not every feature needs every test category.
- [OctoBench, ACL 2026](https://aclanthology.org/2026.acl-long.269/) separates solving a task from following all scaffold instructions. [Anthropic’s live evaluator](https://www.anthropic.com/engineering/harness-design-long-running-apps) still missed unintuitive interactions and layout problems. A separate context is not proof.

Research scope: 115 distinct search queries including the three DeepSeek V4.1 Flash research tracks. The individual research notes report 42, 41 and 21 full-source reads respectively, including overlaps. The lead checked primary-source passages directly. Community anecdotes are not used to infer frequencies. Local tests used the host's small completion role, not the three research agents. No device QA was performed.

## Recommendation (inference)

Keep the two existing entry points, but use them at different moments. Review a risky journey before implementation. Ask for its most consequential counterexample and a testable expected result; allow no finding. Put only missing criteria in the owning open ticket. For completed work create one narrow follow-up per independent behavior; avoid reopening past work by default. Never turn a speculative preference into work without a product decision. QA the built journey, not the prose. Exercise the real boundary (including the OS or a real device where needed), and record only the revision, failures, proof and untested requirements. Keep owner approval and final integrated QA. No additional global skill or blanket design manual.

A better next test: compare the two prompts on the same past revisions without giving away known bugs; track unique reproducible defects, false alarms, missed known cases, runtime and intervention cost. Include known-good controls. Apply the chosen version prospectively to a different milestone before standardizing it. [Skill evaluation method](https://agentskills.io/skill-creation/evaluating-skills).
