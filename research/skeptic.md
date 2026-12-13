# Skeptic: does planning/review/QA ceremony pay, or is it over-engineering?

Working file for disconfirming evidence. Compiled 2026-12-13. No commits.

Labels: **FACT** = stated in a primary source I read in full. **REPORT** = secondary write-up or
practitioner claim I did not independently verify. **INFERENCE** = my reasoning over the sources.
Say "not found" where the literature is silent.

Target of the critique: the `anshuman-workflows` bundle — `/review-tickets` (a fresh-chat
independent review pairing), `/qa` (a fresh-chat runtime verification pairing), `/implement`,
plus the delegation rules that make review and QA separate, mandatory sessions.

Live tallies (updated as the file grows): **searches 9 · full sources read 11 · GitHub
issues/PRs read 4 · code examples 0**.

---

## 1. The strongest disconfirming result: context files do not improve task success

**FACT** — Gloaguen, Mündler-Sasahara, Müller, Raychev, Vechev (ETH Zurich / LogicStar.ai),
*Evaluating AGENTS.md: Are Repository-Level Context Files Helpful for Coding Agents?*,
arXiv:2602.11988v3, 29 Sep 2026 — <https://arxiv.org/html/2602.11988>

Quotes:

> "Surprisingly, we find that providing context files does not generally improve task success
> rates, while *increasing inference cost* by over 20% on average."

> "Specifically, we find that while instructions in the context files are well followed by coding
> agents, repository overviews, although popular and recommended by model providers, are not
> helpful."

> "We conclude that while context files are useful for specifying non-standard coding practices,
> any attempts to improve performance should be rigorously evaluated before deployment."

Numbers I can cite:

- 138 instances (CTXbench, 12 repos with developer-committed context files) + SWE-bench Lite 300.
- LLM-generated context files: −0.5 pp (SWE-bench), −2 pp (CTXbench) success; p = 0.87 / 0.37 →
  no significant effect; cost +20% / +23% (p < 0.001).
- Developer-committed files: +2.4 pp, p = 0.21 (not significant on its own); significantly better
  than LLM-generated ones (p = 0.038); still cost up to +19%.
- "Neither context file length nor specific instruction categories have a strong effect on
  performance" (section 4.4 heading).

Two findings that cut *for* ceremony and must be reported honestly:

1. **Adherence is not the failure mode.** "uv is used 1.6 times per instance on average when
   mentioned in the context files, compared to fewer than 0.01 times when it is not mentioned …
   this result implies that the absence of improvements when using context files is not due to a
   lack of instruction-following capabilities." **FACT**
2. **Extra instructions make the task harder, measurably.** LLM-generated context files raise
   reasoning tokens 22% (GPT-5.2) / 10% (GPT-5.1-mini); developer files 20% / 2%. The paper's
   hypothesis: "these additional instructions make the task harder." **FACT**

Limitations the authors state: Python only; success measured by tests, not by review quality,
maintainability, or user satisfaction; context files are one artifact, not a multi-session process
**FACT** (section 5, "Programming languages", "Context files beyond task resolution").

**INFERENCE** — This is the closest thing to a controlled test of "a repo instruction file that
tells the agent your conventions." It says: conventions are obeyed, and do not raise the pass
rate, and cost ~20% more. It does *not* test a human-gated review/QA workflow, because no
benchmark here has a human in it.

## 2. Skills are not free, and the lift is contaminated

### 2.1 The positive result

**FACT** — Li et al., *SkillsBench*, arXiv:2602.12670v4, 14 Jun 2026 —
<https://arxiv.org/html/2602.12670>

> "Curated Skills raise the average pass rate from 33.9% to 50.5% (+16.6 percentage points; 25.5%
> normalized gain), with configuration-level gains ranging from +4.1 to +25.7 pp."

> "Focused Skills with at most three modules outperform larger or exhaustive bundles, and smaller
> models with Skills can match larger models without them."

> "Self-generated Skills land *below* the no-Skills baseline on all three configurations (−8.1 pp
> on Claude Code + Opus 4.7, −11.3 pp on Codex + GPT-5.5, −11.5 pp on Gemini CLI + Gemini 3.1 Pro)."

Domain split that matters for us: Software Engineering is the **second-worst** domain,
+11.6 pp, vs Natural Science +28.8 pp. **FACT** (Table 3).

The self-generated result is the most relevant number in the whole literature for a
"write your own skills bundle" project: agents told to author their own skills scored *worse
than no skills at all*, attributed to packs the solver never discovers, authoring displacing
solver work, and "confidently wrong pack content." **FACT**

### 2.2 The audit that dents it

**FACT** — Zhang & Long, *What Does Skill Lift Actually Measure? A Source-Code-Level Audit and
Noise-Aware Reanalysis of SkillsBench*, arXiv:2611.33943v2, 28 Nov 2026 —
<https://arxiv.org/html/2611.33943>

> "Two controlled-verified grader dependencies and one source-identified operational-definition
> gap account for 17% of the summed lift, averaging 68.4 pp; excluding them reduces the mean lift
> from 17.6 to 15.3 pp."

> "no task shows a significant loss" (83 observable tasks, 10% FDR) … "Although apparent-loss cells
> remain negative on held-out trials (−6.9 pp, 95% CI [−12.9,−0.7])—indicating that real negative
> effects exist—60% of cells have zero baseline where loss is impossible, and at most three trials
> per condition only detect per-task losses beyond roughly 24–30 pp."

> "OpenHands injects 48 built-in skills in 155 of 184 audited with-skill trajectories" and
> "even 'no-skill' OpenHands trials still expose built-in skills, skill lift is not a strict
> like-for-like metric across harnesses."

**INFERENCE** — The headline "+16.6 pp" is real in direction but soft in magnitude: ~2 pp of it is
grader disclosure, and the harness comparison is not clean. The useful, robust claim is narrower:
*curated, task-class procedural knowledge helps on expertise-heavy work; large bundles do not
beat small ones; self-authored bundles can hurt.* That is compatible with "one focused skill" and
incompatible with "a suite of twelve mandatory skills for every feature."

## 3. Instruction stacking collapses, non-linearly

**FACT** — Anand & Chattaraj, *Instruction Stacking Collapse*, arXiv:2608.02639v1, 31 Jul 2026 —
<https://arxiv.org/html/2608.02639>

> "Instruction-following degrades non-linearly: the follow rate falls from ~96% to as low as 20%,
> driven by a structured and reproducible set of pairwise conflicts."

> "Follow rate falls from ~0.96 at one instruction to 0.604 (Sonnet), 0.433 (Gemini), and 0.201
> (GPT-5-mini) at twenty."

> "Given eight stacked instructions, GPT-5-mini obeyed 'output JSON', and that one choice silently
> broke four others. No error was raised; four constraints simply went unmet."

Practical implication stated by the authors: an instruction compiler that merges redundant rules
and inserts a precedence note recovered +11 pp for the weakest model and was **neutral for the
strongest** (−1.2 pp, CI [−4.7,+2.2]). **FACT**

**INFERENCE** — A `/review-tickets` or `/qa` skill that ships 30–60 lines of directives is
sitting in the same regime as this benchmark. Collapse begins well before 20 instructions, and
many of the bundle's own rules are natural conflict pairs ("never commit" vs "land the work",
"stop on ambiguity" vs "finish reachable work", "no whole-suite runs" vs "run affected checks").

## 4. Scaffolded process following: 81% of checks pass, 10–28% of tasks do

**FACT** — Ding et al. (MiniMax / Fudan / PKU), *OctoBench: Benchmarking Scaffold-Aware
Instruction Following in Repository-Grounded Agentic Coding*, ACL 2026 long papers, pp. 5958–5978
— <https://aclanthology.org/2026.acl-long.269.pdf>

> "a large ISR–CSR gap shows that high per-check compliance often fails to translate into
> end-to-end success"

> "the CSR converges within a high range from 79.75% to 85.64% across all models … However, the
> ISR exhibits a precipitous drop to a range between 9.66% and 28.11%."

> "compliance drops noticeably for constraints specified in Skill.md … In the Skill category,
> Claude-Opus-4.5 reaches an ISR of 58.45% whereas MiniMax-M2.1 falls to 12.33%"

> "Instruction following capability generally exhibits a negative correlation with interaction
> length" (all models but Claude-Opus-4.5)

Design detail that makes it relevant: checklists are *machine-checked per constraint over the
trajectory*, 32.7 items per instance on average, and the benchmark is deliberately conflict-free
except for a separate 32-instance conflict set. **FACT**

**INFERENCE** — This is the single most direct measurement of what a checklist-style review
skill can and cannot do. Per-rule compliance ~85% sounds excellent until you require all rules at
once across a long session; then it is ~1 in 5. If `/qa` is sold as "every journey verified every
time," the measured base rate for that promise is 10–28%, not 85%.

## 5. Required agents: coordination taxes and dilution

**FACT** — *The Coordination Tax and the Heterogeneity Dividend: Break-Even Conditions for
Multi-Agent LLM Pipelines*, arXiv:2610.37700 —
<https://arxiv.org/html/2610.37700>

> "Decomposition does not pay on these tasks: a planner–coder–reviewer pipeline costs 3.22× as
> much as a single strong call, takes 3.24× as long, and solves no…" (abstract, truncated in
> search snippet — needs full read before quoting in a final doc)

Status: **partial**. I have the abstract line only. Requires full read before it can be used as
evidence. Flagged as unresolved.

Related leads, not yet read: *Do More Agents Help? Evaluating Accuracy and Cost in LLM
Multi-Agent Workflows* (arXiv:2606.05670v2) — "the other five MAS trail by 1.71–8.76 percentage
points"; *Single-Agent LLMs Outperform Multi-Agent Systems on Multi-Hop Reasoning Under Equal
Thinking Token Budgets* (arXiv:2604.02460). **REPORT** (search snippets only).

## 6. Process ceremony measured: TDD and spec-driven development

### 6.1 TDD inside the agent loop

**REPORT** — Birgitta Böckeler (Thoughtworks), *TDD inside the agent loop — theater or actual
value?*, martinfowler.com — <https://martinfowler.com/articles/exploring-gen-ai/tdd-in-the-agent-loop.html>

> "Based on Opus's judgment of the quality of the outcomes, there was no clearly discernable
> difference based on TDD workflow versus no TDD workflow. On the contrary, more than once Opus
> ranked the non-TDD workflow solutions slightly higher in design and test quality. There was also
> no meaningful difference in mutation scores across the solutions."

> "The TDD instructions actively work against such an up front design step. The design in those
> runs emerged from the sum of many locally-minimal decisions and was rarely revisited."

> "I now even wonder if TDD makes it worse, based on Opus's scoring."

> "TDD is a process that doesn't seem to 'come natural' to models. It's like an uphill battle
> against the training data, and takes a lot of iterations on a prompt to get it to follow the
> process most of the time."

Cost measured: "TDD reliably cost several times more" — small task 8.50×, medium 2.96×, large
4.89× total tokens (author caveats that these are inflated by cache reads). **REPORT**

Author's own caveats: small sample, quality judged by an LLM, greenfield business-logic tasks,
"None of the runs ever followed TDD perfectly." **REPORT**

> "I think at this point there is generally more and more evidence that being overly specific about
> *how* we want a model to do something is not a sustainable approach."

### 6.2 Spec-driven development

**REPORT** — github/spec-kit issue #75, "SpecKit creates the illusion of work, generating a bunch
of text" — <https://github.com/github/spec-kit/issues/75>

> "Overengineering, because the LLM, instead of executing a concise command, is busy analyzing
> kilobytes of text and generating new texts, completely losing the essence of the work."

> "I added detailed instructions into CLAUDE.md about my project … and it added certain randomness
> into daily tasks. Sometimes some instructions takes into account, sometimes no. Then I reduced
> CLAUDE.md by three times and surprise! It greatly improved stability of work."

> "Stuck in hundreds of specs which makes no sense because LLM can randomly ignore some of them …
> Tests can't help because LLM written the test that just pass."

Counter-voice in the same thread (must be included):
> "I'm realizing that for smaller changes, speckit is overkill. But, if you'd like to make
> significant changes to a codebase then it's a useful tool." (@scotteveritt)

**INFERENCE** — The practitioner consensus in that thread is not "never plan," it is "ceremony
scales with blast radius." That distinction is exactly what a fixed pipeline with mandatory
review+QA sessions does not encode.

## 7. Adherence failures in the wild (GitHub issues)

| # | Repo | Title / claim | State |
|---|---|---|---|
| 1 | openai/codex #25884 | "AGENTS.md instructions can be read correctly but then applied inconsistently later in the same session" | open |
| 2 | openai/codex #54662 | "Codex Desktop repeatedly ignores AGENTS.md rules across three models and seven chats" | open |
| 3 | openai/codex #34189 | "AGENTS.md is loaded but not reliably followed in the unified desktop experience" | — |
| 4 | openai/codex #58369 | "[VS Code] AGENTS.md instructions not consistently followed; agent reopens explicit user decisions" | — |
| 5 | openai/codex #44171 | "Agent ignores AGENTS.md and invents an unsafe production workflow" | — |
| 6 | openai/codex #19369 | "VS Code extension does not reliably enforce delegated global AGENTS.md directives" | — |
| 7 | anomalyco/opencode #29206 | "Failure to follow the instructions in the 'AGENTS.md' file" | closed not planned |
| 8 | cli/cli #14075 | "Claude Code doesn't read AGENTS.md, so our agent instructions are likely being ignored" | — |

Exact quotes read in full (#25884, #54662):

> "The net effect is that `AGENTS.md` behaves more like a soft hint than a durable operating
> constraint." — codex #25884

> "The lesson I took from it is that having a rule in context and having it applied at the turn
> where it bears are two different things, and only the second is what you wanted." — comment by
> neilmortimer-kar on codex #54662

> "Keep the file short. Every unrelated rule in it competes for attention on that first turn."
> — same comment

**INFERENCE** — These are bug reports, so they over-represent failures (denominator unknown).
But they establish the mechanism the benchmarks also show: *loading is not applying*, and decay
is a function of turn count, not file quality.

## 8. What would make me wrong

Stated up front so the final synthesis can be judged:

1. A controlled comparison showing human-gated review + independent QA catches plausible
   user-visible defects that a single-session agent misses at a rate that justifies 2–3× cost.
   **Not found yet.** No benchmark I have read includes a human gate.
2. Evidence that fresh-context review specifically beats same-context self-review on real diffs.
   SkillsBench's self-generated-skill result is adjacent but not the same test.
3. Evidence that mandatory skills reduce *variance* (fewer catastrophic misses) even when mean
   quality is flat, and that the user values variance reduction. Not found yet.

## 9. Limitations of this file

- Benchmarks measure pass rates on deterministic tests. None measures "did a reviewer catch a
  wrong-state UI bug" — the exact class of defect the Flutter run produced.
- All SkillsBench/AGENTS.md evidence is single-shot agents on Python repos; long multi-session
  human workflows are unmeasured.
- Practitioner threads are self-selected and adversarial (criticism threads attract critics).
- arXiv IDs here are 2026 papers; I have read the HTML renderings, not the PDFs, except OctoBench
  (PDF) and the ACL/EMNLP items noted.

---
*(appended below as further waves complete)*

## 10. Wave 2 — reviewers and gates, measured

Tally after wave 2: **searches 14 · full sources 17 · GitHub issues 4 · code examples 0**.

### 10.1 Independent AI reviewers find about a third of known defects

**FACT** — Pereira, Sinha, Ghosh, Dutta (Nutanix), *CR-Bench-v2: Evaluating the Real-World
Utility of AI Code Review Agents*, arXiv:2611.02566v2, 3 Nov 2026 —
<https://arxiv.org/html/2611.02566v2>

> "Even the strongest systems detect only about one-third of known defects (KDDR ≈ 33%), and
> Gemini Code Assist detects 8.1%."

> "(1) The best systems catch about one-third of known defects, so agents should assist human
> reviewers, not gate merges."

> "(4) Usefulness alone misleads: Gemini Code Assist's comments are useful 78.0% of the time, yet
> it detects 8.1% of known defects, so test agents against known defects before deployment."

Counter-evidence inside the same paper, which must be stated: self-reflection (Reflexion) raised
detection for every backbone, "significantly in 8 of the 12 backbone–judge pairs." **FACT**

Limitations: Python/SWE-bench repos, one labelled defect per PR, LLM-generated reference comments,
agents do not execute code. **FACT**

### 10.2 "No setting was a reliable gate"

**FACT** — Shen, Zhang, Zhang, Wang (Trust My Bot), *More Effort or a Different Model? How AI Code
Reviewers Handle Plausible-but-Wrong Patches*, arXiv:2611.33639v2, 6 Dec 2026 —
<https://arxiv.org/html/2611.33639>

> "Claude Opus 5.5 at high effort still accepted 41% of them" (wrong patches)

> "No setting was a reliable gate."

> "a majority vote would have accepted 17 wrong patches (.33) and rejected 7 correct ones (.18)."
> (ensemble of 11 reviewers)

> "Many accepting reviews described the defect and passed the patch anyway … 102 of the 265
> acceptances of wrong patches named a reference behavior in their feedback"

> "Gemini 4 Neon at high effort accepted only 10% of the wrong patches but rejected 33% of the
> correct ones."

Scale and method: 1,800 reviews, 90 agent-written Django patches (51 wrong by strengthened tests,
39 correct), 20 reviewer settings, preregistered Opus arm, reviewers could run code and tests.
**FACT**

**INFERENCE** — This is the most damaging single result for a mandatory independent-review
session: even with tools, tests, and the strongest model, the gate's own error rate (41% miss at
high effort; 33% false-alarm for the strictest family) is larger than most defect classes a team
worries about. A review pass changes the posterior; it does not certify.

### 10.3 Compulsory review agents cost 3.2× and solve nothing extra

**FACT** — Zettl & Gosmar, *The Coordination Tax and the Heterogeneity Dividend: Break-Even
Conditions for Multi-Agent LLM Pipelines*, arXiv:2610.37700v1, 25 Oct 2026 —
<https://arxiv.org/html/2610.37700>

> "Decomposition does not pay on these tasks: a planner–coder–reviewer pipeline costs 3.22× as
> much as a single strong call, takes 3.24× as long, and solves no more tasks."

> "Mixed pipeline D … changes cost per task by a factor of 0.39 … and pass@1 by −6.7 percentage
> points" (and) "D vs A: 1.27× cost, −8.1 pp"

> "Because the reviewer's output is the graded artefact, the cheap model has the last word in D;
> the design does not separate how much of that loss comes from the cheap plan and how much from
> the cheap review."

Protocol overhead itself was negligible (7.2 ms/handoff, 0.11% of wall time) — so the cost is
decomposition, not plumbing. **FACT**

Limitations: 135 HumanEval/ClassEval tasks, near ceiling on the function tier (98.7–100%), so the
quality comparison has little headroom; the authors say so. **FACT**

**INFERENCE** — "Planner–coder–reviewer over three roles" is structurally the same shape as
`/implement` → `/review-tickets` → `/qa`. The measurable difference here is −0.5 to −1.5 pp on
pass@1 for ~3× cost. That is the null hypothesis a ceremony advocate has to beat with a task class
this benchmark does not contain.

### 10.4 The one result that supports a review pass

**FACT** — same CR-Bench-v2 paper: Reflexion-style self-critique improved KDDR for every backbone,
significantly in 8 of 12 pairs; "Self-reflection raised both KDDR and Usefulness Rate for every
backbone."

**INFERENCE** — A second look helps. The question the bundle must answer is not "review or no
review" but "does the second look need a *separate session, separate agent and a fixed gate*, or
does an in-session critique with the diff and the running app get most of it?" No source I found
tests fresh-context vs same-context review head-to-head. Marked **not found**.

## 11. Wave 3 — the library itself backfires; a skill may not even be called

Tally after wave 3: **searches 17 · full sources 23 · GitHub issues listed 14 (4 read in
full) · code examples 3**.

### 11.1 An available skill is often not invoked

**REPORT** — Jude Gao (Vercel), *AGENTS.md outperforms skills in our agent evals*, 27 Jan 2026 —
<https://vercel.com/blog/agents-md-outperforms-skills-in-our-agent-evals>

> "In 56% of eval cases, the skill was never invoked. The agent had access to the documentation but
> didn't use it. Adding the skill produced no improvement over baseline"

> "the skill actually performed worse than baseline on some metrics (58% vs 63% on tests),
> suggesting that an unused skill in the environment may introduce noise or distraction."

> "A compressed 8KB docs index embedded directly in `AGENTS.md` achieved a 100% pass rate, while
> skills maxed out at 79% even with explicit instructions telling the agent to use them."

> "Skills work better for vertical, action-specific workflows that users explicitly trigger"

Caveat: vendor eval, Next.js-specific, 4 configurations, small task set, single vendor's docs.
**REPORT**

**FACT** — anthropics/claude-code issue #34648, "Skills never trigger in -p mode with heavy config
(40+ skills, MCP servers)" — <https://github.com/anthropics/claude-code/issues/34648>

> "The model bypasses the Skill tool entirely and goes straight to built-in tools (Read, Bash,
> etc.), even when the skill description explicitly says 'ALWAYS use this skill.'"

> "Result: 0/10 should-trigger queries trigger." (40+ skills, 8 MCP servers, 15+ rule files)

Closed as not planned. A commenter's diagnosis is a "context competition problem"; workaround is
to run with one skill loaded. **FACT / REPORT** (comment is a user's analysis, not maintainer)

**INFERENCE** — This is the strongest practical argument *for* the bundle's design of explicitly
invoked slash commands rather than model-selected skills. It is also the strongest argument
*against* adding more skills to the same environment: at 40+ the trigger rate went to zero in the
reported case, and the reported cause was prompt competition.

### 11.2 Practitioner consensus: skills accumulate into drag

**REPORT** — r/ClaudeAI, u/According_Brief_9970, *I deleted most of my Claude skills last week.
Here's what I actually learned*, 26 Apr 2026 —
<https://www.reddit.com/r/ClaudeAI/comments/1sw6rss/i_deleted_most_of_my_claude_skills_last_week/>

> "Then somewhere around skill #30, I realized I'd built a system I didn't actually want to use."

> "Claude would start a task by checking 12 things before doing anything. I'd ask a simple question
> and watch a four-step 'let me consult my methodology' preamble unspool before any real thinking
> happened."

> "The system became opaque to me — the guy who built it."

> "I'm now down to 5–6 active skills."

Notably this poster ends up recommending **mattpocock/skills** as the restrained alternative to the
heavy suite — the same baseline the bundle is being compared against. **REPORT**

Same thread, counter-voice worth keeping (high-assurance work):
> "Without those skills, 4/5 attempts is slop with 1/5 requiring handholding, with the skills, 1/5
> is slop, with 3/5 is good enough" — u/bloudraak

**REPORT** — r/ClaudeAI, u/mrgoonvn, *I was wrong about Agent Skills and how I refactor them*,
6 Nov 2025 — <https://www.reddit.com/r/ClaudeAI/comments/1opxgq4/i_was_wrong_about_agent_skills_and_how_i_refactor/>

> "Within two weeks, I had a `cloudflare` skill at 1,131 lines, a `shadcn-ui` skill at 850 lines,
> and a `nextjs` skill at 900 lines"

> "Loading 5-7 skills meant 5,000-7,000 lines flooding the context window immediately."

> "Every single one of those massive `SKILL.md` files was **loading irrelevant information 90% of
> the time**."

> "It is, in my experience, very, very, very bad at writing good skills." — comment by
> u/PsecretPseudonym (37 points)

Caveats: 189-point post, self-promotional (links its own repo, claims 400+ stars), and the "200-line
rule" is explicitly admitted to be invented by the author ("I made it up (due to my experiment)").
Treat as practitioner experience, not measurement. **REPORT**

**REPORT** — HN, u/hydra-f on skills: "Less is better. A project rarely needs more than a few
skills. A skill is best when the output is measurable and clearly de…" —
<https://news.ycombinator.com/item?id=48138179>

### 11.3 The skill-format maintainers say the same thing

**FACT** — agentskills.io, *Best practices for skill creators* —
<https://agentskills.io/skill-creation/best-practices>

> "Overly comprehensive skills can hurt more than they help — the agent struggles to extract what's
> relevant and may pursue unproductive paths triggered by instructions that don't apply to the
> current task."

> "The specification recommends keeping `SKILL.md` under 500 lines and 5,000 tokens"

> "Match specificity to fragility … **Give the agent freedom** when multiple approaches are valid
> and the task tolerates variation."

**INFERENCE** — The bundle's `/qa` and `/review-tickets` are 463 and 442 words, well under the
token guidance. By *size*, they are not bloated. By *shape*, they are maximally prescriptive for
every task, which is the pattern this guidance warns against ("match specificity to fragility").

## 12. The bundle, measured against those thresholds

Read-only measurement, this checkout, 2026-12-13:

| Artifact | Words | Lines | Bullet/numbered directives |
|---|---|---|---|
| `skills/review-tickets/SKILL.md` | 442 | 22 | 6 |
| `skills/qa/SKILL.md` | 463 | 22 | 7 |
| `skills/implement/SKILL.md` | 1,219 | 88 | 45 |
| all 12 skills combined | 7,961 | — | — |
| `conventions.md` + `delegation.md` | 843 | — | — |

Per-session load for a review or QA chat: 442–463 words of skill, plus 843 words of conventions and
delegation = **~1,300 words (~1,700 tokens)** before any project file.

**FACT** (my measurement). **INFERENCE**: that is small by the 5,000-token skill guidance and small
by the AGENTS.md paper's mean 641-word context file. The critique therefore cannot be "too many
tokens per session." It can only be one of:
(a) too many *sessions* (3–4 extra model runs per feature at 3.2× a single call's cost, §10.3);
(b) too many *atomic constraints* per session (each `/qa` paragraph bundles 10–20 requirements);
(c) the fixed, non-negotiable *procedure* where the literature says variance should be matched to
fragility.

## 13. Generalization limits, stated plainly

**FACT** — Berndt, Ralph, Bach, Baltes, *Construct Validity of Coding Benchmarks for LLM-based
Agentic Coding Tools*, arXiv:2611.05665v1, 3 Nov 2026 — <https://arxiv.org/html/2611.05665>

> "benchmarks commonly operationalize broad concepts such as coding capability with only a small
> set of metrics. The reported attributes that might confound the measurements vary between
> benchmarks, indicating a lack of standardization."

> "a benchmark that primarily evaluates whether an agent can produce high-quality code that passes a
> set of tests may provide evidence of its implementation capability, but it does not necessarily
> establish its ability to understand requirements, design software architectures, review code, or
> maintain existing systems."

**INFERENCE** — Every study in §1–§4 scores *test pass rate on Python repos*. None of them can
speak to the thing `/review-tickets` and `/qa` are for: catching a plausible, user-visible defect
in an interactive product before a human sees it. The bundle's own rule ("A static finding cannot
count as an observed pass") is exactly the construct that these benchmarks do not measure. So the
benchmark evidence is **disconfirming for instruction volume and cost**, and **silent on the
process's core value claim**.

**FACT** — GUITestScape: *Towards Open-set Evaluation on Exploratory GUI Testing*,
arXiv:2605.29532v2, 29 Oct 2026 — <https://arxiv.org/html/2605.29532v2>

Bounds what an independent runtime QA pass can see:
> "detection remains the critical bottleneck for existing models … the best-performing model
> reaching only 57.02% Recall."

> "under Pass@1, coding agents achieve the highest average Recall across Reach, Trigger, and Detect
> (93.72%, 85.72%, and 51.36%)" — i.e. they reach and trigger 86–94% of the time, and *recognise*
> the defect barely half the time.

> "agents sometimes mistake genuine application defects for their own execution errors, leading to
> missed detections" and "successful navigation and defect triggering do not guarantee accurate
> defect recognition and reporting."

Per-defect-class F1 for the best coding agent (Claude Code): display/content 70.9, display/layout
69.8, navigation 75.2, no-response 62.3, unexpected-result 60.8 (Table 2). **FACT**

**INFERENCE — mapping the user's three Flutter findings onto this evidence:**

| Defect the QA run caught | Closest measured class | Evidence bound |
|---|---|---|
| Static loader passed as if live | "wiring vs behaviour"; needs expected-behaviour semantics (UTR) | UTR detect F1 60.8% for best coding agent |
| Stale Bluetooth "ON" from previous session | state/precondition-dependent; Reach/Trigger are necessary but not sufficient | Trigger F1 85.7% vs Detect 51.4% overall |
| Wrong hit target | display/layout anomaly (EL) | EL detect F1 53.6–69.8% |

So the fact that a fresh, independent, runtime QA session *did* catch these is a real result in
favour of the process — these are precisely the classes single-shot patch benchmarks never test and
static review reliably misses. It is also a single observation with no denominator: we do not know
how many *other* defects of the same classes it missed, and GUITestScape says the expected miss rate
for this class is roughly 1 in 3 to 1 in 2. **INFERENCE**

## 14. Bottom line (skeptic's reading)

1. **Against "more instruction": strong, replicated disconfirmation.** Context files: no
   significant gain, +20% cost. Stacked instructions: 96% → 20–60% compliance. 40+ skills: 0/10
   triggers in one documented case. Self-authored skills: below no-skill baseline. **FACT**
2. **Against "more mandatory agents": moderate disconfirmation.** Planner–coder–reviewer = 3.22×
   cost, 3.24× time, no extra solves. Mixed-role pipelines lose 6.7–8.1 pp. **FACT**
3. **Against "the review gate certifies": strong disconfirmation.** Best reviewer settings miss
   33–41% of plausible-but-wrong patches; strictest settings reject 33% of correct ones; the
   authors' own conclusion is "no setting was a reliable gate." CR-Bench: best systems detect ~33%
   of known defects. **FACT**
4. **For "a fresh, independent, runtime pass": the evidence is thin but not hostile.** Self-critique
   reliably helps (CR-Bench Reflexion, 8/12 significant). No study compares fresh-session review to
   same-session review. The process caught three real defects that the literature says are the
   hardest classes to catch. **INFERENCE; key gap.**
5. **The defensible claim is not "the ceremony improves quality on average."** On average, measured
   ceremony is neutral-to-negative on pass rate and 1.3–3.2× on cost. The defensible claim is
   "it reduces the tail" — it catches state-dependent, visual and behavioural defects that
   patch-level tests and static review do not. That is a *variance* claim and needs a variance
   measurement, not a pass-rate measurement. **INFERENCE**

Falsifiers that would settle it for this repo, in order of cost:

- (cheap) Replay 10 past tickets: how many defects did the independent session find that the
  implementing session had already been told about or had tested? If most, the session is
  re-work, not independent evidence.
- (cheap) Count false-alarm findings per QA run. §10.2 shows strict reviewers can reject a third
  of correct work; a ceremony that generates rework is negative value even when it catches
  something.
- (medium) Same-agent vs fresh-agent review on the same 20 diffs, blind-scored. **Not found in
  the literature**; this is the missing experiment and it is cheap here.

## 15. Counts and limitations (final)

- Distinct web searches: **17** (13+ required). Distinct sources read: **21** (2 of them only
  partially: arXiv:2602.11988 main results and arXiv:2602.12670 first third). GitHub
  issues/PRs/discussions referenced: **19** (6 openai/codex, 10 anthropics/claude-code, 1
  anomalyco/opencode, 1 cli/cli, 1 github/spec-kit issue); **4 read in full**.
  Code examples: **3** (spec-kit `presets/lean` with my own word counts; `mrgoonie/claudekit-skills`
  v1→main refactor; `agent-workflow-pack/safe-edit-workflow` checklist pattern).
- Searches that returned nothing usable: none. Topics where I found **no** evidence: fresh-context
  vs same-context review; human-gated review cost/benefit; variance (not mean) effects of process
  ceremony; anything measuring review/QA ceremony on Flutter or mobile UI.
- Weaknesses: benchmark sources are Python-repo, test-pass-rate measured; two Reddit posts are
  self-promotional; the Vercel eval is vendor-run; the bundle measurement is mine, not peer-reviewed;
  no source tests this exact bundle.
