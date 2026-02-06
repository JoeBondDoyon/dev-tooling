# CLAUDE.md

Project-specific guidance for AI assistants.

## Core Principles

- **Simplicity First:** Make every change as simple as possible. Minimal code impact.
- **No Laziness:** Find root causes. No temporary fixes. Senior developer standards.
- **Minimal Impact:** Changes touch only what's necessary. Don't introduce bugs.
- **Lint Baseline:** If repo-wide lint already fails, do not introduce NEW lint errors in files you touch.

## Workflow Files

These files are NOT application code and may be freely created or edited:
`CLAUDE.md`, `README.md`, `docs/**`, `lessons/**`, `checks.yml`

## Planning Mode

Enter plan mode for ANY non-trivial task (3+ steps or architectural decisions).

- Write `docs/plan.md` + update `docs/prd.json` BEFORE writing any application code
- If something goes sideways, STOP and re-plan immediately
- If stuck after 2 retries, stop and revise the plan

### Plan Template (docs/plan.md)

Every plan must include:
- **Goal** — what we're building and why
- **Non-goals** — what we're explicitly not doing
- **Approach** — how we'll build it
- **Task list** — Ralph tasks (see Task Schema in `docs/ralph-workflow.md`)
- **Risks and mitigations**
- **Fast checks** — exact commands to validate

## Ralph Workflow

**Before executing any task**, read `docs/ralph-workflow.md` for the full execution loop.

## Language-Specific Rules

### Shell/Bash

- Use `set -euo pipefail` at the top of every script
- Quote all variable expansions: `"$var"` not `$var`
- Use `shellcheck` for linting when available
- Prefer `[[ ]]` over `[ ]` for conditionals
- Use `$(command)` not backticks for command substitution
- Always handle the case where a directory or file doesn't exist before operating on it
- Use `#!/bin/bash` (not `#!/bin/sh`) for bash-specific features
- Make scripts executable: `chmod +x`
