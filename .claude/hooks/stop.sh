#!/bin/bash
# Stop Hook - Syntax Verification & Quality Control
# Fixed: Now reads from stdin JSON (correct Claude Code hook input format)
# Updated: 2026-01-13

# Prevents infinite loops
if [ "$CLAUDE_STOP_HOOK_ACTIVE" = "true" ]; then
  echo '{"decision":"approve","reason":"Hook already ran"}'
  exit 0
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(cd "$SCRIPT_DIR/../.." && pwd)}"
LOG_FILE="$PROJECT_DIR/outputs/quality/$(date +%Y%m%d).md"

# Create outputs directory if needed
mkdir -p "$PROJECT_DIR/outputs/quality"

# Read JSON input from stdin
HOOK_INPUT=$(cat)

# Parse transcript_path from JSON
TRANSCRIPT=$(echo "$HOOK_INPUT" | grep -o '"transcript_path":"[^"]*"' | cut -d'"' -f4)

if [ -z "$TRANSCRIPT" ] || [ ! -f "$TRANSCRIPT" ]; then
  echo '{"decision":"approve","reason":"No transcript available"}'
  exit 0
fi

# Extract tools used (look at recent entries)
TOOLS_USED=$(tail -50 "$TRANSCRIPT" | grep -o '"tool":"[^"]*"' | cut -d'"' -f4 | sort -u 2>/dev/null)

# Check if Write or Edit was used
if echo "$TOOLS_USED" | grep -qE "Write|Edit"; then

  # Extract modified files from transcript
  MODIFIED_FILES=$(tail -100 "$TRANSCRIPT" | grep -o '"file_path":"[^"]*"' | cut -d'"' -f4 | sort -u 2>/dev/null)

  ERRORS_FOUND=0
  ERROR_DETAILS=""
  FILES_CHECKED=0

  # Verify syntax of each modified file
  for file in $MODIFIED_FILES; do
    if [ -f "$file" ]; then
      FILES_CHECKED=$((FILES_CHECKED + 1))
      case "$file" in
        *.js|*.ts|*.jsx|*.tsx)
          if ! node -c "$file" 2>/dev/null; then
            ERRORS_FOUND=$((ERRORS_FOUND + 1))
            ERROR_DETAILS="${ERROR_DETAILS}\n- Syntax error in $file"
          fi
          ;;
        *.py)
          if ! python3 -m py_compile "$file" 2>/dev/null; then
            ERRORS_FOUND=$((ERRORS_FOUND + 1))
            ERROR_DETAILS="${ERROR_DETAILS}\n- Syntax error in $file"
          fi
          ;;
        *.sh)
          if ! bash -n "$file" 2>/dev/null; then
            ERRORS_FOUND=$((ERRORS_FOUND + 1))
            ERROR_DETAILS="${ERROR_DETAILS}\n- Syntax error in $file"
          fi
          ;;
      esac
    fi
  done

  # Log verification results
  {
    echo "## $(date +%H:%M:%S) - Stop Hook Verification"
    echo "- Files checked: $FILES_CHECKED"
    echo "- Syntax errors: $ERRORS_FOUND"
    if [ $ERRORS_FOUND -gt 0 ]; then
      echo -e "$ERROR_DETAILS"
    fi
    echo ""
  } >> "$LOG_FILE"

  # If errors found, block and request fix
  if [ $ERRORS_FOUND -gt 0 ]; then
    echo '{"decision":"block","reason":"Syntax errors found. Please fix before continuing."}'
    exit 0
  fi
else
  # No Write/Edit, just log that hook ran
  {
    echo "## $(date +%H:%M:%S) - Stop Hook (no file changes)"
    echo ""
  } >> "$LOG_FILE"
fi

# All checks passed
echo '{"decision":"approve","reason":"Verification passed"}'
