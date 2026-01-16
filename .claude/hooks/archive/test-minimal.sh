#!/bin/bash

# Minimal test hook - if this fires, hooks are working
# Input: JSON from stdin with userPrompt field
# Output: JSON with modifiedPrompt and metadata

# Read input
input=$(cat)

# Extract prompt (if jq available, else pass through)
if command -v jq &> /dev/null; then
    user_prompt=$(echo "$input" | jq -r '.userPrompt // empty')
else
    user_prompt=""
fi

# Add test marker to prompt
modified_prompt="[TEST HOOK FIRED] ${user_prompt}"

# Output JSON result
cat << EOF
{
  "modifiedPrompt": "${modified_prompt}",
  "metadata": {
    "testHookFired": true,
    "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
  }
}
EOF

exit 0
