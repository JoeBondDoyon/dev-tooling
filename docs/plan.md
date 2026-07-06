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

---

# Plan: Fix Memory Path Drift + Backfill Missing Commands/Skills

## Goal

The meeting pipeline (and several other commands) hardcoded `~/.claude/projects/-Users-jbond/memory/`, correct when this was built on 2026-02-05, but no longer the memory scope Claude Code actually loads (that's now `~/.claude/projects/-Users-jbond-Documents-code/memory/`, scoped to the working directory Joe actually runs sessions from). Fix the drift, and bring the personal commands and skills that only ever existed on the local machine into this repo so they're versioned, matching what this repo is for.

## Non-goals

- Rewriting the meeting pipeline itself. It already works correctly: the deployed copies of the scripts were hand-fixed at some point and are proven working (meetings.log shows a healthy 5-minute cycle), just never committed.
- Migrating or deleting the old `-Users-jbond` memory data. Handled directly in the memory folders, not through this repo.
- Updating memory-layer. Separate repo, handled separately.
- Redesigning meeting-prep.md's hardcoded team roster. Noted as a followup, not done here.

## Approach

1. Finish the already-started `fix/meeting-pipeline-paths` branch: commit the path fix (the shell scripts were already correct in the deployed copies, just sitting uncommitted), extend it to `meeting-pipeline/process-meetings.md` and `install/install.sh`'s hardcoded `MEETINGS_MEMORY`.
2. Reconcile `commands/debug.md` (added on `main` after this branch had already forked) with the reproduce-first improvement made locally today, and wire it into `install.sh`, which never actually installs it.
3. Add the personal commands that only ever existed locally, never in this repo: `start.md` (install.sh already expects it under `commands/`), `interview.md`, `meeting-prep.md`, `status.md`.
4. Add a `skills/` directory (new, parallel to `commands/`) with the 5 personal skills built today: `hard-tasks`, `priority-check`, `communication-calibration`, `decision-rigor`, `memory`. Add a `--skills` flag to `install.sh` following the existing flag pattern.

## Task List

| ID | Description | Priority | Dependencies |
|----|-------------|----------|--------------|
| 10 | Commit meeting-pipeline path fix (scripts + process-meetings.md + install.sh) | 1 | none |
| 11 | Reconcile debug.md improvements, wire into install.sh | 2 | none |
| 12 | Add start.md, interview.md, meeting-prep.md, status.md to commands/ | 3 | 10 |
| 13 | Add skills/ directory with 5 skills, add --skills flag to install.sh | 4 | none |

## Risks and Mitigations

| Risk | Mitigation |
|------|------------|
| Live launchd watcher breaks if scripts change unexpectedly | Scripts aren't changing behavior, just committing what's already deployed and working |
| install.sh syntax errors from manual edits | `bash -n install/install.sh` after every change |
| Losing the old memory data at `-Users-jbond` | Not touched by this repo at all, handled directly and separately |

## Fast checks

```bash
bash -n install/install.sh
bash -n meeting-pipeline/process-transcript.sh meeting-pipeline/watch-transcripts.sh
shellcheck meeting-pipeline/process-transcript.sh meeting-pipeline/watch-transcripts.sh install/install.sh
```

---

# Followup: Loose Ends

## Goal

Close out the followups noted above: the pre-existing `read -p` shellcheck warnings in install.sh, and meeting-prep.md's hardcoded team roster.

## Approach

1. `read -p` to `read -rp` throughout install.sh (SC2162), pre-existing, not introduced by this work, but cheap to fix while here.
2. Create people profiles for Tom, Naveen, Jenny, Ermelina (previously undocumented despite being named in two commands), then point meeting-prep.md and status.md at `people/` instead of a hardcoded list that will drift the same way the memory path did.

## Task List

| ID | Description | Priority | Dependencies |
|----|-------------|----------|--------------|
| 14 | Fix read -p shellcheck warnings in install.sh | 1 | none |
| 15 | Point meeting-prep.md and status.md rosters at people/ instead of a hardcoded list | 2 | none |

## Fast checks

```bash
bash -n install/install.sh
shellcheck install/install.sh
```

---

# Followup: Delegation Skill

## Goal

Add a sixth skill covering when and how to delegate work well: parallel tool calls, forks, fresh agents, and Workflow, matching the same house style as the other five.

## Task List

| ID | Description | Priority | Dependencies |
|----|-------------|----------|--------------|
| 16 | Add skills/delegation/SKILL.md, wire into README skills table | 1 | none |

## Fast checks

```bash
test -f skills/delegation/SKILL.md
```
