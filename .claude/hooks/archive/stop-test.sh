#!/bin/bash

# Stop Hook Test - Simple verification
# Tests if Stop hooks execute in Claude Code 2.1.5

LOG_FILE="$HOME/Documents/LisanGroup/outputs/os-development/STOP-HOOK-WORKED.txt"

echo "=== STOP HOOK EXECUTED ===" >> "$LOG_FILE"
echo "Date: $(date)" >> "$LOG_FILE"
echo "This proves Stop hooks work in 2.1.5" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# Return success
echo '{"exitCode": 0, "message": "✅ Stop hook test successful"}'
