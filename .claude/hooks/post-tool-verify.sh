#!/bin/bash
# post-tool-verify.sh - PostToolUse hook
# Purpose: Verify tool operations succeeded, log for quality tracking
# Part of the hook chain: PreToolUse → [Operation] → PostToolUse → Stop

# Get hook data from stdin
HOOK_DATA=$(cat)

# Extract tool info
TOOL_NAME=$(echo "$HOOK_DATA" | jq -r '.tool_name // empty')
TOOL_INPUT=$(echo "$HOOK_DATA" | jq -r '.tool_input // empty')
TOOL_RESPONSE=$(echo "$HOOK_DATA" | jq -r '.tool_response // empty')

# Create state directory if needed
STATE_DIR="${CLAUDE_PROJECT_DIR:-.}/.claude/state"
mkdir -p "$STATE_DIR"

# Log this operation
LOG_FILE="$STATE_DIR/session-operations.log"
echo "$(date -Iseconds) | $TOOL_NAME | ${TOOL_RESPONSE:0:100}" >> "$LOG_FILE"

# Check for file operations that need verification
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" ]]; then
    # Extract file path from tool input
    FILE_PATH=$(echo "$TOOL_INPUT" | jq -r '.file_path // empty')

    if [[ -n "$FILE_PATH" && -f "$FILE_PATH" ]]; then
        # Verify file exists and has content
        if [[ -s "$FILE_PATH" ]]; then
            # Check syntax based on extension
            EXT="${FILE_PATH##*.}"
            SYNTAX_OK="unknown"

            case "$EXT" in
                py)
                    python3 -m py_compile "$FILE_PATH" 2>/dev/null && SYNTAX_OK="valid" || SYNTAX_OK="invalid"
                    ;;
                js|ts)
                    node -c "$FILE_PATH" 2>/dev/null && SYNTAX_OK="valid" || SYNTAX_OK="invalid"
                    ;;
                sh|bash)
                    bash -n "$FILE_PATH" 2>/dev/null && SYNTAX_OK="valid" || SYNTAX_OK="invalid"
                    ;;
                json)
                    jq . "$FILE_PATH" >/dev/null 2>&1 && SYNTAX_OK="valid" || SYNTAX_OK="invalid"
                    ;;
            esac

            # Log verification result
            echo "$(date -Iseconds) | VERIFY | $FILE_PATH | syntax=$SYNTAX_OK" >> "$LOG_FILE"

            # If syntax invalid, we can warn (but not block - PostToolUse is after the fact)
            if [[ "$SYNTAX_OK" == "invalid" ]]; then
                echo "$(date -Iseconds) | WARNING | Syntax error detected in $FILE_PATH" >> "$LOG_FILE"
            fi
        fi
    fi
fi

# Track operation counts for quality metrics
COUNTS_FILE="$STATE_DIR/operation-counts.json"
if [[ -f "$COUNTS_FILE" ]]; then
    COUNTS=$(cat "$COUNTS_FILE")
else
    COUNTS='{"write":0,"edit":0,"bash":0,"read":0,"other":0}'
fi

# Increment count
case "$TOOL_NAME" in
    Write) COUNTS=$(echo "$COUNTS" | jq '.write += 1') ;;
    Edit) COUNTS=$(echo "$COUNTS" | jq '.edit += 1') ;;
    Bash) COUNTS=$(echo "$COUNTS" | jq '.bash += 1') ;;
    Read) COUNTS=$(echo "$COUNTS" | jq '.read += 1') ;;
    *) COUNTS=$(echo "$COUNTS" | jq '.other += 1') ;;
esac

echo "$COUNTS" > "$COUNTS_FILE"

# Output: Allow operation to continue (PostToolUse doesn't block)
# This data is for quality tracking, fed into Stop hook
echo '{"continue": true}'
