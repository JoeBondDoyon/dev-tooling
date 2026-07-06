#!/bin/bash
# Watch for new meeting transcripts and process them.
# Designed to run periodically via launchd (every 5 minutes) or on folder change.
#
# Checks ~/Documents/meeting-transcripts/raw/ for unprocessed .vtt and .txt files,
# runs process-transcript.sh on each, and logs activity.

set -euo pipefail

RAW_DIR="$HOME/Documents/meeting-transcripts/raw"
PROCESSED_DIR="$HOME/Documents/meeting-transcripts/processed"
LOG_FILE="$HOME/.claude/logs/meetings.log"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROCESS_SCRIPT="$SCRIPT_DIR/process-transcript.sh"

# Ensure directories and log exist
mkdir -p "$RAW_DIR"
mkdir -p "$PROCESSED_DIR"
mkdir -p "$(dirname "$LOG_FILE")"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# Verify process script exists
if [[ ! -x "$PROCESS_SCRIPT" ]]; then
    log "ERROR: process-transcript.sh not found or not executable at $PROCESS_SCRIPT"
    exit 1
fi

# Find new files to process
FOUND=0
for file in "$RAW_DIR"/*.vtt "$RAW_DIR"/*.txt "$RAW_DIR"/*.md; do
    # Skip if glob didn't match (no files)
    [[ -f "$file" ]] || continue

    BASENAME=$(basename "$file")

    # Skip if already processed
    if [[ -f "$PROCESSED_DIR/$BASENAME" ]]; then
        log "SKIP: $BASENAME (already in processed/)"
        continue
    fi

    FOUND=$((FOUND + 1))
    log "PROCESSING: $BASENAME"

    if "$PROCESS_SCRIPT" "$file" >> "$LOG_FILE" 2>&1; then
        log "SUCCESS: $BASENAME"
    else
        log "FAIL: $BASENAME (exit code $?)"
    fi
done

if [[ "$FOUND" -eq 0 ]]; then
    log "No new transcripts found."
fi

exit 0
