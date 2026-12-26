# Working agreements

The master copy. /setup-workflow copies it to `.local/conventions.md` in each repository, where it can be changed for that repository. A `.local/` copy overrides this file. The project's own agent instructions come first.

## Where work lives

Everything private sits in `.local/` at the repository root, excluded through `.git/info/exclude` and never committed:

```text
.local/
├── conventions.md        # this file, adapted for the repo
├── delegation.md         # model and worker rules
├── <other rules>.md      # any other shared rule file
├── glossary.md           # optional project terms
├── lessons.md            # one line per lesson
├── features/<feature>/
│   ├── spec.md           # what, why, decisions and rationale
│   ├── work-packages/NN-slug.md
│   ├── milestones.md     # optional
│   └── notes/            # optional reports and evidence
└── archive/<feature>/    # closed features, listed in archive/index.md
```

Create files only when there is something to write. Shared documentation goes to `docs/` only when the owner asks. One external issue (Jira, GitHub) may cover a whole feature; work packages stay local and are never published one by one unless the owner asks. Never read or edit another repository's `.local/`.

A work package has one `Status` (`open`, `claimed`, `done`, `dropped`) and a `Blocked by` line. Milestone grouping lives only in `milestones.md`.

`CLAUDE.local.md` at the repository root is the short pointer into this folder: follow `.local/conventions.md`, `.local/delegation.md` and any other rule file it names, and use /what-now for the next step. /setup-workflow writes it and excludes it from Git.

## Handoffs

- Read the feature the owner names. If more than one could match, ask.
- /review-work and /qa are optional. Run them only when the owner asks; they pay off mostly for UI work. Never block a step because one of them has not run.
- A fresh chat is preferred for /review-work and /qa, not required. In the same chat, say the check is not independent and carry on.
- Ask, don't block. When evidence for a criterion is missing, ask the owner: done, drop or move? Record the answer with the date and carry on. The owner's word is enough to tick, approve or close. Never demand proof.
- Closing is not deploying.
- Production is read-only by default. Show the exact query, URL or command first and run it only after the owner says yes, one at a time. The owner makes production writes.
- For UI work, show a mockup or prototype with dummy data before building it.

## Code

- Keep code simple. Prefer the smallest change that fully solves the task. Reuse what exists before adding anything new.
- Keep a clear folder structure that follows the project's existing layout.
- Few comments. Add one only where the next reader needs it: a non-obvious decision, a platform or vendor quirk, or an organization-specific rule. Keep existing section headers.
- Use the project's existing terms; do not rename things that were not part of the request.
- Prefer maintained packages over new infrastructure; name the dependency and why.
- Keep the existing architecture and one source of truth for each rule or setting. Follow the approved design; ask before changing visual behavior.
- Verify real user-visible effects, not wiring. Keep tests deterministic and cover recovery as well as success. Add tests only when the owner asks or an edge case needs one. Never weaken a check to pass.
- Report what ran, what failed and what is unverified.

## Git

- Commit messages: one plain line, no `Co-Authored-By`.
- Commit or push only when the owner asks. Preserve changes you did not make.
- When reporting, say what is committed, what is pushed, and on which branch.
- Never merge or push to `main` or `master`. Use a non-production integration branch. Owner approval covers the milestone revision shown, never a production release.

Follow [delegation.md](delegation.md) for every handoff to another model.

## This repository

(Filled by /setup-workflow: check command and repo-specific rules.)
