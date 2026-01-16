#!/bin/bash
# PermissionRequest Hook - Auto-approve safe patterns
# Based on Boris Cherny's technique: pre-allow known-safe commands
# v2.1.6 feature: PermissionRequest hook for automated approval
# Created: 2026-01-13

# Read JSON input from stdin
input=$(cat)

# Extract tool and details
if command -v jq &> /dev/null; then
    tool_name=$(echo "$input" | jq -r '.tool_name // empty')
    command_str=$(echo "$input" | jq -r '.tool_input.command // empty')
    file_path=$(echo "$input" | jq -r '.tool_input.file_path // empty')
else
    # Fallback extraction
    tool_name=$(echo "$input" | grep -o '"tool_name":"[^"]*"' | cut -d'"' -f4)
    command_str=""
    file_path=""
fi

# Default: deny (require explicit approval)
decision="deny"
reason=""

# ═══════════════════════════════════════════════════════════════════════════
# SAFE BASH PATTERNS (Auto-approve)
# ═══════════════════════════════════════════════════════════════════════════

if [ "$tool_name" = "Bash" ]; then
    # Read-only commands
    if echo "$command_str" | grep -Eq "^(ls|cat|head|tail|wc|grep|find|which|pwd|echo|date|whoami|hostname) "; then
        decision="approve"
        reason="Read-only command"
    fi

    # Git safe commands
    if echo "$command_str" | grep -Eq "^git (status|diff|log|branch|show|blame|stash list)"; then
        decision="approve"
        reason="Safe git read command"
    fi

    # Syntax checkers
    if echo "$command_str" | grep -Eq "^(node -c|python -m py_compile|bash -n|jq \.)"; then
        decision="approve"
        reason="Syntax verification command"
    fi

    # NPM/package managers (read operations)
    if echo "$command_str" | grep -Eq "^(npm (list|view|outdated)|pip (list|show))"; then
        decision="approve"
        reason="Package manager read command"
    fi
fi

# ═══════════════════════════════════════════════════════════════════════════
# SAFE FILE PATTERNS (Auto-approve for project directories)
# ═══════════════════════════════════════════════════════════════════════════

if [ "$tool_name" = "Write" ] || [ "$tool_name" = "Edit" ]; then
    # Project output directories
    if echo "$file_path" | grep -Eq "^.*/outputs/"; then
        decision="approve"
        reason="Output directory - safe to write"
    fi

    # Checkpoints
    if echo "$file_path" | grep -Eq "^.*/checkpoints/"; then
        decision="approve"
        reason="Checkpoint directory - safe to write"
    fi

    # Claude configuration
    if echo "$file_path" | grep -Eq "^.*/.claude/(hooks|skills|commands)/"; then
        decision="approve"
        reason="Claude config directory - managed"
    fi
fi

# ═══════════════════════════════════════════════════════════════════════════
# OUTPUT RESULT
# ═══════════════════════════════════════════════════════════════════════════

if [ "$decision" = "approve" ]; then
    cat << EOF
{
  "decision": "approve",
  "reason": "$reason",
  "metadata": {
    "hookVersion": "v1.0",
    "autoApproved": true
  }
}
EOF
else
    # Don't output anything - let normal permission flow continue
    cat << EOF
{
  "decision": "passthrough",
  "reason": "Requires manual approval",
  "metadata": {
    "hookVersion": "v1.0",
    "autoApproved": false
  }
}
EOF
fi

exit 0
