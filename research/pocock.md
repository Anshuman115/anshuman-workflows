# Matt Pocock: what he actually says about lean skills, planning review, QA, TDD and evals

Research date: 2026-12-13. Upstream snapshot: `mattpocock/skills` at `main` (1,124 open+closed issues returned by search; README reports 345,793 stars at fetch time).

**Question under test:** is a separate `/review-tickets` step plus an independent `/qa` skill plus explicit interaction rules over-engineering, measured against Matt Pocock's "lean agent skills" position? The trigger case is a Flutter app whose tests passed while three real defects shipped: a static loader, a stale Bluetooth ON tap, and a wrong hit target.

**Labels used below:**
- **FACT** — read directly in a primary source (his repo, his talk transcript, his issue reply).
- **REPORT** — a third party's measurement or account, not independently reproduced here.
- **INFERENCE** — my reasoning from the evidence; not his words.

---

## 1. Counts and method

- **15 web searches** across: his interviews, his talks, TDD counter-evidence, skill length, evals, QA practice, ticket review, process-theater critiques, community reaction.
- **42 distinct full sources read**, not snippets. Includes 11 GitHub issues (`#243, #325, #479, #489, #508, #514, #1000, #1047, #1089, #1124, #1340`), 9 raw repo files, 4 conference-talk transcripts, 3 podcast/interview pages, 2 Hacker News threads, 2 Reddit threads, 2 independent reviews, 2 research syntheses.
- **3 code examples** inspected inside the sources (a tautological constant assertion, a source-text-order assertion, a mocked `AudioContext`), all from his own AI Engineer Paris talk.
- **Community comments** sampled from HN and Reddit; scores and usernames preserved where quoted.
- **Not found:** any public statement by Pocock endorsing a separate `/review-tickets` skill, an independent `/qa` skill, a Flutter-specific workflow, or a formal eval harness for his own skills. Absence is stated rather than guessed.

---

## 2. What he ships, in his own words

**FACT — the pitch is explicitly anti-framework.** From the README:

> "Developing real applications is hard. Approaches like GSD, BMAD, and Spec-Kit try to help by owning the process. But while doing so, they take away your control and make bugs in the process hard to resolve."

> "These skills are designed to be small, easy to adapt, and composable. They work with any model."

Source: https://github.com/mattpocock/skills

**FACT — the catalog is curated against a two-part bar, and size is explicitly not a defence.**

> "An idea or feedback issue stays open only if it clears **both** parts:
> 1. **Observed failure.** It describes something that went wrong in a real session: what you ran, what the skill did, what you expected. A hypothetical improvement ("it would be better if...") does not clear this part.
> 2. **Fits the philosophy.** It does not match anything in `.out-of-scope/` or a past rejection, and it is not a config option, a harness-specific branch, or a tweak to suit one person's workflow."

> "Size is irrelevant: a one-word fix and a rewrite face the same bar."

Source: https://github.com/mattpocock/skills/blob/main/SCOPE.md

**FACT — new skills are closed, and composition is the stated reason.**

> "The catalog is the set of skills I use myself every day, and it's deliberately small. Every skill is permanent maintenance surface... The shorter and fewer the skills, the cheaper they are to keep correct."

> "The rule I apply to my own ideas applies here too: if you can compose the behaviour from existing skills, it doesn't get a new skill. Most proposals are a specific workflow built out of grilling, `to-spec`, `to-tickets`, `implement` and friends, and that composition belongs in your own prompts or your own skills."

Source: https://github.com/mattpocock/skills/blob/main/.out-of-scope/new-skills.md

**FACT — "skill hell" is his name for the failure mode your question is about.** In the Missing Manual talk:

> "Skill hell is where you have all of these skills available, freely available, that you can download, contribute to, you can figure out on your own. But you don't really know how the pieces all work together. You can't tell a good skill from a bad skill."

> "Massive skills are usually a kind of symptom of something else going wrong."

> "Smaller skills are just easier to maintain, easier to audit, fewer words to think about."

Source: https://ai.engineer/talks/UNzCG3lw6O0-building-great-agent-skills

**INFERENCE:** by his own catalog rule, `/review-tickets` and `/qa` would not enter *his* repo. But he says the same thing repeatedly about forks: the catalog is one person's daily set, not a standard, and editing is encouraged. So "would Matt merge this?" and "is this over-engineering?" are different questions. Only the second is answerable from evidence.

---

## 3. Skill length: what "lean" actually means to him

**FACT — the operational target is the size of `SKILL.md`, not the absence of reference material.** From the talk:

> "Tip #3: Make SKILL.md as small as possible."

> "Smaller skills are just easier to maintain, easier to audit, fewer words to think about. And every time you shave off a word, that is a token shaved."

> "Hide branching reference material behind context pointers."

**FACT — `grill-me` is a one-line wrapper; the substance lives in `grilling`.** The talk slide shows:

```
---
name: grill-me
description: A relentless interview to sharpen a plan or design.
disable-model-invocation: true
---

Run a `/grilling` session.
```

Source: https://ai.engineer/talks/UNzCG3lw6O0-building-great-agent-skills

**FACT — `implement` is genuinely short, but not content-free.** Scott Logic measured it:

> "Looking at the Skill itself, it is just six lines long."

Source: https://blog.scottlogic.com/2026/10/19/an-honest-review-of-matt-pococks-skills.html

The `docs/engineering/implement.md` page is long (rules, questions, failure modes), but that page is human documentation, not the always-loaded skill. This is the distinction he keeps making: **the skill stays thin; the explanation lives beside it.**

**FACT — `writing-for-agents` is long because it is a reference, and it is explicitly a reference about pruning.**

> "Reference for writing any document an agent consumes: a skill, an `AGENTS.md` / `CLAUDE.md`, a doc reached by a pointer."

> "**Sprawl** is the failure mode here: a document simply too long, even when every line is live and unique."

> "Hunt **no-ops** sentence by sentence: an instruction the model already obeys by default pays load to say nothing. The test (does it change behaviour versus the default?) is model-relative, not reader-relative... settle it by running the document, not by debate."

Source: https://github.com/mattpocock/skills/blob/main/skills/productivity/writing-for-agents/SKILL.md

The independent write-up by Chenmi measured this file at 81 lines / 10,966 bytes and called it "a formal language for designing instructions" — long as prose, but it is loaded only when someone is writing agent docs. Source: https://chenmi.tech/posts/2026/matt-pocock-skills-v1-2

**INFERENCE:** "lean" for Pocock means *thin always-loaded surface, aggressive pruning, and length that is earned by a distinct branch*. It does not mean "no rules." A 200-line reference file behind a pointer is consistent with his position; a 20-line checklist repeated in three skills is not.

---

## 4. Interaction rules: he has them, and they are deliberately minimal

This is the strongest direct evidence against the "he is anti-structure" reading. He has an explicit, written interaction model.

**FACT — skills interact by naming the Skill tool, not by prose cross-references.**

> "Dependencies are expressed as an explicit instruction to **call the Skill tool** with the named skill (`Call the Skill tool with "grilling"`), not deep `../other-skill/FILE.md` cross-references, and not a bare `/skill`-style mention left for the model to interpret. Naming the tool is what gets it fired."

> "A user-invoked skill may invoke model-invoked skills, but it can never reach another user-invoked skill."

> "The Skill tool takes one skill per call. A step that needs two skills is two calls, not one call with two names."

Source: https://github.com/mattpocock/skills/blob/main/.agents/invocation.md

**FACT — he refuses to put recursion guards in skill prose, and states the principle.**

> "The harness should be responsible for stopping infinite subagent loops, not skills. The harness decides which tools and skills a sub-agent can reach and how deep nesting can go, so a limit set there holds for every skill at once. A guard written into one skill's prose covers only that skill, costs tokens on every run, and still depends on the model choosing to obey it."

Source: https://github.com/mattpocock/skills/blob/main/.out-of-scope/subagent-recursion.md

**FACT — grilling has no question cap, by design.**

> "The `/grill-me` skill (and grilling sessions inside other skills) does not enforce a maximum number of questions. Requests to add a configurable cap or hard ceiling are out of scope."

> "some plans need three questions, some need fifty."

Source: https://github.com/mattpocock/skills/blob/main/.out-of-scope/question-limits.md

**INFERENCE:** "interaction rules" are not over-engineering *in his frame* when they are (a) few, (b) mechanical, and (c) enforced by the harness or by one explicit tool call. They become over-engineering when they are prose reminders the model must remember to obey. That is the same test he applies to recursion guards and question caps.

---

## 5. Planning and ticket review: the function exists, the separate skill does not

**FACT — there is no `/review-tickets` skill in the catalog.** The planning chain is `grill-with-docs → to-spec → to-tickets → implement → code-review`. Source: README Reference section, https://github.com/mattpocock/skills

**FACT — but `to-tickets` contains a human approval checkpoint.** Step 4 is literally a quiz:

> "### 4. Quiz the user
> Present the proposed breakdown as a numbered list. For each ticket, show: **Title**, **Blocked by**, **What it delivers**.
> Ask the user: Does the granularity feel right? Are the blocking edges correct? Should any tickets be merged or split further?
> Iterate until the user approves the breakdown."

Source: https://github.com/mattpocock/skills/blob/main/skills/engineering/to-tickets/SKILL.md

**FACT — a proposal to make that quiz stricter (Gherkin scenarios + QA checklist on every ticket) was rejected, because it was not field-tested.**

> "Skills only change in response to a failure seen in a real session, and this one is, as you note, not yet field-tested: it reshapes `to-tickets` and replaces `implement` by design. If a real run shows acceptance criteria that graded nothing, please open an issue with that run."

Source: https://github.com/mattpocock/skills/issues/1047

**FACT — a separate guided-QA / walkthrough skill was rejected as a new-skill proposal.**

> "I'm not taking new skill proposals... your local version is a good place for it."

Source: https://github.com/mattpocock/skills/issues/489

**FACT — a 26-skill description rewrite backed by a routing eval was rejected because it rested on a harness quirk, not a real-session failure.**

> "A 26-skill rewrite of every description needs a failure seen in a real session with these skills, and the case here rests on Hermes ignoring `disable-model-invocation`, which is a harness behaviour to report there."

Source: https://github.com/mattpocock/skills/issues/1000

**REPORT — independent evidence that plan review is the cheapest place to be wrong.** A practitioner running a three-layer review system writes:

> "**a wrong decision is cheapest to fix before any code exists.** Bad sequencing caught in a plan costs a paragraph. The same mistake caught in review costs hours of rework and the tokens burned rebuilding on the wrong foundation, and caught after merge it costs a follow-up ticket."

Source: https://davidgolverdingen.nl/en/insights/review-the-plan-not-just-the-code

**INFERENCE:** `/review-tickets` is not over-engineering *as a function*; Pocock already has it as an inline quiz. It is over-engineering *as a second skill* if it repeats what `to-tickets` step 4 already does. The defensible split is: keep the approval checkpoint inline, and only extract a separate skill if tickets are produced by something other than `to-tickets` (e.g. a human-written backlog), or if the review needs a genuinely different context (a second model attacking the plan). The independent evidence supports the latter: a different model family reviewing the plan catches design errors the author cannot see.

---

## 6. QA: the most important section, and the most misread

### 6.1 He has no QA skill, and removed the one he had

**FACT — `qa` is deprecated.** Issue #243 is a cleanup request to remove a stale reference:

> "Removed deprecated skill 'qa' from the list of skills that interact with the issue tracker."

Pocock's closing reply: "This is already fixed: the issue-tracker explainer... no longer mentions `qa`."

Source: https://github.com/mattpocock/skills/issues/243

**FACT — he refuses a completion/QA gate inside `implement`, and calls it expected behaviour.**

> "**It finished, but my ticket is still open and the acceptance criteria are still unchecked.**
> Correct, and expected. `implement` has no completion step. It ends at the commit and never touches the work item... It also does not act on the findings `code-review` produced, and does not tick the `- [ ]` boxes on the originating issue. Close the ticket and reconcile the criteria yourself."

Source: https://github.com/mattpocock/skills/blob/main/docs/engineering/implement.md

**FACT — his reason is team variance, not laziness.**

> "IMO every team has their own process here so I'm not sure I want to mandate anything, especially since they vary so much per git host. I.e. I just use pull requests which close the issue when merged, so this is never a problem for me."

> "Remember, editing the skills is very much recommended if you want this kind of behavior."

Source: https://github.com/mattpocock/skills/issues/508

**FACT — the `implement` docs admit the seam agreement is the weak point.**

> "The 'pre-agreed' part matters, and it is also the skill's weakest point. Nothing inside `implement` agrees the seams. `tdd` is the skill that asks... If it happens nowhere, the run becomes 'just write the code' and nothing warns you."

Source: https://github.com/mattpocock/skills/blob/main/docs/engineering/implement.md

### 6.2 But he names the exact failure class the Flutter app hit

This is the key corrective to "Pocock is against QA."

**FACT — his AI Engineer Paris talk is substantially about tests that pass while proving nothing.** The talk's thesis:

> "A green CI run establishes that the checks passed. It does not establish that the change is ready to merge. Pocock calls automated and human review 'lie detectors' because they must also question what the checks actually prove."

Three named anti-patterns, all directly relevant:

> "**Reasserting a constant.** The implementation sets an X post character limit to 280; the test expects that constant to equal 280. Both contain the same answer."

> "**Reading source order instead of UI order.** ... Rather than rendering the page, it reads the module as text, finds the content-plan and video references, and compares their positions. The observed result is the order of strings in a file."

> "**Mocking away failure.** ... replacing a dependency with an always-successful imitation removes its error paths from the test."

> "How do we make automated checks harder to cheat?"

Source: https://ai.engineer/talks/LlgiOCmFG_w-fixing-pr-bottleneck

**FACT — the PR skill requires runtime evidence, with screenshots as the top tier.**

> "### Evidence
> Concrete evidence that the change works. Show a before and after.
> Screenshots are S-tier - when the environment is set up for it and the change is visual.
> Execution-based evidence is A-tier. Test results, console output."

Source: https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md

**FACT — his public position is that the codebase, not the test author, is the root cause.**

> "Don't blame the agent for writing the bad test / Blame the codebase for allowing the bad test to be written"

Source: https://x.com/mattpocockuk/status/2109589900706083024 (post text confirmed on the page; replies inaccessible without login)

**FACT — he treats formal proof as essential in TDD/PR evidence.** X reply captured in search results:

> "IMO the formal proof aspect is essential"

Source: https://x.com/mattpocockuk/status/2114408298489553322 (snippet only; page requires login, so label REPORT for the exact wording)

**INFERENCE — mapping the three Flutter defects:**
- *Static loader test passed* → this is his "reading source order instead of UI order" anti-pattern. The test exercised text, not rendered state.
- *Stale Bluetooth ON tap* → a state-transition assertion existed, or the test never drove the toggle; either way it is "mocking away failure" or a missing seam, not a missing checklist.
- *Wrong hit target* → geometry and pointer behaviour are not unit-testable through a static loader. This is the class that needs a real render + interaction check, or a simulator run with a screenshot.

So the Flutter failures are evidence *for* a runtime QA step and *against* the tests that passed. They are not evidence for a longer prose QA checklist. Pocock's own framing supports exactly that distinction.

### 6.3 What a real independent QA looks like in practice (not his)

**REPORT — a working agent QA system drives the real app and records evidence.** Whitesmith's QA Notes + QA Run:

> "QA Run, took the same card and the same 12 test cases, opened the app and drove a real browser through each one... It recorded the run in X-Ray with a screenshot for every test. One test failed at step 2: when you changed the checkout date, the list of free stays didn't update."

> "Some tests pass even though there's a bug. How do you handle that? Agents running QA won't catch every bug, and we don't claim they do. When a false pass happens, find the weak link: the acceptance criteria, the test cases, or the run itself."

> "each expected result describes the actual outcome, not only that a button exists, and every pass needs a screenshot of that outcome."

Source: https://www.whitesmith.co/blog/how-we-run-qa-with-ai-agents

**INFERENCE:** this is the strongest external benchmark for a `/qa` skill. It is independent (different agent/context from the implementer), it drives the real artifact (browser or mobile simulator), and it requires per-check evidence. A prose-only `/qa` that re-reads the diff is not equivalent and would not have caught the hit target.

---

## 7. TDD: the skill is strict, the author is not

**FACT — the `tdd` skill is uncompromising about the loop.**

> "**Red before green.** Write the failing test first, then only enough code to pass it."

> "**Test only at pre-agreed seams.** Before writing any test, write down the seams under test and confirm them with the user. No test is written at an unconfirmed seam."

> "**Refactoring is not part of the loop.** It belongs to the review stage."

Source: https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md

**FACT — but in the Pragmatic Engineer interview he is reported as having mixed feelings.**

> "Matt has mixed feelings on Test-Driven Development (TDD) with agents. He believes TDD is helpful for devs as we tend to have shorter working memories... However, agents have longer context windows, so Matt has started to ask agents to produce proof that their code works – with or without TDD."

Source: https://newsletter.pragmaticengineer.com/p/ai-skills-with-matt-pocock (Gergely Orosz's summary; label REPORT for the paraphrase, FACT that the episode covers TDD at 1:18:13)

**REPORT — the strongest counter-evidence to TDD-in-the-loop.** Birgitta Böckeler's experiment on Martin Fowler's site:

> "Based on Opus's judgment of the quality of the outcomes, there was no clearly discernable difference based on TDD workflow versus no TDD workflow. On the contrary, more than once Opus ranked the non-TDD workflow solutions slightly higher in design and test quality."

> "TDD is a process that doesn't seem to 'come natural' to models. It's like an uphill battle against the training data, and takes a lot of iterations on a prompt to get it to follow the process most of the time."

> "I personally have stopped telling my coding agents to write tests first, let alone do TDD."

Token multipliers from the same experiment: small 8.50x, medium 2.96x, large 4.89x (with the caveat that cache reads overstate dollar cost).

Source: https://www.martinfowler.com/articles/exploring-gen-ai/tdd-in-the-agent-loop.html

**REPORT — his own users say the skill is skipped.** Issue #479:

> "In about 80% of cases, `/implement` doesn't trigger `/tdd` and goes straight into 'implementing'."

> One measurement over 1,125 local Claude Code transcripts: "`/implement` invocations 17... `/tdd` invocations, any spelling 0... By `implement`'s own stated success criterion... 0 of 17 runs met it."

Source: https://github.com/mattpocock/skills/issues/479

Pocock triaged it as a real bug ("it clears the bar... the fix is a design call"), not as user error.

**INFERENCE:** TDD is the weakest plank in the lean position. The skill text is strict; the author is publicly ambivalent; the independent experiment finds no quality gain and a large token cost; and the skill is frequently not invoked. If your `/qa` exists because "tests passed but the app was broken," TDD is not the fix — seam choice and runtime evidence are. Pocock's own shift ("produce proof... with or without TDD") points the same way.

---

## 8. Evals: he deliberately avoids them, and pays for it

This is the clearest "manual vs autonomous eval" evidence.

**FACT — he designs around evals by choosing user invocation.**

> "this unpredictability leaves people to need to eval their skills to make sure they're being called at the right time, which is, uh, really nasty, and it's a problem that I prefer to avoid."

> "I much prefer removing that level of unpredictability, imposing a bit more cognitive load on the user."

Source: https://ai.engineer/talks/UNzCG3lw6O0-building-great-agent-skills

**FACT — his substitute for an eval suite is "a failure seen in a real session."** This phrase recurs verbatim in rejections:

> "I only change skills in response to a failure seen in a real session."

Source: https://github.com/mattpocock/skills/issues/514

> "Skills only change in response to a failure seen in a real session."

Source: https://github.com/mattpocock/skills/issues/1047

> "A 26-skill rewrite of every description needs a failure seen in a real session with these skills."

Source: https://github.com/mattpocock/skills/issues/1000

**FACT — he rejected a positive blind A/B eval because it was synthetic.** Issue #514 proposed TDD hardening with a measured composite gain (89.9 → 94.6, 24/24 vs 22/24 mutations killed):

> "Thanks for the thorough eval and the branch. I only change skills in response to a failure seen in a real session... A synthetic A/B on purpose-built features is a proposal rather than a run that went wrong."

Source: https://github.com/mattpocock/skills/issues/514

**REPORT — the ecosystem norm is two manual runs.** Philipp Schmid (Google DeepMind), in a talk that credits Pocock for the no-op deletion technique:

> "Most skills are tested with two manual runs and shipped."
> "Bad skills don't crash; they quietly corrupt outputs."
> "You wouldn't merge code without tests. Why ship skills without evals?"

Source: https://ai.engineer/talks/0vphxNt4wyk-don-t-ship-skills-without-evals

**REPORT — the research says curated skills help, self-generated ones do not, and focus beats coverage.**

> "Curated skills raised average pass rates by 16.2%. ... self-generated skills... provided no average benefit across configurations."
> "focused skills with two to three modules consistently outperformed comprehensive documentation."

Source: https://www.oreilly.com/radar/agent-skills-work-but-the-research-shows-most-teams-are-building-them-wrong

**INFERENCE:** Pocock's "manual eval" is coherent but not free. It works because his skills are user-invoked and he personally notices when a run goes wrong. It fails exactly where a user cannot notice: a model-invoked skill that silently never fires, or a user-invoked step that the agent silently skips (#479: 0/17). A small autonomous eval of *trigger and step adherence* would catch that class; a large eval of output quality is what he rightly calls "nasty." The distinction matters for your decision: eval the wiring, not the prose.

---

## 9. The heavy edges of his own system (honest counter-evidence)

He is not uniformly lean. The multi-agent path is heavy, and his users feel it.

**FACT — `implement-spec` is a real orchestration system.** It requires an integration branch, a fresh implementer subagent per ticket in its own worktree, a merger subagent per merge, a code-review pass, and cleanup. It says outright: "Delegate all hands-on work, including debugging, to subagents, each started with a fresh context window." Source: https://github.com/mattpocock/skills/blob/main/skills/engineering/implement-spec/SKILL.md

**REPORT — a 12-hour `implement-spec` run failed in seven distinct ways.** Issue #1340 documents: a decision form aborted and the orchestrator invented "safe defaults"; 12 review decisions were never recorded; seven implementers at once drove timeouts from 5s to 120s; a merger ran `git reset HEAD~1` and orphaned another ticket's commit. Pocock's reply added a separate Standards-review failure at 66 files and proposed splitting review above ~15 files. Source: https://github.com/mattpocock/skills/issues/1340

**REPORT — a cost benchmark found roughly 2-3x spend and no pass-rate gain.** Reddit user `pauliusztin`, n=3 per arm, 58 hidden tests:

| Stack | bare $/trial | factory $/trial | bare tests | factory tests |
|---|---|---|---|---|
| Inngest | 12.65 | 30.92 | 95.3% | 90.8% |
| LangChain | 13.53 | 29.23 | 94.8% | 89.5% |

> "The costs almost doubled on both stacks... In terms of performance, there wasn't any improvement in any stack. Contrary the bare setup performed better."

Offsetting gains he reports: coverage ~30% → ~70%, lint findings halved, function complexity −35%, files doubled. Caveats: sponsored by Inngest, one codebase family, small n.

Source: https://www.reddit.com/r/ClaudeCode/comments/1ydjaim/

**REPORT — Scott Logic's independent trial found process theater and mock-validation.** Colin Eberhardt rebuilt a real PWA:

> "At times it felt like we were simulating the rituals of software engineering, but without the judgement that makes these processes genuinely valuable."

> "the tests do more to validate the mocks that they have constructed than the code itself!"

> "This is where we have to be careful of AI theatre."

Source: https://blog.scottlogic.com/2026/10/19/an-honest-review-of-matt-pococks-skills.html

**REPORT — his own skills can over-produce artifacts.** Issue #1089: "I've ended up with 70 ADRs in one repo... the AI keeps treating anything that isn't a hard rule as just a suggestion." Pocock's reply: "Cranking effort high can incentivise the model to simply produce more tokens, i.e. write more files." Source: https://github.com/mattpocock/skills/issues/1089

**REPORT — HN's main critique is transferability, not quality.**

> "it seems like all this could be one moderately-sized AGENTS.md/CLAUDE.md, and much of it doesn't need to be detailed at all... If you're detailing something like TDD, you're probably hampering the model by giving it a definition that is less accurate than the one it has learned in training."

> "The prose he writes often has very little utility, wrapped up in a ball of wax."

Source: https://news.ycombinator.com/item?id=49529329

The counter-view in the same thread is worth keeping: "Skills are hardly transferrable unless you are just focusing on globally applicable things like syntax, structure... The most useful skills are things that are not well known and project/organization specific."

---

## 10. Direct answer to the decision

**Is `/review-tickets` over-engineering?**
- As a *duplicate* of the `to-tickets` quiz: yes, by his own composition rule. The function already exists inline; a second skill that re-asks the same three questions is ceremony.
- As a *different-context adversarial review* of the plan (second model, read-only, findings only): no. That is the one review layer that catches design and sequencing errors while they are still cheap, and it is consistent with his `code-review` two-axis split. The evidence for it is external, not his.

**Is an independent `/qa` over-engineering?**
- As a *prose checklist executed by the same agent that wrote the code*: yes. His #479 evidence says prose gates decay; Scott Logic says self-authored tests validate mocks; his own out-of-scope rule says prose guards the model must remember are the wrong layer.
- As a *runtime evidence step* (launch the app, drive the flow, screenshot pass/fail, independent context): no — it is the "lie detector" layer he describes. His `pr` skill already demands before/after evidence and calls screenshots S-tier. The only gap is that he leaves the execution to a human, which is exactly what fails on a mobile app with a hit-target bug.

**Are interaction rules over-engineering?**
- No, if they are few, mechanical, and enforced by the harness or one explicit Skill-tool call — which is exactly how he writes them (`.agents/invocation.md`).
- Yes, if they are prose reminders, per-skill recursion guards, or config options for one workflow. He rejects all three in writing.

**What the Flutter case actually proves:** the tests were at the wrong seam and asserted the wrong thing. That is Pocock's "green CI can certify the wrong thing," not a missing checklist. The correct response is (1) delete or rewrite the static-loader/source-order assertions, (2) add a real render/interaction check for the toggle and hit target, (3) keep a before/after evidence gate in the PR. A `/qa` that does (2) with a simulator and screenshots earns its place; a `/qa` that writes more prose about QA does not.

---

## 11. Quote index (primary URLs)

| Claim | Label | Source |
|---|---|---|
| "small, easy to adapt, and composable"; frameworks "take away your control" | FACT | https://github.com/mattpocock/skills |
| Observed-failure bar; "Size is irrelevant" | FACT | https://github.com/mattpocock/skills/blob/main/SCOPE.md |
| "if you can compose... it doesn't get a new skill" | FACT | https://github.com/mattpocock/skills/blob/main/.out-of-scope/new-skills.md |
| "Make SKILL.md as small as possible"; "Massive skills are... a symptom" | FACT | https://ai.engineer/talks/UNzCG3lw6O0-building-great-agent-skills |
| No question cap: "some plans need three questions, some need fifty" | FACT | https://github.com/mattpocock/skills/blob/main/.out-of-scope/question-limits.md |
| Interaction via Skill tool; user-invoked cannot call user-invoked | FACT | https://github.com/mattpocock/skills/blob/main/.agents/invocation.md |
| Recursion guards belong in the harness, not prose | FACT | https://github.com/mattpocock/skills/blob/main/.out-of-scope/subagent-recursion.md |
| `to-tickets` step 4 quizzes the user until approval | FACT | https://github.com/mattpocock/skills/blob/main/skills/engineering/to-tickets/SKILL.md |
| Gherkin + QA checklist rejected as not field-tested | FACT | https://github.com/mattpocock/skills/issues/1047 |
| Guided-QA skill rejected (new-skill policy) | FACT | https://github.com/mattpocock/skills/issues/489 |
| `qa` skill deprecated | FACT | https://github.com/mattpocock/skills/issues/243 |
| `implement` has no completion step, "Correct, and expected" | FACT | https://github.com/mattpocock/skills/blob/main/docs/engineering/implement.md |
| "every team has their own process... I just use pull requests" | FACT | https://github.com/mattpocock/skills/issues/508 |
| Green CI ≠ ready; constant/source-order/mock anti-patterns | FACT | https://ai.engineer/talks/LlgiOCmFG_w-fixing-pr-bottleneck |
| PR Evidence: before/after; "Screenshots are S-tier" | FACT | https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md |
| "Blame the codebase for allowing the bad test" | FACT | https://x.com/mattpocockuk/status/2109589900706083024 |
| TDD strictness in skill | FACT | https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md |
| "mixed feelings" on TDD; asks for proof with or without it | REPORT | https://newsletter.pragmaticengineer.com/p/ai-skills-with-matt-pocock |
| TDD no discernible gain; 3x+ tokens; author stopped | REPORT | https://www.martinfowler.com/articles/exploring-gen-ai/tdd-in-the-agent-loop.html |
| 0/17 `/tdd` invocations; ~80% skip rate | REPORT | https://github.com/mattpocock/skills/issues/479 |
| Evals are "really nasty"; avoided via user invocation | FACT | https://ai.engineer/talks/UNzCG3lw6O0-building-great-agent-skills |
| Synthetic A/B rejected despite positive result | FACT | https://github.com/mattpocock/skills/issues/514 |
| "Most skills are tested with two manual runs" | REPORT | https://ai.engineer/talks/0vphxNt4wyk-don-t-ship-skills-without-evals |
| Curated +16.2%, self-generated no benefit, focus beats coverage | REPORT | https://www.oreilly.com/radar/agent-skills-work-but-the-research-shows-most-teams-are-building-them-wrong |
| `implement-spec` orchestration is heavy; 12-hour failure modes | FACT / REPORT | https://github.com/mattpocock/skills/blob/main/skills/engineering/implement-spec/SKILL.md ; https://github.com/mattpocock/skills/issues/1340 |
| 2-3x cost, no pass-rate gain; coverage/lint gains | REPORT | https://www.reddit.com/r/ClaudeCode/comments/1ydjaim/ |
| "rituals of software engineering"; tests validate mocks | REPORT | https://blog.scottlogic.com/2026/10/19/an-honest-review-of-matt-pococks-skills.html |
| 70 ADRs; effort high produces more files | REPORT | https://github.com/mattpocock/skills/issues/1089 |
| HN: "one moderately-sized AGENTS.md"; prose "ball of wax" | REPORT | https://news.ycombinator.com/item?id=49529329 |
| Real QA drives the app, screenshots every check | REPORT | https://www.whitesmith.co/blog/how-we-run-qa-with-ai-agents |
| Plan review is cheapest place to be wrong | REPORT | https://davidgolverdingen.nl/en/insights/review-the-plan-not-just-the-code |

---

## 12. Limitations

- **No access to the private/personal wiki or Discord** he cites as his richest source of real questions. His issue replies are AI-triaged in many threads, so tone and decision may be a collaborator's, not his typing.
- **X/Twitter pages are login-walled.** Two quotes are from search-result text, labelled REPORT, not verified on-page.
- **The TDD and cost counter-evidence is small-n and partly vendor-situated.** Fowler's experiment is 5 batches; the Reddit benchmark is n=3 per arm and sponsored by Inngest. Treat direction, not effect size.
- **No measurement of his own skills exists.** I found no public eval suite, no trigger-accuracy numbers, and no ablation for `grill-me`, `to-tickets`, or `implement`. The "manual eval" conclusion rests on his stated policy, not on a measured result.
- **The Flutter mapping is inference.** I did not inspect the app, its tests, or its `/qa`. The mapping assumes the static loader was a source-level assertion, which is the most likely shape but unverified.
- **"Interaction rules" is ambiguous.** I addressed both readings: skill-to-skill interaction (his `.agents/invocation.md`) and UI interaction rules (his review/standards layer). If the intended meaning is a third thing, this brief does not cover it.
