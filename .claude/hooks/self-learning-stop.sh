#!/bin/bash
# Self-Learning Stop Hook - Logs session patterns for cross-session learning
# Fixed: Now reads from stdin JSON (correct Claude Code hook input format)
# Updated: 2026-01-13

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(cd "$SCRIPT_DIR/../.." && pwd)}"

# Read JSON input from stdin
HOOK_INPUT=$(cat)

# Parse transcript_path from JSON
TRANSCRIPT_PATH=$(echo "$HOOK_INPUT" | grep -o '"transcript_path":"[^"]*"' | cut -d'"' -f4)

# Output file
LEARNING_LOG="$PROJECT_DIR/outputs/learning/session-$(date +%Y%m%d-%H%M%S).md"

# Ensure output directory exists
mkdir -p "$(dirname "$LEARNING_LOG")"

# Log session info
{
    echo "# Session Learning Extract - $(date)"
    echo ""
    echo "## Session End: $(date)"
    echo ""
} > "$LEARNING_LOG"

# Main logic
if [ -z "$TRANSCRIPT_PATH" ] || [ ! -f "$TRANSCRIPT_PATH" ]; then
    echo "## Status" >> "$LEARNING_LOG"
    echo "- Transcript path not provided or file not found" >> "$LEARNING_LOG"
    echo "- Path received: $TRANSCRIPT_PATH" >> "$LEARNING_LOG"
else
    # Read transcript content
    TRANSCRIPT=$(cat "$TRANSCRIPT_PATH")

    echo "## Patterns Detected" >> "$LEARNING_LOG"

    # Pattern detection
    PATTERNS_FOUND=""

    if echo "$TRANSCRIPT" | grep -qi "misunderstood\|that's wrong\|not what I meant"; then
        PATTERNS_FOUND="${PATTERNS_FOUND}- User correction: Possible misunderstanding\n"
    fi

    if echo "$TRANSCRIPT" | grep -qi "did you actually\|did you implement\|did you test"; then
        PATTERNS_FOUND="${PATTERNS_FOUND}- Implementation check: User asked for verification\n"
    fi

    if echo "$TRANSCRIPT" | grep -qi "use the operating system\|apply the os"; then
        PATTERNS_FOUND="${PATTERNS_FOUND}- OS reminder: Not applying protocols automatically\n"
    fi

    if echo "$TRANSCRIPT" | grep -qi "stop planning\|just do it\|execute"; then
        PATTERNS_FOUND="${PATTERNS_FOUND}- Execution prompt: Planning instead of doing\n"
    fi

    if [ -n "$PATTERNS_FOUND" ]; then
        echo -e "$PATTERNS_FOUND" >> "$LEARNING_LOG"
    else
        echo "- No correction patterns detected this session" >> "$LEARNING_LOG"
    fi

    echo "" >> "$LEARNING_LOG"
    echo "## Transcript Stats" >> "$LEARNING_LOG"
    echo "- Lines: $(wc -l < "$TRANSCRIPT_PATH")" >> "$LEARNING_LOG"
    echo "- Size: $(wc -c < "$TRANSCRIPT_PATH") bytes" >> "$LEARNING_LOG"
fi

echo "---" >> "$LEARNING_LOG"
echo "**Log location:** $LEARNING_LOG" >> "$LEARNING_LOG"

# Always approve (learning hook, not blocking)
echo '{"decision":"approve","reason":"Session learning logged"}'
