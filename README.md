# Anshuman Workflows

Personal streamlined engineering workflow skills built on top of Matt Pocock's workflow (`/grill-me` → optional `/prototype` → `/to-spec` → `/to-tickets`), adding optional milestone planning and collapsing implementation into one milestone-aware skill.

## Workflow

```text
/grill-me → (optional) /prototype → /to-spec → /to-tickets → (optional) /to-milestones → /implement [ticket?] → owner-only release to main
```

## Skills Included

- **`to-milestones`**: Groups existing tickets into flat, user-verifiable product milestones (`M1`, `M2`, `M3`...) in one `milestones.md` file alongside `spec.md` / `issues/`. Never edits ticket files, never nests sub-milestones, validates dependency ordering, freezes approved milestones on reruns, and never targets `main`/`master`.
- **`implement`**: Unified implementation skill replacing separate `implement`, `implement-spec`, and `implement-milestone` skills. Auto-detects `milestones.md`, asks one-by-one vs. parallel subagents, runs each milestone on a sequential short-lived branch (`<base>-m1`, `<base>-m2`...), always pauses at `awaiting-review` for owner approval (or on-demand short chat verification), merges into `base_branch` only after explicit approval, and **never** merges or pushes to `main`.

## Install

```bash
chmod +x install.sh
bash install.sh
```

`install.sh` symlinks `to-milestones` and `implement` into:
- `~/.omp/agent/skills/` (Oh My Pi native user skills)
- `~/.agents/skills/` (cross-runtime alias for omp, Codex, Antigravity, Gemini CLI)
- `~/.claude/skills/` (Claude Code)

Any replaced copies of legacy `implement` or `implement-spec` are safely backed up under `~/.omp/agent/backups/` rather than deleted.
