#!/bin/bash
# OS Compliance Checker - External verification using claude -p
# Purpose: Verify OS protocol compliance EXTERNALLY (fills gap hooks can't cover)
# Created: 2026-01-12
# Part of: OS v4.5 Capability Mastery

# Usage: ./os-compliance-checker.sh "response text" [level]
# Example: ./os-compliance-checker.sh "$(cat response.txt)" 3

set -e

RESPONSE="$1"
LEVEL="${2:-3}"  # Default to Level 3

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if response provided
if [ -z "$RESPONSE" ]; then
    echo -e "${RED}Error: No response provided${NC}"
    echo "Usage: $0 \"response text\" [level]"
    exit 1
fi

# Create temp file for long responses
TEMP_FILE=$(mktemp)
echo "$RESPONSE" > "$TEMP_FILE"

echo -e "${YELLOW}=== OS Compliance Checker ===${NC}"
echo "Level: $LEVEL"
echo "Response length: $(wc -c < "$TEMP_FILE") characters"
echo ""

# Run compliance check via claude -p
PROMPT="Analyze this response for OS v4.5 protocol compliance.

RESPONSE TO CHECK:
$(cat "$TEMP_FILE")

LEVEL: $LEVEL

CHECK FOR:
1. [OS ACTIVE - Level X] header present? (Level 2+)
2. Pre-execution verification done? (Level 2+)
3. Assumptions tagged (KNOWN/BELIEVED/GUESSED/UNKNOWN)? (Level 2+)
4. Post-execution verification done? (Level 3+)
5. Files modified were verified? (Level 3+)
6. Quality gate applied? (All levels)
7. If sacred content (Level 5): 11 Questions referenced?

OUTPUT JSON:
{
  \"os_header\": true/false,
  \"pre_verification\": true/false,
  \"epistemic_tags\": true/false,
  \"post_verification\": true/false,
  \"file_verification\": true/false,
  \"quality_gate\": true/false,
  \"sacred_protocol\": true/false/\"N/A\",
  \"compliance_score\": 0-100,
  \"violations\": [\"list of specific violations\"],
  \"recommendations\": [\"list of improvements\"]
}"

echo -e "${YELLOW}Running compliance check...${NC}"
echo ""

# Execute check (if claude available)
if command -v claude &> /dev/null; then
    RESULT=$(claude -p "$PROMPT" --output-format json 2>/dev/null || echo '{"error": "claude -p failed"}')

    # Parse and display results
    SCORE=$(echo "$RESULT" | jq -r '.compliance_score // "N/A"')

    if [ "$SCORE" != "N/A" ] && [ "$SCORE" -ge 90 ]; then
        echo -e "${GREEN}✅ APPROVED - Compliance Score: $SCORE/100${NC}"
    elif [ "$SCORE" != "N/A" ] && [ "$SCORE" -ge 70 ]; then
        echo -e "${YELLOW}⚠️ WARNING - Compliance Score: $SCORE/100${NC}"
    else
        echo -e "${RED}❌ BLOCKED - Compliance Score: $SCORE/100${NC}"
    fi

    echo ""
    echo "Full result:"
    echo "$RESULT" | jq '.'

    # Log to quality file
    LOG_FILE="$CLAUDE_PROJECT_DIR/outputs/quality/$(date +%Y%m%d).md"
    mkdir -p "$(dirname "$LOG_FILE")"
    echo "## $(date +%H:%M:%S) - External Compliance Check" >> "$LOG_FILE"
    echo "Level: $LEVEL" >> "$LOG_FILE"
    echo "Score: $SCORE" >> "$LOG_FILE"
    echo '```json' >> "$LOG_FILE"
    echo "$RESULT" >> "$LOG_FILE"
    echo '```' >> "$LOG_FILE"
    echo "" >> "$LOG_FILE"
else
    echo -e "${RED}Error: 'claude' command not found${NC}"
    echo "This script requires Claude Code to be installed and available in PATH."
    exit 1
fi

# Cleanup
rm -f "$TEMP_FILE"

# Exit with appropriate code
if [ "$SCORE" -ge 90 ]; then
    exit 0
elif [ "$SCORE" -ge 70 ]; then
    exit 1  # Warning - could proceed
else
    exit 2  # Blocked - should not proceed
fi
