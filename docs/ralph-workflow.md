# Ralph Workflow Specification

The complete execution loop and supporting systems for Ralph-managed development.

## Task Schema

Each task in `docs/prd.json` follows this schema:

```json
{
  "id": 1,
  "desc": "Short description of the task",
  "acceptance_criteria": [
    "Criterion 1 — testable condition",
    "Criterion 2 — testable condition"
  ],
  "files": ["path/to/file1.sh", "path/to/file2.sh"],
  "fast_checks": ["shellcheck scripts/*.sh", "bash -n scripts/my-script.sh"],
  "dependencies": [],
  "priority": 1,
  "done": false
}
```

### Fields

| Field | Type | Description |
|-------|------|-------------|
| `id` | int | Unique task ID, sequential |
| `desc` | string | What the task accomplishes |
| `acceptance_criteria` | string[] | Testable conditions for "done" |
| `files` | string[] | Files this task will create or modify |
| `fast_checks` | string[] | Commands to verify task (override default) |
| `dependencies` | int[] | Task IDs that must complete first |
| `priority` | int | Lower = higher priority |
| `done` | bool | Whether the task is complete |

## Execution Loop

**ONE task per run. Always STOP after completing or failing a task.**

1. **Read context** — Read `docs/ralph-workflow.md` (this file)
2. **Read constraints** — Read `checks.yml` for active checks
3. **Read lessons** — Read `lessons/README.md`, scan up to 3 relevant lesson files
4. **Read state** — Read `docs/prd.json`
5. **Check for work** — If no undone tasks, output "All tasks complete" and STOP
6. **Select task** — Pick the lowest-priority undone task whose dependencies are all done
7. **Claim task** — Set `current_task_id` in prd.json, increment `iteration`
8. **Restate criteria** — Output the acceptance criteria so they're visible
9. **Implement** — Write code for ONLY this task
10. **Check fast_checks** — If `fast_checks_default` is empty and task has no overrides, log warning and STOP
11. **Run checks** — Execute fast checks
12. **Handle failure** — If checks fail: rollback changes, retry (up to 2 retries total)
13. **Escalate** — If still failing after retries: clear `current_task_id`, log failure in `docs/progress.md`, write a lesson, trigger plan revision, STOP
14. **Complete** — If checks pass: verify acceptance criteria, mark `done: true`, set `last_completed_task_id`, clear `current_task_id`, log success in `docs/progress.md`, STOP

## Plan Revision Protocol

Triggered when a task fails after 2 retries.

1. Read the failure log from `docs/progress.md`
2. Read the lesson that was just written
3. Reassess: is the task too large? Are dependencies missing? Is the approach wrong?
4. Update `docs/plan.md` with revised approach
5. Update `docs/prd.json`: modify, split, or reorder tasks as needed
6. Log the revision in `docs/progress.md`
7. STOP — do not attempt execution in the same run as a revision

## Review Gate

After each task completion, run a review:

1. Find `last_completed_task_id` in `docs/prd.json`
2. Summarize what changed (files, lines, patterns)
3. Verify each acceptance criterion is satisfied
4. Flag risks: security, reliability, performance
5. Confirm fast checks passed
6. Output review notes — do NOT change code during review

## Compounding System (Lessons)

### Recording a Lesson

When something fails or surprises:

1. Create `lessons/{topic}-{YYYY-MM-DD}.md`
2. Include:
   - **Problem** — what went wrong or was surprising
   - **Symptom** — how it manifested
   - **Prevention** — what rule or check would prevent it
   - **Where to apply** — which files, configs, or workflows
   - **Reference** — paths, PRs, or links
3. If the lesson suggests an enforceable gate, add it to `checks.yml` under `proposals`

### Lesson Graduation

When the same lesson pattern recurs 3+ times:

1. Promote it to a permanent rule in `CLAUDE.md`
2. Move the corresponding `checks.yml` proposal to `checks` (active)
3. Note the graduation in the lesson files

## checks.yml Schema

```yaml
version: 1

# Active checks: hard constraints verified during execution
checks:
  - name: "descriptive-name"
    command: "shell command to run"
    on: "pre-commit | post-task | always"
    severity: "error | warning"

# Proposals: candidate gates from lessons. Not enforced until promoted.
proposals:
  - name: "descriptive-name"
    command: "shell command to run"
    reason: "Why this was proposed"
    lesson: "lessons/filename.md"
```

## Verification Standards

- Every task must have at least one fast check
- Fast checks must be runnable shell commands
- Acceptance criteria must be objectively verifiable
- "It works" is not an acceptance criterion — be specific

## Elegance Check

Before marking a task done, ask:

1. Is there a simpler way to achieve this?
2. Did I change only what was necessary?
3. Would a senior developer approve this diff?
4. Are there any leftover debug statements, commented code, or TODOs?

## Autonomous Bug Fixing

When a fast check fails:

1. Read the error output carefully
2. Identify the root cause (not just the symptom)
3. Fix the root cause
4. Re-run the check
5. If the same check fails 2 times with different fixes, STOP and write a lesson

## Subagent Strategy

For tasks that require research or exploration:

- Use subagents for parallel investigation (e.g., searching for patterns across files)
- Do NOT use subagents for simple, directed lookups
- Subagent results feed back into the main execution loop
- Never duplicate work between main agent and subagent
