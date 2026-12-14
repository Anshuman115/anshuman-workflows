---
name: close-feature
description: "Use when the owner wants to close or archive a finished feature."
disable-model-invocation: true
---

# Close feature

Read ../../conventions.md from the real skill directory. Resolve the named feature through the current repository's tracker. This is a feature operation, not ticket resolution, milestone approval or release.

**Quick check first.** Read the spec, the tickets and their comments, milestones and any QA notes. List the open items: unticked criteria, unresolved tickets, unmerged milestones.

**Ask, don't block.** If there are open items, show them in one short list and ask the owner for each: done, drop or move (to which ticket). "All done" covers every item. A final /qa is not required; mention it once only if the owner might want it for UI work.

**Close on owner instruction.** Follow the tracker's fields, keeping triage separate from execution. Record the date, the commits, what was delivered, and what the owner marked done, dropped or moved, with "owner decision" where there is no other evidence. Tick boxes the owner marks done. Close the parent using tracker policy. If archival is supported, check for name collisions, move just this feature, and update the archive index and internal links. Otherwise close in place. Never sweep empty folders, rewrite sibling trackers, reopen archives, commit, merge or deploy. Report what moved, what stayed and any external references to update.
