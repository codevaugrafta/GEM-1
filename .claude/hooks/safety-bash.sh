#!/bin/bash

# Safety Hook - PreToolUse for Bash operations
# Validates bash commands before execution
# Blocks dangerous operations

# Read input JSON
input=$(cat)

# Extract command
if command -v jq &> /dev/null; then
    command_str=$(echo "$input" | jq -r '.tool_input.command // empty')
else
    command_str=""
fi

# Safety checks for Bash operations

# Check 1: Block dangerous commands
if echo "$command_str" | grep -Eq "(rm\s+-rf\s+/|format|mkfs|dd\s+if=.*of=/dev|>\s*/dev/(sda|hda)|:(){ :|:& };:)"; then
    cat << EOF
{
  "allow": false,
  "message": "🔴 SAFETY BLOCK: Dangerous command detected. Will not execute: ${command_str:0:100}",
  "metadata": {"safetyCheck": "failed", "reason": "dangerous_command"}
}
EOF
    exit 2
fi

# Check 2: Warn on destructive git operations
if echo "$command_str" | grep -Eq "(git\s+push.*--force|git\s+reset.*--hard|git\s+clean.*-fd)"; then
    cat << EOF
{
  "allow": true,
  "message": "⚠️  WARNING: Potentially destructive git operation: ${command_str:0:100}. Proceeding with caution.",
  "metadata": {"safetyCheck": "warning", "reason": "destructive_git"}
}
EOF
    exit 0
fi

# Check 3: Warn on permission changes
if echo "$command_str" | grep -Eq "(chmod|chown|chgrp)"; then
    cat << EOF
{
  "allow": true,
  "message": "⚠️  INFO: Permission modification command: ${command_str:0:100}",
  "metadata": {"safetyCheck": "info", "reason": "permission_change"}
}
EOF
    exit 0
fi

# All checks passed
cat << EOF
{
  "allow": true,
  "message": "Safety check passed for bash command",
  "metadata": {"safetyCheck": "passed"}
}
EOF

exit 0
