# Anshuman Workflows

My way of taking a feature from an idea to a closed, archived result. It is [Matt Pocock's skills](https://github.com/mattpocock/skills) adapted to how I work, with a few additions: milestones with owner approval, closure, a lead model that delegates to cheap workers, and private planning files.

## Install

```bash
git clone https://github.com/Anshuman115/anshuman-workflows.git "$HOME/anshuman-workflows" && bash "$HOME/anshuman-workflows/install.sh"
```

The installer links the skills into `~/.agents/skills`, `~/.omp/agent/skills` and `~/.claude/skills`. Keep the checkout, rerun after pulling, and reload the agent. Some hosts use `/skill:name` or a plugin prefix instead of `/name`.

## Commands

| Command | Purpose |
| --- | --- |
| /setup-workflow | Once per repo: create the private `.local/` folder with your shared rules |
| /grill-me | Discuss the idea, challenge assumptions, settle decisions |
| /write-spec | Write what we are building, why, and the decisions made |
| /split-work | Break the spec into work packages (WP-01…) with blocking edges; offers milestones for bigger features |
| /review-work | Optional, mainly UI: find gaps before building |
| /implement | Build one work package, the ready set, or a milestone; sequential or parallel |
| /qa | Optional, mainly UI: test the running product |
| /close-feature | Confirm open items with the owner, capture lessons, archive |
| /what-now | Anytime: where things stand and the next command |
| /migrate-workflow | Temporary: move work from `.scratch/`, Spec Kit, OpenSpec, GSD and others into `.local/` |

Support skills used inside the flow: tdd, code-review, codebase-design, prototype.

How much to use:

- **Small fix:** just implement and run the repo's check.
- **Medium feature:** /grill-me → /write-spec → /split-work → /implement → /close-feature.
- **Large feature:** the same, with milestones and the optional reviews.

## Files

```text
.local/                     # private, excluded from Git
├── conventions.md          # coding rules, adapted per repo
├── delegation.md           # lead and worker rules
├── <other rules>.md        # anything else in rules/
├── glossary.md             # optional
├── lessons.md              # one line per lesson
├── features/<feature>/
│   ├── spec.md
│   ├── work-packages/NN-slug.md
│   └── milestones.md       # optional
└── archive/<feature>/
```

[rules/](rules/) holds the master copies. /setup-workflow copies every `.md` file in it into each repo, so to add a shared rule, add a file there. In a repo that is already set up, run /setup-workflow again to bring it in. [ui-checks.md](ui-checks.md) guides the optional review and QA of screens. [workflow.json](workflow.json) lists the steps in order; my website draws its diagram from it, so update it when a step changes. The website also lists the files in `rules/`.

## Credits

Planning, prototyping, TDD, module design, vertical slicing and two-axis code review come from [Matt Pocock's skills](https://github.com/mattpocock/skills) ([MIT notice](LICENSE.mattpocock)). The lessons step and the /what-now routing take ideas from [Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin). The optional review and QA draw on [cognitive walkthroughs](https://www.nngroup.com/articles/cognitive-walkthroughs/), [Spec Kit](https://github.com/github/spec-kit), [Impeccable](https://github.com/pbakaus/impeccable) and [Callstack's exploratory testing](https://github.com/callstack/agent-device). None of these need to be installed.
