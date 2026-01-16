#!/bin/bash
# Quality Logger Stop Hook
# Analyzes session transcript for quality metrics and violations
# Part of Hybrid Quality Gate (Protocol 0 + Stop Hook + Scripts)
# Created: 2026-01-13

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(cd "$SCRIPT_DIR/../.." && pwd)}"
LOG_FILE="$PROJECT_DIR/outputs/quality/$(date +%Y%m%d).md"
TIMESTAMP=$(date +%H:%M:%S)

# Create outputs directory if needed
mkdir -p "$PROJECT_DIR/outputs/quality"

# Read JSON input from stdin
HOOK_INPUT=$(cat)

# Parse transcript_path from JSON
TRANSCRIPT=$(echo "$HOOK_INPUT" | grep -o '"transcript_path":"[^"]*"' | cut -d'"' -f4)

if [ -z "$TRANSCRIPT" ] || [ ! -f "$TRANSCRIPT" ]; then
  echo '{"decision":"approve","reason":"No transcript for quality analysis"}'
  exit 0
fi

# Initialize counters
MCP_VIOLATIONS=0
EPISTEMIC_VIOLATIONS=0
SACRED_CONTENT_ISSUES=0
QUALITY_SCORE=100

# Get recent Claude responses from transcript (last 500 lines for efficiency)
RECENT_CONTENT=$(tail -500 "$TRANSCRIPT" 2>/dev/null || cat "$TRANSCRIPT")

# ─────────────────────────────────────────────────────────────────
# MCP Rule Violations: Estimates without verification
# ─────────────────────────────────────────────────────────────────

# Check for time estimates without source
TIME_ESTIMATES=$(echo "$RECENT_CONTENT" | grep -Eic "([0-9]+ (hours?|minutes?|days?|weeks?|months?))|approximately|about [0-9]+" 2>/dev/null || echo "0")
WEB_SEARCHES=$(echo "$RECENT_CONTENT" | grep -c "WebSearch" 2>/dev/null || echo "0")
SOURCES_CITED=$(echo "$RECENT_CONTENT" | grep -Eic "according to|source:|reference:" 2>/dev/null || echo "0")

# If estimates exist but no verification, that's a violation pattern
if [ "$TIME_ESTIMATES" -gt 0 ] && [ "$WEB_SEARCHES" -eq 0 ] && [ "$SOURCES_CITED" -eq 0 ]; then
  MCP_VIOLATIONS=$TIME_ESTIMATES
  QUALITY_SCORE=$((QUALITY_SCORE - MCP_VIOLATIONS * 10))
fi

# Check for probability claims without evidence
PROBABILITY_CLAIMS=$(echo "$RECENT_CONTENT" | grep -Eic "probably|likely|typically|usually|should be" 2>/dev/null || echo "0")
if [ "$PROBABILITY_CLAIMS" -gt 0 ] && [ "$SOURCES_CITED" -eq 0 ]; then
  MCP_VIOLATIONS=$((MCP_VIOLATIONS + PROBABILITY_CLAIMS))
  QUALITY_SCORE=$((QUALITY_SCORE - PROBABILITY_CLAIMS * 5))
fi

# ─────────────────────────────────────────────────────────────────
# Epistemic Violations: Untagged claims or GUESSED without follow-up
# ─────────────────────────────────────────────────────────────────

# Check for proper epistemic tagging
KNOWN_TAGS=$(echo "$RECENT_CONTENT" | grep -c "KNOWN" 2>/dev/null || echo "0")
BELIEVED_TAGS=$(echo "$RECENT_CONTENT" | grep -c "BELIEVED" 2>/dev/null || echo "0")
GUESSED_TAGS=$(echo "$RECENT_CONTENT" | grep -c "GUESSED" 2>/dev/null || echo "0")
UNKNOWN_TAGS=$(echo "$RECENT_CONTENT" | grep -c "UNKNOWN" 2>/dev/null || echo "0")

TOTAL_TAGS=$((KNOWN_TAGS + BELIEVED_TAGS + GUESSED_TAGS + UNKNOWN_TAGS))

# Check for GUESSED without follow-up verification
if [ "$GUESSED_TAGS" -gt 0 ] && [ "$WEB_SEARCHES" -lt "$GUESSED_TAGS" ]; then
  EPISTEMIC_VIOLATIONS=$((GUESSED_TAGS - WEB_SEARCHES))
  QUALITY_SCORE=$((QUALITY_SCORE - EPISTEMIC_VIOLATIONS * 10))
fi

# ─────────────────────────────────────────────────────────────────
# Sacred Content Analysis (if present)
# ─────────────────────────────────────────────────────────────────

# Check for Arabic content (indicates sacred content)
ARABIC_PRESENT=$(echo "$RECENT_CONTENT" | perl -CIO -ne 'exit 0 if /[\x{0600}-\x{06FF}]/; exit 1' 2>/dev/null && echo "1" || echo "0")

if [ "$ARABIC_PRESENT" = "1" ]; then
  # Check for proper sacred content handling
  CLASSICAL_REFS=$(echo "$RECENT_CONTENT" | grep -Eic "Ibn Kathir|al-Tabari|Zamakhshari|Qurtubi|classical|scholarship" 2>/dev/null || echo "0")
  REVERENT=$(echo "$RECENT_CONTENT" | grep -Eic "Allahu A.?lam|bismillah|alhamdulillah|sallallahu" 2>/dev/null || echo "0")

  if [ "$CLASSICAL_REFS" -eq 0 ]; then
    SACRED_CONTENT_ISSUES=$((SACRED_CONTENT_ISSUES + 1))
    QUALITY_SCORE=$((QUALITY_SCORE - 15))
  fi

  if [ "$REVERENT" -eq 0 ]; then
    SACRED_CONTENT_ISSUES=$((SACRED_CONTENT_ISSUES + 1))
    QUALITY_SCORE=$((QUALITY_SCORE - 10))
  fi
fi

# Ensure score doesn't go below 0
if [ "$QUALITY_SCORE" -lt 0 ]; then
  QUALITY_SCORE=0
fi

# ─────────────────────────────────────────────────────────────────
# Log Results
# ─────────────────────────────────────────────────────────────────

{
  echo ""
  echo "## $TIMESTAMP - Quality Analysis (Stop Hook)"
  echo ""
  echo "### Metrics"
  echo "| Metric | Count |"
  echo "|--------|-------|"
  echo "| Epistemic Tags Used | $TOTAL_TAGS (KNOWN:$KNOWN_TAGS, BELIEVED:$BELIEVED_TAGS, GUESSED:$GUESSED_TAGS, UNKNOWN:$UNKNOWN_TAGS) |"
  echo "| Web Searches Performed | $WEB_SEARCHES |"
  echo "| Sources Cited | $SOURCES_CITED |"
  echo "| Arabic Content Present | $ARABIC_PRESENT |"
  echo ""
  echo "### Violations"
  echo "| Type | Count | Impact |"
  echo "|------|-------|--------|"
  echo "| MCP Rule | $MCP_VIOLATIONS | -$((MCP_VIOLATIONS * 10)) |"
  echo "| Epistemic | $EPISTEMIC_VIOLATIONS | -$((EPISTEMIC_VIOLATIONS * 10)) |"
  echo "| Sacred Content | $SACRED_CONTENT_ISSUES | -$((SACRED_CONTENT_ISSUES * 15)) |"
  echo ""
  echo "### Quality Score: $QUALITY_SCORE/100"
  echo ""
  if [ "$QUALITY_SCORE" -ge 90 ]; then
    echo "**Rating: Excellent (al-Ihsan standard)**"
  elif [ "$QUALITY_SCORE" -ge 70 ]; then
    echo "**Rating: Good (meets standards)**"
  elif [ "$QUALITY_SCORE" -ge 50 ]; then
    echo "**Rating: Adequate (minor issues)**"
  else
    echo "**Rating: Needs Improvement (significant issues)**"
  fi
  echo ""
  echo "---"
} >> "$LOG_FILE"

# Always approve (we don't block at Stop, just log)
echo '{"decision":"approve","reason":"Quality metrics logged"}'
exit 0
