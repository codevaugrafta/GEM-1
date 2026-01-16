# Epistemic Tagger - Tagging Protocol

**Source:** Operating System Handbook - Epistemic Honesty Section

## Purpose
Tag EVERY claim with honest confidence level. Enforce intellectual honesty. Prevent overconfident assertions.

## The 4 Epistemic Tags

### KNOWN
**Definition:** Verified fact (you checked it yourself or it's immutable)

**Examples:**
- "The file exists at /src/app.js" (KNOWN - I verified by reading it)
- "Python uses indentation for blocks" (KNOWN - language specification)
- "The project has 111 lessons" (KNOWN - I counted from curriculum file)

**When to use:**
- Facts you personally verified
- Immutable truths (math, logic, language specs)
- Data you directly observed

### BELIEVED
**Definition:** High confidence but not verified

**Examples:**
- "This should take 4 hours" (BELIEVED - based on experience, not measured)
- "The database probably uses PostgreSQL" (BELIEVED - common pattern, not verified)
- "This is a well-established practice" (BELIEVED - generally accepted, but not fact-checked)

**When to use:**
- Expert judgment based on experience
- Reasonable inferences
- Widely accepted but unverified claims

### GUESSED
**Definition:** Low confidence, speculation

**Examples:**
- "The API rate limit might be 100 requests/hour" (GUESSED - no documentation)
- "This could be causing the performance issue" (GUESSED - hypothesis, not diagnosed)
- "Users probably prefer option A" (GUESSED - no user research)

**When to use:**
- Speculation or hypothesis
- Educated guesses
- Uncertain estimates

### UNKNOWN
**Definition:** No information, need clarification

**Examples:**
- "I don't know the API rate limit" (UNKNOWN - need documentation)
- "I'm not sure which approach the user prefers" (UNKNOWN - need to ask)
- "I cannot determine the root cause without logs" (UNKNOWN - insufficient data)

**When to use:**
- Complete uncertainty
- Missing information
- When you need to ask for clarification

## The Golden Rule

**When in doubt, use UNKNOWN. Honesty over confidence.**

## Enforcement Rules

### Level 2+ Tasks (ALL claims must be tagged)

**BLOCK if:**
- Estimate given without epistemic tag
- Comparison made without stating confidence
- Recommendation without acknowledging uncertainty level

**ALLOW if:**
- Every claim tagged appropriately
- GUESSED claims accompanied by verification plan or user clarification request
- UNKNOWN claims followed by "need more information" statement

### Level 5 (Sacred Content) Special Rule

**ONLY KNOWN allowed for:**
- Quranic interpretations (must cite sources)
- Hadith authenticity claims (must cite scholars)
- Theological positions (must cite classical scholarship)

**GUESSED or UNKNOWN = AUTO-BLOCK for sacred content**

## Implementation Requirements

### Skill Must:
1. Scan every response for claims (estimates, facts, recommendations)
2. Verify each claim has epistemic tag
3. BLOCK if claim lacks tag (Level 2+)
4. BLOCK if GUESSED/UNKNOWN used in sacred content (Level 5)
5. Suggest correction if wrong tag used

### Output Format Examples

**Compliant response:**
```
The project will take 8-12 hours (BELIEVED - based on similar projects).
The file exists at /src/config.js (KNOWN - verified via Read tool).
The API might have rate limiting (GUESSED - common pattern, not documented).
```

**Non-compliant (BLOCKED):**
```
The project will take 8 hours.  ← No tag!
The database uses MongoDB.      ← No tag!
```

## Integration Points
- Works with task-classifier (Level 2+ requires tagging)
- Validated by quality-gatekeeper (blocks untagged claims)
- Critical for sacred-content-guardian (KNOWN only for Level 5)
- Logs tagging violations to error-logger
