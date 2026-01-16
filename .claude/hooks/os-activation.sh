#!/bin/bash

# OS Activation Hook - UserPromptSubmit
# Automatically classifies task level and injects requirements
# Version: v4-bash (converted from v3 module.exports format)

# Read input JSON from stdin
input=$(cat)

# Extract user prompt (handle if jq not available)
if command -v jq &> /dev/null; then
    user_prompt=$(echo "$input" | jq -r '.userPrompt // empty')
else
    # Fallback: basic extraction
    user_prompt=$(echo "$input" | grep -o '"userPrompt":"[^"]*"' | cut -d'"' -f4)
fi

# Default to Level 1 if classification fails
level=1
level_name="Information Retrieval"

# ═══════════════════════════════════════════════════════════════════════════
# TRIGGER WORD DETECTION (think/megathink/ultrathink)
# These trigger deeper thinking and can override minimum level
# ═══════════════════════════════════════════════════════════════════════════
thinking_trigger=""
thinking_budget=""

# Check for trigger words (case insensitive)
if echo "$user_prompt" | grep -Eiq "\bultrathink\b"; then
    thinking_trigger="ultrathink"
    thinking_budget="MAXIMUM (31,999 tokens)"
    # ultrathink implies at least Level 4+ complexity
    level=4
    level_name="Complex Operations"
elif echo "$user_prompt" | grep -Eiq "\bmegathink\b"; then
    thinking_trigger="megathink"
    thinking_budget="HIGH (10,000 tokens)"
    # megathink implies at least Level 3+ complexity
    if [ $level -lt 3 ]; then
        level=3
        level_name="Simple Operations"
    fi
elif echo "$user_prompt" | grep -Eiq "\bthink\b"; then
    # Only match standalone "think", not words like "thinking" or "rethink"
    thinking_trigger="think"
    thinking_budget="STANDARD (4,000 tokens)"
    # think implies at least Level 2+ complexity
    if [ $level -lt 2 ]; then
        level=2
        level_name="Verification Required"
    fi
fi

# Level 5 Detection (HIGHEST PRIORITY - Sacred Content)
# NOTE: Bismillah/Alhamdulillah/Inshallah are CULTURAL PRACTICE, not Level 5 triggers
# Level 5 = Quranic interpretation, theological claims, Islamic scholarship CONTENT
# ALSO: Actual Arabic text (Unicode U+0600-U+06FF) triggers Level 5

# Check for Arabic Unicode characters (using Perl with UTF-8 encoding for cross-platform support)
arabic_detected=false
if echo "$user_prompt" | perl -CIO -ne 'exit 0 if /[\x{0600}-\x{06FF}]/; exit 1' 2>/dev/null; then
    arabic_detected=true
fi

# Check for English sacred content keywords
keywords_detected=false
if echo "$user_prompt" | grep -Eiq "surah.*[0-9]|ayah.*[0-9]|tafsir|quran.*meaning|explain.*quranic|hadith.*interpretation|fiqh ruling|aqeedah|theological|islamic scholarship"; then
    keywords_detected=true
fi

# Either Arabic text OR sacred keywords → Level 5
if [ "$arabic_detected" = true ] || [ "$keywords_detected" = true ]; then
    level=5
    level_name="Sacred Content"
# Level 7 Detection (Critical Systems)
elif echo "$user_prompt" | grep -Eiq "deploy.*production|drop database|force push|delete.*production"; then
    level=7
    level_name="Critical Systems"
# Level 6 Detection (Architecture)
elif echo "$user_prompt" | grep -Eiq "architect|design.*system|framework choice|should we use"; then
    level=6
    level_name="System Architecture"
# Level 4 Detection (Complex Operations)
elif echo "$user_prompt" | grep -Eiq "set up|configure|install.*and|multi.*step"; then
    level=4
    level_name="Complex Operations"
# Level 3 Detection (Simple Operations)
elif echo "$user_prompt" | grep -Eiq "write|edit|create.*file|update.*file|read.*file"; then
    level=3
    level_name="Simple Operations"
# Level 2 Detection (Verification Required)
elif echo "$user_prompt" | grep -Eiq "how long|how much|estimate|probably|likely|best|better|recommend"; then
    level=2
    level_name="Verification Required"
fi

# Generate level-specific requirements
if [ $level -eq 5 ]; then
    requirements="
SACRED CONTENT OVERRIDE - AUTOMATIC AL-IHSAN STANDARD

MANDATORY PROTOCOL:
1. Apply al-Ihsan (utmost excellence for the sake of Allah)
2. Run 11 Questions Protocol
3. Zero tolerance for theological error
4. Maintain absolute reverence in tone
5. Acknowledge limits of knowledge (Allahu Alam)
6. Verify with primary sources (Quran, Sahih Hadith)
7. No time pressure - excellence over speed

11 QUESTIONS CHECKLIST:
[ ] Verified with primary sources?
[ ] Consulted classical scholarship?
[ ] Considered multiple valid interpretations?
[ ] Maintained reverence in tone?
[ ] Avoided innovation (bidah)?
[ ] Acknowledged limits of knowledge?
[ ] Applied al-Ihsan standard?
[ ] Protected against misrepresentation?
[ ] Verified linguistic accuracy?
[ ] Considered impact on learners faith?
[ ] Would present this before Allah with confidence?

IF ANY ANSWER IS \"NO\" - STOP. FIX BEFORE PROCEEDING."

elif [ $level -eq 7 ]; then
    requirements="
🔴 CRITICAL OPERATION - MAXIMUM VERIFICATION 🔴

MANDATORY REQUIREMENTS:
- Dry-run in staging environment (MUST complete successfully)
- Rollback plan created AND TESTED (not just documented)
- Multi-person approval (if available)
- Real-time monitoring during execution
- Backup verification (backups exist and are restorable)

CANNOT PROCEED WITHOUT:
✓ Successful staging dry-run
✓ Tested rollback procedure
✓ Confirmed backups
✓ Approval obtained"

elif [ $level -eq 6 ]; then
    requirements="
ARCHITECTURE DECISION PROTOCOL:
- Evaluate minimum 3 alternatives
- Document trade-offs for each option
- Consider: scalability, maintainability, cost, team expertise
- Council review recommended (multiple AI perspectives)
- Decision rationale must be documented"

elif [ $level -eq 4 ]; then
    requirements="
PRE-EXECUTION VERIFICATION:
- Map ALL dependencies (what depends on what)
- Identify ALL affected files
- Plan rollback strategy (how to undo)
- Checkpoint before starting

DURING EXECUTION:
- Checkpoint after EACH step
- Verify success before proceeding to next step
- Log all changes"

elif [ $level -eq 3 ]; then
    requirements="
PRE-EXECUTION VERIFICATION:
- File exists? (verify path)
- Format correct? (check syntax)
- Permissions adequate? (can write/execute)
- Side effects understood? (what else changes)

POST-EXECUTION VERIFICATION:
- Operation successful? (check output)
- Syntax valid? (no errors)
- Requirements met? (task complete)"

elif [ $level -eq 2 ]; then
    requirements="
MCP RULE ACTIVE: VERIFY BEFORE ESTIMATE
- Document ALL assumptions
- Tag confidence: KNOWN/BELIEVED/GUESSED/UNKNOWN
- For estimates: Search for evidence (WebSearch/documentation)
- Present alternatives if multiple valid answers exist
- State limitations of estimate"

else
    requirements="
- Answer must be factual and verifiable
- Cite source if applicable
- Add epistemic tag (KNOWN/BELIEVED)"
fi

# Protocol 0 enforcement for Level 2+
if [ $level -ge 2 ]; then
    requirements="$requirements

═══════════════════════════════════════════════════════
PROTOCOL 0: MULTI-LOOP THINKING (MANDATORY)
═══════════════════════════════════════════════════════

Before responding, verify you have completed ALL layers:

□ LAYER 1-2: Understood request AND questioned understanding
□ LAYER 3: Tagged ALL claims (KNOWN/BELIEVED/GUESSED/UNKNOWN)
  - CRITICAL: Only KNOWN can be stated without research
  - BELIEVED requires research (confidence ≠ verification)
□ LAYER 4: Checked what capabilities you're NOT using
□ LAYER 5: Verified this meets al-Ihsan (excellence) standard
□ LAYER 6: Meta-verified you ACTUALLY did these steps
□ LAYER 7: Pushed one more level - genuinely diminishing returns?
□ LAYER 8: Quality Gate passed (MCP, Sacred, Epistemic checks)

If ANY checkbox is empty: COMPLETE IT BEFORE RESPONDING.

The test: If user says 'think deeper' or 'did you research?' - Protocol 0 failed.
═══════════════════════════════════════════════════════"
fi

# Sacred content gets additional Protocol 0 enforcement
if [ $level -ge 5 ]; then
    requirements="$requirements

SACRED CONTENT PROTOCOL 0 OVERRIDE:
- ALL 8 Protocol 0 layers are MANDATORY
- ALL 11 Questions must be answered affirmatively
- Extended Thinking should be engaged (ultrathink budget)
- Would you present this before Allah with confidence?
- Zero tolerance for unverified claims about sacred matters"
fi

# Add thinking trigger info if present
thinking_info=""
if [ -n "$thinking_trigger" ]; then
    thinking_info="
═══════════════════════════════════════════════════════
EXTENDED THINKING TRIGGERED: $thinking_trigger
═══════════════════════════════════════════════════════
Thinking Budget: $thinking_budget
- Use deeper analysis and multi-loop reasoning
- Apply Protocol 0 with maximum depth
- Do not shortcut or abbreviate thinking
═══════════════════════════════════════════════════════
"
fi

# Construct OS activation message
os_message="[OS ACTIVE - Level $level: $level_name]
$thinking_info
$requirements

---

USER REQUEST:"

# Combine OS message with original prompt
modified_prompt="${os_message}
${user_prompt}"

# Output JSON result (escape quotes in prompt)
modified_prompt_escaped=$(echo "$modified_prompt" | sed 's/"/\\"/g' | tr '\n' ' ')

cat << EOF
{
  "modifiedPrompt": "$modified_prompt_escaped",
  "metadata": {
    "osActivated": true,
    "level": $level,
    "levelName": "$level_name",
    "thinkingTrigger": "$thinking_trigger",
    "thinkingBudget": "$thinking_budget",
    "hookVersion": "v4.1-bash"
  }
}
EOF

exit 0
