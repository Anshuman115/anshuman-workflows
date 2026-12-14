---
name: grill-me
description: "Use when a plan, decision or feature needs an interview before specification."
disable-model-invocation: true
---

# Grill me

Read the project rules and `.local/conventions.md` if present, else ../../conventions.md relative to this skill's real directory. Look up facts yourself. Before delegating, read `.local/delegation.md` if present, else ../../delegation.md relative to this skill's real directory.

Start with who is trying to do what and how they know it worked. Map decisions and their dependencies. Ask only independent, answerable questions in each round, numbered, with your recommendation and the tradeoff. A yes should accept the recommendation. Wait, then recompute what can be asked next.

Walk one realistic journey including a mistake and an interruption. Cover boundaries, ownership, privacy, failure recovery, test surfaces and non-goals. If a decision depends on trying something, suggest /prototype with one question. Do not silently settle product decisions.

For example: If pairing fails after profile save, I recommend resuming pairing on restart rather than opening Home. Is offline entry allowed before pairing?

Finish with agreed decisions, rejected alternatives, unresolved items and observable outcomes. Get confirmation before /write-spec; no implementation.
