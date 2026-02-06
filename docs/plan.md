# Plan: Meeting Transcript Pipeline

## Goal

Fully automated pipeline: Teams meeting transcript file → processed meeting note in Claude Code memory. Zero manual steps after dropping a transcript file in the raw folder.

## Non-goals

- Building the Power Automate flows (those are documented, not coded)
- Auto-downloading transcripts from Teams (handled by OneDrive sync or manual download)
- Real-time processing during meetings

## Approach

Build shell scripts in `dev-tooling/scripts/` that:
1. Process a single transcript via `claude -p` into structured markdown
2. Watch a folder for new transcripts and process them automatically
3. Run via macOS launchd on a 5-minute interval (or WatchPaths trigger)

Add slash commands:
- `/process-meetings` for manual processing
- Update `/start` to check for recent meeting notes

Add installer support via `--meetings` flag.

Write setup documentation for the Power Automate / Graph API side (for IT team).

## Task List

| ID | Description | Priority | Dependencies |
|----|-------------|----------|--------------|
| 1 | Create meeting-note.md template | 1 | — |
| 2 | Create process-transcript.sh | 2 | 1 |
| 3 | Create watch-transcripts.sh | 3 | 2 |
| 4 | Create launchd plist | 4 | 3 |
| 5 | Create /process-meetings command | 5 | 2 |
| 6 | Update /start command with meeting check | 6 | 1 |
| 7 | Add --meetings flag to install.sh | 7 | 2, 3, 4, 5 |
| 8 | Create meeting-pipeline-setup.md (IT doc) | 8 | — |
| 9 | Update README.md | 9 | 7 |

## Risks and Mitigations

| Risk | Mitigation |
|------|------------|
| `claude` CLI not on PATH in launchd | Use full path in script, detect at install |
| Transcript formats vary (.vtt, .txt, .docx) | Handle .vtt and .txt first; .docx is stretch |
| Large transcripts exceed context | Truncate to last 100K chars with warning |
| shellcheck may flag `claude -p` patterns | Add targeted shellcheck disables where needed |

## Fast checks

```bash
shellcheck scripts/process-transcript.sh scripts/watch-transcripts.sh
bash -n scripts/process-transcript.sh scripts/watch-transcripts.sh
bash -n install/install.sh
```
