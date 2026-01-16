#!/bin/bash
# Learning SessionStart Hook - Applies patterns from previous sessions
# Part of Cross-Session Learning System
# Created: 2026-01-13

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(cd "$SCRIPT_DIR/../.." && pwd)}"
LEARNING_DIR="$PROJECT_DIR/outputs/learning"

# Build context from recent learning logs
CONTEXT=""

# Check if learning directory exists
if [ -d "$LEARNING_DIR" ]; then
    # Get patterns from recent session logs (last 5 sessions)
    RECENT_PATTERNS=""

    for log_file in $(ls -t "$LEARNING_DIR"/session-*.md 2>/dev/null | head -5); do
        if [ -f "$log_file" ]; then
            # Extract only behavioral patterns (exclude stats like "Lines:" and "Size:")
            PATTERNS=$(grep -A 10 "## Patterns Detected" "$log_file" 2>/dev/null | grep "^-" | grep -v "Lines:" | grep -v "Size:" | grep -v "No correction" | head -5)
            if [ -n "$PATTERNS" ]; then
                RECENT_PATTERNS="${RECENT_PATTERNS}${PATTERNS}
"
            fi
        fi
    done

    # Remove duplicates and build unique patterns
    UNIQUE_PATTERNS=$(echo "$RECENT_PATTERNS" | sort -u | grep -v "^$")

    if [ -n "$UNIQUE_PATTERNS" ]; then
        CONTEXT="[CROSS-SESSION LEARNING ACTIVE]

Patterns detected from recent sessions that you should AVOID repeating:

$UNIQUE_PATTERNS

Apply the Operating System protocols to prevent these patterns.
If you notice yourself falling into any of these patterns, STOP and correct course.

---"
    fi
fi

# Check for broken patterns file
BROKEN_PATTERNS_FILE="$LEARNING_DIR/patterns-broken-*.md"
if ls $BROKEN_PATTERNS_FILE 1>/dev/null 2>&1; then
    LATEST_BROKEN=$(ls -t $BROKEN_PATTERNS_FILE | head -1)
    if [ -f "$LATEST_BROKEN" ]; then
        BROKEN=$(head -30 "$LATEST_BROKEN" 2>/dev/null)
        if [ -n "$BROKEN" ]; then
            CONTEXT="${CONTEXT}

[PATTERNS BROKEN - MAINTAIN THESE IMPROVEMENTS]

$(echo "$BROKEN" | head -20)

---"
        fi
    fi
fi

# If we have context to inject, output proper JSON
if [ -n "$CONTEXT" ]; then
    # Escape the context for JSON using jq if available, else basic escaping
    if command -v jq &> /dev/null; then
        ESCAPED_CONTEXT=$(echo "$CONTEXT" | jq -Rs .)
        # jq outputs with quotes, so we use it directly
        echo "{\"hookSpecificOutput\":{\"hookEventName\":\"SessionStart\",\"additionalContext\":$ESCAPED_CONTEXT}}"
    else
        # Basic escaping: replace newlines with \n and quotes with \"
        ESCAPED_CONTEXT=$(echo "$CONTEXT" | awk '{gsub(/"/, "\\\""); printf "%s\\n", $0}' | sed 's/\\n$//')
        echo "{\"hookSpecificOutput\":{\"hookEventName\":\"SessionStart\",\"additionalContext\":\"$ESCAPED_CONTEXT\"}}"
    fi
else
    # No learning patterns to inject
    echo '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":""}}'
fi

exit 0
