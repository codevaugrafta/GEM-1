#!/bin/bash

# Simple PostToolUse Test - Just logs to file
# If this executes, we know PostToolUse triggers are working

LOG_FILE="$HOME/Documents/LisanGroup/outputs/os-development/POSTTOOLUSE-WORKED.txt"

echo "=== PostToolUse Hook Executed ===" >> "$LOG_FILE"
echo "Date: $(date)" >> "$LOG_FILE"
echo "Tool: $(cat | jq -r '.tool // "unknown"')" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# Return success
echo '{"exitCode": 0, "message": "PostToolUse test executed"}'
