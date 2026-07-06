# /process-meetings - Process Meeting Transcripts

Manually process unprocessed meeting transcripts into structured notes.

## Instructions

### Step 1: Check for unprocessed transcripts

Look in `~/Documents/meeting-transcripts/raw/` for `.vtt` and `.txt` files.

Check `~/Documents/meeting-transcripts/processed/` to see which files have already been processed (same filename exists in processed/).

Report what you find:
- How many unprocessed transcript files
- Their filenames and approximate sizes
- If no unprocessed files, say "No unprocessed transcripts found." and STOP

### Step 2: Process each transcript

For each unprocessed transcript file:

1. Read the transcript file content
2. Extract the following into a structured meeting note:
   - **Date/time** from the content or filename (YYYY-MM-DD format)
   - **Attendees** from speaker labels
   - **Summary** (3-5 bullet points)
   - **Decisions** made
   - **Action items** with owners (checkbox format, "unassigned" if unclear)
   - **Key discussion topics** with brief notes
   - **Project tags** (SOPHIE, Vuln Genie, PTO Tool, Tribal Platforms, or "General")
   - **Duration** estimate from timestamps (or "Unknown")
   - **Title** (short, 3-6 words)
3. Write the structured note using the template format from `meeting-pipeline/meeting-note.md` (in the dev-tooling repo)
4. Save to `~/.claude/projects/-Users-jbond-Documents-code/memory/meetings/YYYY-MM-DD-{slug}.md`
5. Include the full raw transcript in a collapsed `<details>` section
6. Update `~/.claude/projects/-Users-jbond-Documents-code/memory/meetings/INDEX.md`, append a row with date, title, attendees, key topics
7. Move the raw transcript to `~/Documents/meeting-transcripts/processed/`

### Step 3: Report results

After processing, report:

```
Processed X meeting transcript(s):

1. YYYY-MM-DD: Title
   - Attendees: names
   - Key topics: topics
   - Action items: count

Saved to: ~/.claude/projects/-Users-jbond-Documents-code/memory/meetings/
```

### Step 4: Surface insights

If any meetings contain:
- Action items assigned to Joe or unassigned → highlight them
- Decisions relevant to active projects (SOPHIE, Vuln Genie) → flag for follow-up
- New people mentioned → suggest adding to memory/people/

## Notes

- This command does the same work as `meeting-pipeline/process-transcript.sh` but inline within a Claude session
- Useful as a fallback when the launchd watcher isn't running
- If the meetings/ directory or INDEX.md don't exist, create them
