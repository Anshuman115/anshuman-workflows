---
name: grill-me
description: "Use when a plan, decision or feature needs an interview before specification."
disable-model-invocation: true
---

# Grill me

Adapted from Matt Pocock's `grilling` and `domain-modeling` skills (github.com/mattpocock/skills).

Read the project rules and `.local/conventions.md` if present, else ../../rules/conventions.md relative to this skill's real directory. Read `.local/glossary.md`, any shared `GLOSSARY.md`, `.local/lessons.md` and the relevant code before the first round. Before delegating, read `.local/delegation.md` if present, else ../../rules/delegation.md relative to this skill's real directory.

Interview the user relentlessly until you reach a shared understanding. Start from who is trying to do what and how they know it worked. Map this as a **design tree**: every decision branches into the decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question and give your recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer, with its cost>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer, with its cost>
```

One decision per question. Word each question so "yes" accepts your recommended answer.

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (code, config, docs, tools), dispatch a sub-agent with a fresh context window to find it; don't ask the user for anything you could look up yourself. Don't block on it: a running lookup is an unsettled prerequisite, so only the questions downstream of it wait; ask the rest of the frontier now. Ask the user for a fact only when it lives outside every source you can reach, and say what you searched. The _decisions_ are the user's: put each to them and wait.

## Cover

Walk one realistic journey, including a mistake and an interruption. Cover boundaries, ownership, privacy, failure recovery, existing users and sites, test surfaces and non-goals. Invent edge-case scenarios that force the user to be precise about where one concept ends and another begins. When a decision depends on trying something, suggest /prototype as a question.

## Sharpen the language

- **Challenge against the glossary.** When the user uses a term that conflicts with the glossary, call it out immediately: "The glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"
- **Sharpen fuzzy language.** When a term is vague or overloaded, propose one precise term.
- **Cross-reference with code.** When the user states how something works, check whether the code agrees, and surface any contradiction as a question.
- **Update `.local/glossary.md` inline** the moment a term is resolved, in the format of ../../templates/glossary.md: one chosen term, one or two sentences on what it is, and the words to avoid. Create the file on the first resolved term. Only project-specific terms; no implementation details; it is a glossary, not a spec or scratch pad. Never edit a tracked `GLOSSARY.md` unless the user asks.

## Finish

The session is done when the frontier is empty: every branch visited, every fact looked up, nothing silently assumed. Summarize agreed decisions with their reasons, rejected alternatives, unresolved items and observable outcomes. The decisions and reasons go into the spec, not a separate decision record. Do not act on it until the user confirms the shared understanding, then suggest /write-spec. No implementation.
