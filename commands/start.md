# /start - Initialize Workspace Context

Bootstrap a new setup, or catch up an existing one, then check project context and meeting notes.

## Instructions

### Step 1: Check Memory State

The native memory system already loads `~/.claude/projects/-Users-jbond-Documents-code/memory/MEMORY.md` (and everything it points to) into every session automatically, no manual check needed for that part.

Look at what's actually there:
- If `MEMORY.md` is close to a fresh template (little more than headers, no real entries), treat this as a new setup and run the bootstrap flow below.
- Otherwise, skip straight to Step 3.

### Step 2: First Run - Bootstrap Memory

**Ask the user:**
```
Let me learn about your work context. This helps me understand your shorthand and be more useful.

1. What's your name and role?
2. What team or company are you with?
3. What are you currently focused on?
```

**Then ask about their work:**
```
What are some acronyms, terms, or shorthand you use at work?
(e.g., "PSR means Pipeline Status Report", "Todd is Todd Martinez from Finance")
```

**Save what you learn** using the native memory system's own rules: a person becomes `people/<name>.md`, an active focus becomes a `project_*.md` file indexed in MEMORY.md, a standing preference becomes a `feedback_*.md` file. It's one flat structure now, no separate glossary or context folder, see the `memory` skill for the full pattern and a worked example.

### Step 3: Project Context

If in a git repo, check for:
- `CLAUDE.md` (project-specific rules)
- `README.md` (project overview)
- `docs/` (documentation)

If `CLAUDE.md` doesn't exist in the project, offer to create one:
```
No project CLAUDE.md found. Want me to create one with:
- Project description
- Code conventions
- Key files and architecture
```

### Step 4: Check Meeting Notes

Check `~/.claude/projects/-Users-jbond-Documents-code/memory/meetings/` for recent meeting notes.

1. If the `meetings/` directory exists, read `meetings/INDEX.md`
2. Count meeting notes from the last 7 days (by filename date prefix YYYY-MM-DD)
3. Report:
```
Meetings:
  - X meeting(s) in the last 7 days
  - [list titles and dates of recent ones]
```
4. Check `~/Documents/meeting-transcripts/raw/` for unprocessed transcript files
5. If unprocessed files exist, flag them:
```
  X unprocessed transcript(s) in raw/, run /process-meetings to process them
```
6. If no meetings directory exists, skip silently (pipeline not set up yet)

### Step 5: Report Status

```
Session initialized:

Memory: [X] active projects, [X] people tracked (see MEMORY.md)
Meetings: X recent (last 7 days)

Project: {name}
  - CLAUDE.md: {yes/no}
  - Stack: {detected}

Commands available:
  /ralph - Task workflow
  /deps - Check dependencies
  /process-meetings - Process meeting transcripts

What are you working on today?
```

## Files

Memory lives at `~/.claude/projects/<cwd-slug>/memory/`, scoped to whatever directory the session actually runs from. See the `memory` skill for the full structure and lookup pattern rather than duplicating it here.
