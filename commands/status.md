# /status - Generate Status Update

Generate a status update for team meetings or 1:1s.

## Instructions

### Step 1: Gather Context

Read the user's memory to understand current work:
- `~/.claude/projects/-Users-jbond-Documents-code/memory/MEMORY.md` - current priorities and active projects
- `~/.claude/projects/-Users-jbond-Documents-code/memory/sophie-context.md` - SOPHIE status and technical details

Don't assume the specifics below (90-day plan, validation thresholds) are still current, they're from Feb 2026. Pull whatever's actually active from MEMORY.md and use that instead if it's changed.

Check for recent activity:
- Git commits in active projects
- Recent files modified
- Any task lists or progress notes

### Step 2: Determine Audience

Ask if not specified. Check `people/` for the current team roster rather than assuming the names below are still right:
```
Who's this status for?
1. Greg 1:1
2. Innovation & Growth team (Greg, Phil, Tom, Naveen, Jenny, Ermelina)
3. Leadership only (Phil, Tom)
4. Just for my records
```

### Step 3: Generate Status Update

**Format for team meetings (Mon/Wed/Thu):**

```markdown
## Status Update - [Date]

### SOPHIE Progress
- [What was accomplished]
- [Key learnings/insights]
- [Blockers or risks]

### This Week
- [Current focus]
- [Upcoming milestones]

### Need Input On
- [Decisions needed from team]
- [Questions for discussion]

### Supporting Ermelina On
- [Delegated items and their status]
```

**Format for Greg 1:1:**

```markdown
## 1:1 Update - [Date]

### Progress Against 90-Day Plan
- Day [X] of 90
- [Phase]: [Days 1-30 / 31-60 / 61-90]
- [Key accomplishments toward validation thresholds]

### SOPHIE Discovery
- Calls completed: [X]
- Key themes emerging: [list]
- Validation progress: [X/5 budget-owner calls or X/2 orgs willing to pay]

### Blockers
- [What's slowing me down]

### Questions for Greg
- [Topics to discuss]
```

### Step 4: Offer to Save or Send

```
Want me to:
1. Copy to clipboard
2. Save to a file
3. Post to Teams (if webhook configured)
```

## Notes

- Tie progress back to whatever the current validation thresholds actually are, per MEMORY.md, not a fixed memory of them (they were 5 budget-owner calls or 2 paying orgs as of Feb 2026, confirm before citing)
- Be honest about blockers, Greg wants to help
