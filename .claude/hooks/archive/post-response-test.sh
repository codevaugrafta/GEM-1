#!/bin/bash

# PostResponse Hook Test - Simple verification
# Tests if PostResponse hooks execute in Claude Code 2.1.5

LOG_FILE="$HOME/Documents/LisanGroup/outputs/os-development/POST-RESPONSE-HOOK-WORKED.txt"

echo "=== POST-RESPONSE HOOK EXECUTED ===" >> "$LOG_FILE"
echo "Date: $(date)" >> "$LOG_FILE"
echo "This proves PostResponse hooks work in 2.1.5" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# Return success
echo '{"exitCode": 0, "message": "✅ PostResponse hook test successful"}'
