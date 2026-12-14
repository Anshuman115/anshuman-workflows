# Local tracker

Root: .scratch/ (private). One feature per slug. spec.md owns requirements, issues/NN-slug.md owns ticket progress, optional milestones.md owns membership and approvals. evidence/ holds dated review and QA reports.

Status is triage: needs-info, ready-for-human, ready-for-agent or wontfix (owner decision). Execution is separate: open, claimed, resolved. Only claim ready-for-agent tickets with all blockers resolved. A dropped blocker requires an explicit dependency update. Append dated comments with evidence. Resolve when the criteria pass or the owner says so. Reopen failed work with a reason. Record owner decisions; never silently discard requirements.

On owner instruction, mark the spec resolved and move the feature to .scratch/archive/<slug>/ without overwriting anything. Append the date, slug and outcome to the archive index. Leave archives immutable. Final QA is optional.
