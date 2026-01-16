#!/bin/bash

# Safety Hook - PreToolUse for Write/Edit operations
# Verifies file operations before execution
# Blocks if safety checks fail

# Read input JSON
input=$(cat)

# Extract tool name and file path
if command -v jq &> /dev/null; then
    tool_name=$(echo "$input" | jq -r '.tool_name // empty')
    file_path=$(echo "$input" | jq -r '.tool_input.file_path // empty')
else
    tool_name="unknown"
    file_path=""
fi

# Safety checks for Write/Edit operations
if [ "$tool_name" = "Write" ] || [ "$tool_name" = "Edit" ]; then

    # Check 1: File path must not be empty
    if [ -z "$file_path" ]; then
        cat << EOF
{
  "allow": false,
  "message": "SAFETY BLOCK: File path is empty. Cannot proceed with ${tool_name} operation.",
  "metadata": {"safetyCheck": "failed", "reason": "empty_path"}
}
EOF
        exit 2
    fi

    # Check 2: Must not write to system directories
    if echo "$file_path" | grep -Eq "^/(bin|sbin|usr|etc|System|Library)"; then
        cat << EOF
{
  "allow": false,
  "message": "SAFETY BLOCK: Cannot modify system directories. Path: ${file_path}",
  "metadata": {"safetyCheck": "failed", "reason": "system_directory"}
}
EOF
        exit 2
    fi

    # Check 3: Warn if writing to critical project files
    if echo "$file_path" | grep -Eq "(package\.json|\.git/config|\.claude/settings\.json)$"; then
        cat << EOF
{
  "allow": true,
  "message": "⚠️  WARNING: Modifying critical file: ${file_path}. Proceeding with caution.",
  "metadata": {"safetyCheck": "warning", "reason": "critical_file"}
}
EOF
        exit 0
    fi

fi

# All checks passed
cat << EOF
{
  "allow": true,
  "message": "Safety check passed for ${tool_name} operation",
  "metadata": {"safetyCheck": "passed"}
}
EOF

exit 0
