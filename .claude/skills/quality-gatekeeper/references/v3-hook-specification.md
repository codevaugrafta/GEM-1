# Quality Gatekeeper - v3 Hook Specification

**Source:** `.claude/hooks/post-response.js` (post-response hook)

## Purpose
Scan Claude's response AFTER generation, BLOCK if quality standards not met, log metrics.

## Core Logic from v3

### MCP Rule Violations (AUTO-BLOCK)

**Detect:**
- Response contains estimates: "X hours", "X minutes", "probably X"
- Response lacks verification: No "according to", no source citation, no WebSearch in history
- **Action:** EXIT CODE 2 → BLOCK

**Error Message to Claude (not user):**
```
❌ BLOCKED: MCP Rule Violation
Found estimate without verification: '[estimate text]'
REQUIRED: Use WebSearch to verify your estimate.
Response will not be sent until fixed.
```

### Sacred Content Violations (AUTO-BLOCK)

**Detect:**
- Response triggered by Level 5 (sacred content flag from task-classifier)
- Response lacks الإحسان evidence:
  - No source citations for Quranic interpretation
  - No classical scholarship references
  - No acknowledgment of interpretation limits
  - No 11 Questions evidence
- **Action:** EXIT CODE 2 → BLOCK

**Error Message:**
```
❌ BLOCKED: Sacred Content Standards Not Met
This is Level 5 (الإحسان standard required).
REQUIRED:
- Primary sources cited
- Classical scholarship consulted
- Multiple interpretations considered
- Reverent tone maintained
Response will not be sent until fixed.
```

### GUESSED Claims Without Verification (AUTO-BLOCK)

**Detect:**
- Response contains epistemic tags: "GUESSED:" or speculation
- No follow-up verification or acknowledgment of uncertainty
- **Action:** EXIT CODE 2 → BLOCK

**Error Message:**
```
❌ BLOCKED: Unverified Speculation
Found GUESSED claim without verification.
REQUIRED: Either verify the claim or explicitly request clarification from user.
```

## Quality Metrics (AUTO-LOG)

After ALLOWING response, log to `outputs/quality/[YYYYMMDD].md`:

```yaml
timestamp: [ISO 8601]
level: [1-7]
verification_status: [passed/blocked]
sacred_content: [true/false]
epistemic_tags: [KNOWN/BELIEVED/GUESSED counts]
quality_score: [0-100]
```

## Implementation Requirements

### Skill Must:
1. Execute AFTER every Claude response (automatic)
2. Scan for violation patterns
3. BLOCK non-compliant responses (exit code 2)
4. Log quality metrics to outputs/quality/
5. Provide clear error messages to Claude for fixing

### Integration Points
- Receives level classification from task-classifier
- Validates sacred-content-guardian requirements met
- Verifies epistemic-tagger compliance
- Triggers error-logger on blocks
