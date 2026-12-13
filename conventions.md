# Working agreements

Use the host project's instructions, tracker, labels, domain glossary, design source and decisions. Read docs/agents/issue-tracker.md before tracker work and docs/agents/triage-labels.md before assigning status when present. Never impose a second tracker. Keep private work local. Never inspect or edit a sibling tracker: exchange a contract, milestone ID and pinned revision instead.

## When the project has no tracker

Use a local, Git-ignored .scratch/<feature>/ with spec.md, issues/NN-slug.md and optional milestones.md. Verify privacy before writing; use local excludes with permission. Number blockers first. Use templates/issue-tracker.md as the default. Store reviews under the feature's evidence/ directory; if the tracker is external, attach a redacted note or approved private link. Don't paste credentials or personal data. Don't create unused folders.

## Handoffs

- Read the feature named by the owner. If a number identifies multiple features, ask which. Scope review by feature and optional ticket or milestone; cross boundaries only for relevant dependencies.
- A fresh chat starts with project rules, primary artefacts and the requested outcome, not the author's transcript or verdict. Never pretend to reset context. Keep an evidence record outside the build: review scope, current requirements/design versions, unresolved decisions and exact next invocation. Re-review changed scope. A branch name alone is not a revision.
- An implemented ticket is not QA, QA is not owner acceptance, and closure is not deployment. QA needs clean, identifiable source and matching builds. A new revision invalidates prior clearance. Keep historical evidence; rerun affected checks and the required final journey. A static finding cannot count as an observed pass.

## Engineering

Prefer maintained packages over new infrastructure. Name the dependency and rationale. Keep existing architecture and one source of truth for rules. Use the project's approved design; log omissions and obtain approval before changing visual behavior. Verify real user-visible effects, not wiring. Keep tests deterministic, isolate data, and cover recovery as well as success. Don't weaken checks to pass. Report what ran, failed or remains unverified.

Follow [delegation.md](delegation.md) for every handoff. Honor no-commit/no-push instructions and preserve unrelated changes. Never merge or push to main/master. Use a non-production integration branch. Owner approval is specific to the tested milestone revision; it never authorizes production release.
