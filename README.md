# Dev Tooling for Claude Code & Cursor

A comprehensive set of automations, hooks, and the Ralph workflow for AI-assisted development.

## Quick Install

```bash
git clone https://github.com/DoyonTechnologyGroup/dev-tooling.git
cd dev-tooling && ./install/install.sh
```

The installer is interactive - it'll ask what you want to install.

### Install Options

**Interactive mode** (recommended):
```bash
./install/install.sh
```

**Install everything:**
```bash
./install/install.sh --all
```

**Just the Ralph workflow** (Works for Cursor And Claude Code):
```bash
./install/install.sh --ralph
```

**Just hooks** (sounds, notifications, auto-format):
```bash
./install/install.sh --hooks
```

**Pick specific pieces:**
```bash
./install/install.sh --sounds         # Just sound notifications
./install/install.sh --notifications  # Desktop + Teams notifications
./install/install.sh --commands       # All slash commands
```

**See all options:**
```bash
./install/install.sh --help
```

## What You Get

### Slash Commands

| Command | Purpose |
|---------|---------|
| `/ralph` | Smart workflow - bootstraps projects, plans features, executes tasks, records lessons |
| `/deps` | Check for outdated dependencies and security issues |
| `/test` | Run project tests |
| `/lint` | Run linters |
| `/fmt` | Format all files |
| `/pr` | Create pull request with summary |
| `/process-meetings` | Process meeting transcripts into structured notes |
| `/start` | Initialize workspace context with memory and meetings |

### Hooks (Claude Code)

| Hook | Event | Description |
|------|-------|-------------|
| `play-sound.sh` | Stop | Plays Glass sound when Claude finishes |
| `play-permission-sound.sh` | Notification | Plays Funk sound when permission needed |
| `play-error-sound.sh` | PostToolUseFailure | Plays Basso sound on tool errors |
| `desktop-notify.sh` | Notification | Shows native macOS notifications |
| `notify-teams.sh` | Stop | Sends Teams webhook notification |
| `auto-format.sh` | PostToolUse | Auto-formats files after edit/write |
| `auto-lint.sh` | PostToolUse | Runs linters and feeds errors to Claude |
| `auto-test.sh` | PostToolUse | Runs tests in background (async) |
| `log-session.sh` | Stop | Logs session info to sessions.log |
| `track-cost.sh` | Stop | Tracks token usage to usage.csv |
| `protect-branch.sh` | PreToolUse | Blocks edits on main/master branch |
| `teams-toggle.sh` | Utility | Toggle Teams notifications on/off |

## The Ralph Workflow

Ralph is a structured workflow for AI-assisted development that works across tools.

### How It Works

Just type `/ralph` - it figures out what to do based on context:

| Context | What Happens |
|---------|--------------|
| New project (no scaffold) | Bootstraps CLAUDE.md, docs/, lessons/, checks.yml |
| Scaffold exists, no tasks | Enters planning mode |
| Tasks defined | Executes next task |
| Task in progress | Resumes interrupted work |
| Something failed | Records a lesson |

### Cross-Tool Compatibility

When `/ralph` bootstraps a project, it creates:

- `CLAUDE.md` - The rules (source of truth)
- `docs/ralph-workflow.md` - Full workflow spec
- `.cursorrules` - Pointer file for Cursor
- `.github/copilot-instructions.md` - Pointer file for Copilot

**One source of truth, works everywhere.** Your Claude Code work is compatible with Cursor users.

### The Lesson System

Ralph learns from mistakes:

1. Task fails twice → Automatic lesson recorded
2. You say "that's wrong" → Lesson recorded
3. Same lesson 3+ times → Promoted to permanent rule in CLAUDE.md

Lessons compound. The project gets smarter over time.

## Meeting Pipeline

Automatically process Teams meeting transcripts into structured notes in Claude Code memory.

```
Teams Meeting → Transcript → OneDrive Sync → Local Mac → claude -p → Memory
```

### How It Works

1. **Cloud side**: Power Automate flows auto-enable recording and save transcripts to OneDrive
2. **Local side**: A launchd watcher detects new transcripts in `~/Documents/meeting-transcripts/raw/`
3. **Processing**: `claude -p` extracts attendees, decisions, action items, and summaries
4. **Memory**: Structured notes land in `~/.claude/projects/-Users-jbond/memory/meetings/`
5. **Context**: `/start` surfaces recent meetings; `/process-meetings` handles manual processing

### Install

```bash
./install/install.sh --meetings
```

This creates the transcript directories, installs the launchd watcher, and copies the slash commands.

### Cloud Setup

See [meeting-pipeline/setup.md](meeting-pipeline/setup.md) for Power Automate flow configuration, Entra ID app registration, and OneDrive sync setup.

### Manual Fallback

If the automated pipeline isn't set up, download transcripts from the Teams Recap page and drop them in `~/Documents/meeting-transcripts/raw/`, then run `/process-meetings`.

## Setup

### Teams Notifications (Optional)

1. Create an Incoming Webhook in Teams:
   - Channel → Manage channel → Connectors → Incoming Webhook → Configure
   - Copy the webhook URL

2. Save it:
```bash
echo "YOUR_WEBHOOK_URL" > ~/.claude/teams-webhook-url
```

3. Toggle on/off:
```bash
~/.claude/hooks/teams-toggle.sh on   # Enable
~/.claude/hooks/teams-toggle.sh off  # Disable
~/.claude/hooks/teams-toggle.sh      # Toggle
```

### View Logs

```bash
# Session history
cat ~/.claude/logs/sessions.log

# Token usage
cat ~/.claude/logs/usage.csv
```

## Documentation

- **[Azure Container Apps setup guide](docs/azure-container-apps-setup-guide.md)** — Reusable steps to deploy a new app to Azure Container Apps with GitHub Actions, plus an [IT request template](docs/templates/it-request-azure-container-app.md) to send to IT for app registration and role assignments.

## Project Templates

Quickly scaffold new projects:

```bash
./scripts/new-project.sh python my-api
./scripts/new-project.sh nextjs my-app
./scripts/new-project.sh streamlit my-dashboard
```

## Customization

### Sound Files (macOS)

```bash
export CLAUDE_DONE_SOUND="/path/to/sound.aiff"
export CLAUDE_PERMISSION_SOUND="/path/to/sound.aiff"
export CLAUDE_ERROR_SOUND="/path/to/sound.aiff"
```

### Disable Specific Hooks

Edit `~/.claude/settings.json` to remove or comment out hooks.

## Uninstall

```bash
./install/uninstall.sh
```

## File Structure

```
~/.claude/
├── settings.json
├── hooks/
│   └── *.sh
├── commands/
│   └── *.md
├── logs/
│   ├── sessions.log
│   ├── usage.csv
│   └── meetings.log
├── teams-webhook-url
└── projects/-Users-jbond/memory/meetings/
    ├── INDEX.md
    └── YYYY-MM-DD-*.md

# This repo also uses Ralph (bootstrapped)
dev-tooling/
├── CLAUDE.md              # Project rules
├── .cursorrules           # Pointer for Cursor
├── .github/
│   └── copilot-instructions.md
├── docs/
│   ├── ralph-workflow.md  # Full workflow spec
│   ├── prd.json           # Tasks and state
│   ├── plan.md            # Current plan
│   └── progress.md        # Execution log
├── meeting-pipeline/      # Meeting transcript pipeline
│   ├── process-transcript.sh
│   ├── watch-transcripts.sh
│   ├── meeting-note.md
│   ├── process-meetings.md
│   ├── transcript-watcher.plist
│   └── setup.md
├── lessons/
│   └── *.md               # Learned lessons
└── checks.yml             # Policy gates

# Per-project (created by /ralph)
your-project/
├── CLAUDE.md              # Project rules
├── .cursorrules           # Pointer for Cursor
├── .github/
│   └── copilot-instructions.md
├── docs/
│   ├── ralph-workflow.md  # Full workflow spec
│   ├── prd.json           # Tasks and state
│   ├── plan.md            # Current plan
│   └── progress.md        # Execution log
├── lessons/
│   └── *.md               # Learned lessons
└── checks.yml             # Policy gates
```
