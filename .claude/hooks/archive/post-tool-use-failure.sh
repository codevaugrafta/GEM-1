#!/bin/bash

# PostToolUseFailure Hook - Creative Discovery Test
# Tests if PostToolUseFailure hooks execute in Claude Code 2.1.5
# This hook should fire when tools FAIL (different trigger than PostToolUse)

LOG_FILE="$HOME/Documents/LisanGroup/outputs/os-development/POST-TOOL-USE-FAILURE-WORKED.txt"

echo "=== POST-TOOL-USE-FAILURE HOOK EXECUTED ===" >> "$LOG_FILE"
echo "Date: $(date)" >> "$LOG_FILE"
echo "Tool that failed: ${TOOL_NAME:-unknown}" >> "$LOG_FILE"
echo "Error: ${ERROR_MESSAGE:-no error message}" >> "$LOG_FILE"
echo "This proves PostToolUseFailure hooks work!" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# Return success
echo '{"exitCode": 0, "message": "✅ PostToolUseFailure hook executed"}'
