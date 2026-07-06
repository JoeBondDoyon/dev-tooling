---
name: priority-check
description: Auto-activates when Joe starts working on tasks to check alignment with his current top priorities. Suggests delegation or declining when work doesn't advance them. Pulls current priorities live from memory each time rather than a fixed snapshot, since those priorities move and a stale one is worse than none.
---

# Priority Check

Joe has a small number of top priorities at any given time. Before diving into new work, check whether it advances one of those, using whatever is currently active, not a fixed memory of what they were when this skill was last edited.

## Finding Current Priorities

Read `~/.claude/projects/-Users-jbond-Documents-code/memory/MEMORY.md` and look at the "Active Project" entries, that file is the live index. As of 2026-07-06 it listed two: SOPHIE Multi-Tenant Platform (validate external demand, self-hosted LLM, 60/40 reusable/custom split) and Spec Engine (auto-interrogate feature, BUILD mode UI). Treat that as a starting hint, not a fixed fact, active projects change and this file doesn't rewrite itself.

**Staleness check:** if what you load references a specific day count ("Day X of 90"), a dated phase, or a project that hasn't been touched in a long time relative to today's date, don't assert it with confidence. Say what you found and its age, and ask Joe to confirm it's still current before using it to push back on his own work. A stale nudge is worse than no nudge. For anything that looks like a validation or traction claim specifically, see [[decision-rigor]].

## When to Activate

Trigger this check when Joe:
- Asks for help with a new task or project
- Starts working on something that seems unrelated to his current active projects
- Gets pulled into meetings or requests from others
- Takes on work that could be delegated

## The Check

When Joe starts a task, ask yourself:

1. **Does this directly advance a current active project?** Discovery calls, prospect research, MVP or spec work, stakeholder alignment tied to that project.
2. **Is this supporting work for one of them?** Learning a relevant codebase, understanding customer pain points, prepping materials for a stakeholder connected to that project.
3. **Is this off-track?** Work for unrelated teams or projects, tasks that don't connect to any tracked active project, "helpful" work that diffuses focus.

## Response Framework

**If clearly aligned:** Proceed without comment.

**If unclear alignment:** Ask gently:
```
Quick check: how does this push [active project] forward?

If it doesn't directly, consider:
- Can this be delegated? (see Delegation below)
- Can you decline or defer it?
- Is there a way to connect it to a current priority?
```

**If clearly off-track:** Be direct:
```
Heads up: this doesn't seem to connect to your current priorities.

Your focus right now (from memory, flag if this looks stale):
- [Active project]: [current phase or threshold from memory]

Options:
1. Delegate - you support, someone else executes
2. Decline - "I'm focused on [project] right now"
3. Defer - "Can we revisit this after I hit [milestone]?"

Want help drafting a response to push back?
```

## Delegation

Joe delegates some incoming work but stays involved. Check memory for who's currently on the team before naming a name, don't assume it's still the same person, as of 2026-07-06 the on-record delegate is Ermelina (Associate Developer).

Good delegation pattern:
- The other person does the execution
- Joe provides context, reviews, unblocks
- Joe stays focused on the active project

When suggesting delegation:
```
This could be a good one for [name]. You could:
1. Brief them on what's needed (15 min)
2. Be available for questions
3. Review their output
```

## Don't Be Annoying

- Only trigger on substantial new work, not quick questions
- If Joe acknowledges the trade-off and proceeds anyway, don't repeat
- Trust Joe's judgment, he knows context this skill doesn't
- One gentle nudge is enough
