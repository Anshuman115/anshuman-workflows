# Anshuman Workflows

How I take a feature from an idea to an accepted, archived result. The skills are entry points. [Delegation](delegation.md) controls who does the work, [conventions](conventions.md) define the handoffs, [UI checks](ui-checks.md) define what review and QA prove for each screen state, and [templates](templates/) carry decisions and evidence between fresh chats.

## Install

From this checkout, on macOS or Linux with Bash:

```bash
bash install.sh
```

On a **new machine after this version is published**, with Git and GitHub access:

```bash
git clone https://github.com/Anshuman115/anshuman-workflows.git "$HOME/anshuman-workflows" && bash "$HOME/anshuman-workflows/install.sh"
```

Keep the checkout: the installer links skills into ~/.agents/skills, ~/.omp/agent/skills and ~/.claude/skills. Existing conflicting entries, including symlinks and legacy implement-spec, are moved into a dated backup under ~/.omp/agent/backups. Rerun after adding skills. Reload the agent. Hosts may use /skill:name or a plugin prefix instead of /name. Use either the installer or the Claude plugin, not both. The installer does not change provider settings or install browsers, SDKs, devices or credentials.

For a **new project only**, run `bash install.sh --templates /path/to/private/starter`. This seeds private blank forms under the specified directory, not a new global policy. Use [project.md](templates/project.md) to capture commands and overrides, then point your project's agent instructions at it. Existing projects keep their tracker and conventions. Never copy private project reports into this bundle.

## From idea to closure

| Session | Command | Exit condition |
| --- | --- | --- |
| Plan | /grill-me | Decisions and non-goals confirmed by owner |
| Plan, optional | /prototype | One uncertain design or state question answered |
| Plan | /to-spec | User outcomes and test surfaces agreed |
| Plan | /to-tickets | Approved vertical slices with blockers |
| Plan, optional | /to-milestones | Flat, verifiable groups on non-production branches |
| Fresh review | /review-tickets pairing all | Missing journeys and unclear decisions resolved for the scope |
| Separate implementation | /implement | One ticket, active milestone or ready tickets; sequential or isolated parallel work |
| Fresh QA | /qa pairing M1 | Independent runtime evidence for implemented work and affected prior journeys |
| Owner | Approve or send back | Only a current QA pass plus approval permits milestone integration |
| Fresh final QA | /qa pairing final | Complete integrated feature checked at the revision being closed |
| Owner-directed closure | /close-feature pairing | Evidence reconciled, feature closed per tracker, no release |

Replace pairing with your feature slug. Without milestones, use /implement 04 or /implement for the ready set, then /qa pairing 04 or /qa pairing implemented. Repeat implementation and fresh QA on failures. With milestones repeat for each approved increment; do not start the next automatically. No agent merges or pushes to production.

Implementation uses [tdd](skills/tdd/SKILL.md), [code-review](skills/code-review/SKILL.md) and, when interface design is in question, [codebase-design](skills/codebase-design/SKILL.md). Review challenges the plan itself; code review checks the diff; QA operates the actual product. These are instructions for agents, not automated branch protections.

## Sources

Planning, prototyping, TDD, module design and two-axis code review adapt [Matt Pocock's skills](https://github.com/mattpocock/skills) from the local skill set ([MIT notice](LICENSE.mattpocock)). The independent review and QA combine [cognitive walkthroughs](https://www.nngroup.com/articles/cognitive-walkthroughs/), [Spec Kit](https://github.com/github/spec-kit) requirements checks, [Impeccable](https://github.com/pbakaus/impeccable) critique, Break UI's realistic boundary data and [Callstack's exploratory testing approach](https://github.com/callstack/agent-device). They do not require installing those skill suites.
