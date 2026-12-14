# Working agreements

Use the host project's instructions, tracker, labels, domain glossary, design source and decisions. Read docs/agents/issue-tracker.md before tracker work and docs/agents/triage-labels.md before assigning status when present. Never impose a second tracker. Keep private work local. Never inspect or edit a sibling tracker: exchange a contract, milestone ID and pinned revision instead.

## When the project has no tracker

Use a local, Git-ignored .scratch/<feature>/ with spec.md, issues/NN-slug.md and optional milestones.md. Verify privacy before writing; use local excludes with permission. Number blockers first. Use templates/issue-tracker.md as the default. Store reviews under the feature's evidence/ directory; if the tracker is external, attach a redacted note or approved private link. Don't paste credentials or personal data. Don't create unused folders.

## Handoffs

- Read the feature named by the owner. If a number identifies multiple features, ask which. Scope review by feature and optional ticket or milestone; cross boundaries only for relevant dependencies.
- /review-tickets and /qa are optional. Run them only when the owner asks; they are mainly worth it for UI work. Never block a step because one of them has not run, and never send the owner to one unasked: at most mention it once for UI-heavy scope.
- A fresh chat is preferred for /review-tickets and /qa, not required. In the same chat, say that the check is not independent and carry on.
- Ask, don't block. When evidence for a criterion is missing, ask the owner: done, drop, or move? Record the answer with the date and carry on. The owner's word is enough to tick, resolve, approve or close. Never demand proof from the owner.
- Closure is not deployment. Keep historical evidence where it exists.

## Engineering

Prefer maintained packages over new infrastructure. Name the dependency and rationale. Keep existing architecture and one source of truth for rules. Use the project's approved design; log omissions and obtain approval before changing visual behavior. Verify real user-visible effects, not wiring. Keep tests deterministic, isolate data, and cover recovery as well as success. Don't weaken checks to pass. Report what ran, failed or remains unverified.

Follow [delegation.md](delegation.md) for every handoff. Honor no-commit/no-push instructions and preserve unrelated changes. Never merge or push to main/master. Use a non-production integration branch. Owner approval is specific to the milestone revision shown to the owner; it never authorizes production release.
