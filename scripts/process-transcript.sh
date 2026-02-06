#!/bin/bash
# Process a single meeting transcript file into a structured meeting note.
# Usage: process-transcript.sh <path-to-transcript>
#
# Reads a .vtt or .txt transcript, calls claude -p to extract structured info,
# saves the result to memory/meetings/, updates INDEX.md, and moves the
# raw file to processed/.

set -euo pipefail

TRANSCRIPT_FILE="${1:-}"
if [[ -z "$TRANSCRIPT_FILE" ]]; then
    echo "Usage: $0 <path-to-transcript-file>" >&2
    exit 1
fi

if [[ ! -f "$TRANSCRIPT_FILE" ]]; then
    echo "Error: File not found: $TRANSCRIPT_FILE" >&2
    exit 1
fi

# Paths
MEMORY_DIR="$HOME/.claude/projects/-Users-jbond/memory/meetings"
PROCESSED_DIR="$HOME/Documents/meeting-transcripts/processed"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_FILE="$(dirname "$SCRIPT_DIR")/templates/meeting-note.md"
CLAUDE_BIN="${CLAUDE_BIN:-/opt/homebrew/bin/claude}"

# Ensure directories exist
mkdir -p "$MEMORY_DIR"
mkdir -p "$PROCESSED_DIR"

# Validate claude CLI exists
if [[ ! -x "$CLAUDE_BIN" ]]; then
    echo "Error: claude CLI not found at $CLAUDE_BIN" >&2
    echo "Set CLAUDE_BIN to the correct path." >&2
    exit 1
fi

# Read transcript content (truncate to ~100K chars to stay within context)
TRANSCRIPT_CONTENT=$(head -c 100000 "$TRANSCRIPT_FILE")
FILENAME=$(basename "$TRANSCRIPT_FILE")

# Read template
if [[ ! -f "$TEMPLATE_FILE" ]]; then
    echo "Error: Template not found at $TEMPLATE_FILE" >&2
    exit 1
fi
TEMPLATE_CONTENT=$(cat "$TEMPLATE_FILE")

# Build the prompt for claude
PROMPT="You are processing a meeting transcript into a structured meeting note.

Here is the template to follow (replace all {placeholders} with real content):

$TEMPLATE_CONTENT

Instructions:
- Extract the meeting date/time from the transcript content or filename. Use YYYY-MM-DD format.
- List all attendees found from speaker labels.
- Write 3-5 bullet point summary of the key discussion points.
- List any decisions that were made.
- List action items with owners (use checkbox format). If no owner is clear, write \"unassigned\".
- Identify key discussion topics and write brief notes for each.
- For the Projects field, tag any relevant projects mentioned (e.g., SOPHIE, Vuln Genie, PTO Tool, Tribal Platforms). Use \"General\" if none apply.
- Estimate duration if timestamps are available, otherwise write \"Unknown\".
- For the title, create a short descriptive title (3-6 words) from the content.
- Include the full raw transcript in the collapsed details section.
- Output ONLY the filled-in markdown. No explanations or preamble.

Here is the transcript from file \"$FILENAME\":

$TRANSCRIPT_CONTENT"

# Call claude to process
echo "Processing: $FILENAME ..."
MEETING_NOTE=$("$CLAUDE_BIN" -p "$PROMPT" --output-format text 2>/dev/null)

if [[ -z "$MEETING_NOTE" ]]; then
    echo "Error: claude returned empty output for $FILENAME" >&2
    exit 1
fi

# Extract date and title from the output for the filename
# Look for the Date field in the table
MEETING_DATE=$(echo "$MEETING_NOTE" | sed -n 's/.*| Date | \([0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}\).*/\1/p' | head -1)
if [[ -z "$MEETING_DATE" ]]; then
    # Fallback: use today's date
    MEETING_DATE=$(date +%Y-%m-%d)
fi

# Extract title from first line "# Meeting: ..."
MEETING_TITLE=$(echo "$MEETING_NOTE" | head -1 | sed 's/^# Meeting: //')
# Create slug from title
SLUG=$(echo "$MEETING_TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-//;s/-$//')
if [[ -z "$SLUG" ]]; then
    SLUG="meeting"
fi

# Output filename
OUTPUT_FILE="$MEMORY_DIR/${MEETING_DATE}-${SLUG}.md"

# Avoid overwriting: append a number if file exists
if [[ -f "$OUTPUT_FILE" ]]; then
    COUNTER=2
    while [[ -f "$MEMORY_DIR/${MEETING_DATE}-${SLUG}-${COUNTER}.md" ]]; do
        COUNTER=$((COUNTER + 1))
    done
    OUTPUT_FILE="$MEMORY_DIR/${MEETING_DATE}-${SLUG}-${COUNTER}.md"
fi

# Write the meeting note
echo "$MEETING_NOTE" > "$OUTPUT_FILE"
echo "Saved: $OUTPUT_FILE"

# Update INDEX.md
INDEX_FILE="$MEMORY_DIR/INDEX.md"
if [[ ! -f "$INDEX_FILE" ]]; then
    printf '# Meeting Index\n\n| Date | Title | Attendees | Key Topics |\n|------|-------|-----------|------------|\n' > "$INDEX_FILE"
fi

# Extract attendees from the note
ATTENDEES=$(echo "$MEETING_NOTE" | grep '| Attendees |' | sed 's/.*| Attendees | //;s/ *|.*$//' | head -1)

# Extract projects as key topics
TOPICS=$(echo "$MEETING_NOTE" | grep '| Projects |' | sed 's/.*| Projects | //;s/ *|.*$//' | head -1)

# Append row to index
echo "| $MEETING_DATE | $MEETING_TITLE | ${ATTENDEES:-Unknown} | ${TOPICS:-General} |" >> "$INDEX_FILE"
echo "Updated: $INDEX_FILE"

# Move raw transcript to processed
mv "$TRANSCRIPT_FILE" "$PROCESSED_DIR/"
echo "Moved: $FILENAME -> processed/"

echo "Done."
