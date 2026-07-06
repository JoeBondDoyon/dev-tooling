---
name: memory
description: Extra guidance for using the native persistent memory system well, shorthand decoding, when to promote something into MEMORY.md, and a worked example. The base mechanics (file locations, the user/feedback/project/reference type taxonomy, when to save) are already given every session automatically, this skill adds Joe-specific patterns on top.
---

# Memory Management

The base mechanics of the persistent memory system, file locations, the type taxonomy, when to save versus not, are already part of every session's instructions automatically. This skill adds patterns specific to how Joe actually uses it day to day.

## Decoding Shorthand

Joe uses nicknames, acronyms, and project codenames in normal conversation. When you hit one you don't recognize:

1. Check `MEMORY.md` first, the hot cache, covers most cases
2. Grep the rest of the memory directory for the term (`people/`, `project_*.md`, `feedback_*.md`)
3. If still unknown, ask, then save what you learn

**Always capture nicknames specifically** when saving a new person, they're the part most likely to come up again in casual reference ("ask Rob" rather than "ask Rob Shelton").

## Example Decoding

```
User: "ask rob about the associations angle"

1. MEMORY.md / people lookup:
   - rob -> Rob Shelton, Arctic IT, has insight into associations as a
     market segment adjacent to the tribal play (people/rob-shelton.md)

2. Decoded: "Ask Rob Shelton how the associations market segment relates
   to the tribal governments approach"
```

## When to Promote

Something earns a spot in `MEMORY.md` itself, not just its own topic file, when it's:
- An active project, not a completed or shelved one
- A person or fact that comes up often enough that looking it up separately every time is friction
- A standing preference or feedback item that should shape most sessions, not a one-off

Demote by leaving it in its own file, out of MEMORY.md, once a project completes or a contact goes quiet. Don't delete the file, just stop indexing it in the hot cache, see the hard-tasks skill's point about stale point-in-time snapshots for why this matters.

## Notes

- Keep MEMORY.md lean, it's meant to be skimmed in a few seconds, not read closely
- When editing memory files, preserve existing structure rather than reformatting wholesale
- If unsure whether something belongs in memory at all, versus being derivable from current code or state, it probably doesn't
