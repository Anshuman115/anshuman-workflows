# Anshuman Workflows

How I take a feature from an idea to an accepted, archived result. The skills are entry points. [Delegation](delegation.md) controls who does the work, [conventions](conventions.md) define the handoffs, [UI checks](ui-checks.md) guide the optional review and QA of screen states, and [templates](templates/) carry decisions between chats.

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
| Review, optional | /review-tickets pairing all | Only when I ask, mainly for UI work: gaps raised, I decide which to fix |
| Implementation | /implement | One ticket, active milestone or ready tickets; sequential or isolated parallel work |
| QA, optional | /qa pairing M1 | Only when I ask, mainly for UI work: runtime checks of what was built |
| Owner | Approve or send back | My approval permits milestone integration; QA is not required |
| Owner-directed closure | /close-feature pairing | Open items confirmed with me (done, drop or move), feature closed per tracker, no release |

Replace pairing with your feature slug. Without milestones, use /implement 04 or /implement for the ready set. With milestones repeat for each approved increment; do not start the next automatically. Agents ask me when evidence is missing instead of blocking. No agent merges or pushes to production.

Implementation uses [tdd](skills/tdd/SKILL.md), [code-review](skills/code-review/SKILL.md) and, when interface design is in question, [codebase-design](skills/codebase-design/SKILL.md). Optional review challenges the plan; code review checks the diff; optional QA operates the actual product. These are instructions for agents, not automated branch protections.

## Sources

Planning, prototyping, TDD, module design and two-axis code review adapt [Matt Pocock's skills](https://github.com/mattpocock/skills) from the local skill set ([MIT notice](LICENSE.mattpocock)). The optional review and QA combine [cognitive walkthroughs](https://www.nngroup.com/articles/cognitive-walkthroughs/), [Spec Kit](https://github.com/github/spec-kit) requirements checks, [Impeccable](https://github.com/pbakaus/impeccable) critique, Break UI's realistic boundary data and [Callstack's exploratory testing approach](https://github.com/callstack/agent-device). They do not require installing those skill suites.
