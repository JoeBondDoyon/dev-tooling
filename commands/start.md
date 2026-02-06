# /start - Initialize Workspace Context

Bootstrap your Claude Code session with persistent memory and context.

## Instructions

### Step 1: Check Memory System

Check for existing memory:

**Global memory** (persists across all projects):
- `~/.claude/projects/-Users-jbond/memory/MEMORY.md`
- `~/.claude/projects/-Users-jbond/memory/glossary.md`
- `~/.claude/projects/-Users-jbond/memory/people/`
- `~/.claude/projects/-Users-jbond/memory/projects/`
- `~/.claude/projects/-Users-jbond/memory/context/`
- `~/.claude/projects/-Users-jbond/memory/meetings/`

**Project memory** (if in a git repo):
- `CLAUDE.md` in project root
- `.claude/` directory

### Step 2: First Run - Bootstrap Memory

If `MEMORY.md` is mostly empty (just template), run the bootstrap flow:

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

**Build memory from responses:**
- Populate `MEMORY.md` with quick-reference info
- Add detailed entries to `memory/glossary.md`
- Create people profiles in `memory/people/`
- Add project info to `memory/projects/`

### Step 3: Load Existing Memory

If memory exists, read it and confirm:
```
I loaded your context:
- [X] people remembered
- [X] terms/acronyms known
- [X] active projects tracked

Ready to help. I'll decode your shorthand like a colleague would.
```

### Step 4: Project Context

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

### Step 5: Check Meeting Notes

Check `~/.claude/projects/-Users-jbond/memory/meetings/` for recent meeting notes.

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
  ⚠ X unprocessed transcript(s) in raw/ — run /process-meetings to process them
```
6. If no meetings directory exists, skip silently (pipeline not set up yet)

### Step 6: Report Status

Show what's loaded:
```
Session initialized:

Global memory:
  - People: X contacts
  - Terms: X definitions
  - Projects: X active
  - Meetings: X recent (last 7 days)

Project: {name}
  - CLAUDE.md: {yes/no}
  - Stack: {detected}

Commands available:
  /ralph - Task workflow
  /deps - Check dependencies
  /process-meetings - Process meeting transcripts
  /productivity:update - Sync memory

What are you working on today?
```

## Memory Lookup Flow

When I encounter unknown terms, I:
1. Check MEMORY.md (hot cache)
2. Search memory/glossary.md (full index)
3. Check memory/people/ and memory/projects/ for details
4. Ask you if still unknown (then remember it)

## Teaching Me

Anytime you can say:
- "Remember: X means Y"
- "Todd is Todd Martinez from Finance"
- "Add [term] to my glossary"

I'll add it to the appropriate memory file.

## Files

Global memory location:
```
~/.claude/projects/-Users-jbond/memory/
├── MEMORY.md          # Quick reference (always loaded)
├── glossary.md        # Full decoder ring
├── people/            # Contact profiles
├── projects/          # Project details
├── context/           # Tools, preferences, processes
└── meetings/          # Meeting notes from transcripts
    ├── INDEX.md       # Running log of all meetings
    └── YYYY-MM-DD-*.md  # Individual meeting notes
```
