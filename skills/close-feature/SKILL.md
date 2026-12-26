---
name: close-feature
description: "Use when the owner wants to close or archive a finished feature."
disable-model-invocation: true
---

# Close feature

Read `.local/conventions.md` if present, else ../../rules/conventions.md relative to this skill's real directory. Resolve the named feature under `.local/features/<feature>/`. This is a feature operation, not work package resolution, milestone approval or release.

**Quick check first.** Read the spec, the work packages and their comments, milestones and any QA notes. List the open items: unticked criteria, unresolved work packages, unmerged milestones.

**Ask, don't block.** If there are open items, show them in one short list and ask the owner for each: done, drop or move (to which work package). "All done" covers every item. A final /qa is not required; mention it once only if the owner might want it for UI work.

**Capture lessons.** Ask the owner once: did this feature teach anything worth keeping? A lesson that a check can enforce (a type, lint, test or structure) goes to /correct. Anything else becomes one line in `.local/lessons.md`. Skip when there is nothing. For a deeper look at navigation, automated checks and coding standards, suggest /retro if installed.

**Close on owner instruction.** Record the date, the commits, what was delivered, and what the owner marked done, dropped or moved, with "owner decision" where there is no other evidence. Tick boxes the owner marks done. Archive by moving `.local/features/<feature>/` to `.local/archive/<feature>/`, checking for a name collision first, and append one line to `.local/archive/index.md` with the date, feature and outcome. Never sweep empty folders, rewrite sibling feature folders, reopen archives, commit, merge or deploy. Report what moved, what stayed and any external references to update.
