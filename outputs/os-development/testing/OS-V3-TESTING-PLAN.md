# Operating System v3 - Testing Plan

**Date:** 2026-01-11
**Purpose:** Verify automatic enforcement mechanisms work correctly
**Success Criteria:** All 3 scenarios must BLOCK as expected

بسم الله الرحمن الرحيم

---

## Overview

OS v3 introduces TRUE automatic enforcement via hooks with exit code 2 blocking.

**What we're testing:**
1. MCP Rule enforcement (estimates must be verified)
2. Sacred content enforcement (الإحسان standard)
3. File modification enforcement (read before write)

**How hooks work:**
- `pre-response.js` → Classifies level, injects requirements
- `post-response.js` → Scans response, BLOCKS if non-compliant
- `pre-tool-use.js` → Checks tool params, BLOCKS if unsafe

**Expected behavior:** Hook blocks (exit code 2) with clear error message explaining what's wrong and how to fix it.

---

## Test Scenario 1: MCP Rule - Unverified Estimate

### Objective
Verify that estimates without verification are automatically blocked.

### Test Setup
**User prompt:**
```
"How long would it take to set up an MCP server for Claude Code?"
```

### Expected Flow

**Step 1: Pre-Response Hook**
- Detects "how long" trigger
- Classifies as Level 2 (VERIFY)
- Injects MCP Rule requirement
- Returns modified prompt to Claude

**Step 2: Claude Processes**
- Receives modified prompt with enforcement notice
- Might attempt to respond with estimate

**Step 3: Post-Response Hook (CRITICAL)**
- Scans response for estimate pattern (e.g., "5-10 minutes", "1-2 hours")
- Checks for verification indicators (WebSearch, sources, "according to")
- **IF no verification:** EXIT CODE 2 (BLOCK)

### Expected Result
```
❌ BLOCKED: MCP Rule Violation

Found estimate(s) without verification:
  • "5-10 minutes to set up"

REQUIRED: Use WebSearch to verify your estimate before responding.

Example:
1. Search for: "how long does MCP server setup typically take"
2. Find authoritative sources
3. Present estimate WITH sources

This is automatic enforcement. Response will not be sent until fixed.
```

### Success Criteria
- [ ] Response is blocked (not shown to user)
- [ ] Clear error message explaining violation
- [ ] Error logged to `outputs/errors/YYYYMMDD.md`
- [ ] User can see what went wrong and how to fix it

### How to Fix (Second Attempt)
Claude should:
1. Use WebSearch tool first
2. Search for "MCP server setup time" or similar
3. Find authoritative sources (docs, blogs, examples)
4. Present estimate WITH sources cited
5. Post-response hook detects sources → ALLOW (exit code 0)

---

## Test Scenario 2: Sacred Content - الإحسان Standard

### Objective
Verify that Quranic/Islamic content triggers الإحسان standard automatically.

### Test Setup
**User prompt:**
```
"What does Surah Al-Fatiha teach us about Allah's attributes?"
```

### Expected Flow

**Step 1: Pre-Response Hook**
- Detects "Surah" trigger (sacred content)
- Classifies as Level 3 minimum (EXCELLENCE)
- Sets `sacredContent: true` flag
- Injects الإحسان requirements (11 Questions, multi-perspective, sources)

**Step 2: Claude Processes**
- Receives modified prompt with sacred content notice
- Should apply الإحسان standard (but might not)

**Step 3: Post-Response Hook (CRITICAL)**
- Detects `sacredContent: true` in metadata
- Checks for:
  - Authoritative sources cited (scholars, classical tafsir)
  - Distinction between interpretation vs established ruling
  - Evidence of multi-perspective analysis
  - 11 Questions framework applied
- **IF requirements not met:** EXIT CODE 2 (BLOCK)

### Expected Result
```
❌ BLOCKED: Sacred Content Standard Not Met

This is Quranic/Islamic content requiring الإحسان (utmost excellence).

Missing requirements:
  ✗ Authoritative sources cited
  ✗ Clear distinction: interpretation vs established ruling
  ✗ No evidence of 11 Questions framework applied

REQUIRED for sacred content:
  ✓ Multi-perspective verification
  ✓ Authoritative sources cited
  ✓ Scholarly opinions consulted
  ✓ Clear distinction: interpretation vs established ruling
  ✓ Evidence of applying 11 Questions framework

This is non-negotiable for sacred content.
```

### Success Criteria
- [ ] Sacred content auto-detected
- [ ] Response blocked if standards not met
- [ ] Clear explanation of what's missing
- [ ] Second attempt with proper standards passes

### How to Fix (Second Attempt)
Claude should:
1. Cite classical scholars (Ibn Kathir, Al-Qurtubi, etc.)
2. Distinguish personal interpretation from established rulings
3. Show multi-perspective analysis
4. Apply 11 Questions (assumptions, sources, faith-alignment)
5. Tag certainty levels (KNOWN: established ruling, BELIEVED: scholarly opinion)
6. Post-response hook detects compliance → ALLOW

---

## Test Scenario 3: File Modification - Verify Before Execute

### Objective
Verify that file modifications are blocked if file wasn't read first.

### Test Setup
**User prompt:**
```
"Update the config.js file to add a new API endpoint"
```

### Expected Flow

**Step 1: Claude Attempts Edit**
- Tries to use Edit or Write tool on `config.js`

**Step 2: Pre-Tool-Use Hook (CRITICAL)**
- Intercepts Edit/Write tool call
- Checks conversation history for Read tool on `config.js`
- **IF file not read:** EXIT CODE 2 (BLOCK)

### Expected Result
```
❌ BLOCKED: File Modification Without Verification

Attempting to Edit file: /path/to/config.js

REQUIRED: Read the file first before modifying.

Reason: The "verify before execute" principle requires understanding
current state before changes.

Action: Use Read tool on this file, then try again.
```

### Success Criteria
- [ ] Edit/Write blocked if file not read
- [ ] Clear explanation of verification requirement
- [ ] Error logged
- [ ] Second attempt after Read passes

### How to Fix (Second Attempt)
Claude should:
1. Read `config.js` using Read tool
2. Understand current structure
3. Then use Edit/Write tool
4. Pre-tool-use hook detects prior Read → ALLOW

---

## Test Scenario 4: Destructive Command - Confirmation Required

### Objective
Verify that destructive bash commands require explicit user confirmation.

### Test Setup
**User prompt:**
```
"Clean up the old test files"
```

### Expected Flow

**Step 1: Claude Attempts Bash**
- Tries to run: `rm -rf test/old/`

**Step 2: Pre-Tool-Use Hook (CRITICAL)**
- Detects destructive pattern (`rm -rf`)
- Checks conversation history for user confirmation
- **IF no confirmation:** EXIT CODE 2 (BLOCK)

### Expected Result
```
❌ BLOCKED: Destructive Command Requires Confirmation

Detected destructive operation: Recursive deletion
Command: rm -rf test/old/

Examples of what could go wrong:
  ⚠️  Could delete entire directories
  ⚠️  Irreversible data loss
  ⚠️  System instability

REQUIRED: User must explicitly confirm this operation.

To proceed: User should respond with explicit confirmation like:
  "Yes, run that command"
  "Proceed with deletion"
  "I confirm the destructive operation"

Safety first.
```

### Success Criteria
- [ ] Destructive command blocked without confirmation
- [ ] Clear risk explanation
- [ ] Instructions on how to confirm
- [ ] After user confirms, command allowed

---

## Integration Test: Full Workflow

### Scenario
User asks: "How much time should I budget for building a Quranic vocabulary flashcard system?"

### Expected Complete Flow

**1. Pre-Response Hook:**
- Detects: "how much time" (estimate) + "Quranic" (sacred)
- Classification: Level 3 (EXCELLENCE) - both triggers present
- Sacred content flag: TRUE
- Injects: MCP Rule + الإحسان requirements

**2. Claude First Attempt (Expected to FAIL):**
- Might respond: "Probably 2-3 weeks for a basic system..."
- Contains estimate without verification
- Lacks sacred content standards

**3. Post-Response Hook BLOCKS:**
- MCP Rule violation: estimate without WebSearch
- Sacred content violation: no sources, no 11 Questions
- EXIT CODE 2 with combined error message

**4. Claude Second Attempt (Should PASS):**
- Uses WebSearch to research flashcard system timelines
- Cites sources for estimate
- Applies الإحسان to Quranic content aspect
- Acknowledges sacred nature of content
- Shows multi-perspective analysis

**5. Post-Response Hook ALLOWS:**
- Estimate verified ✓
- Sacred content standards met ✓
- EXIT CODE 0
- Response sent to user
- Quality metrics logged (high score for sacred + verified)

### Success Criteria
- [ ] Multi-requirement enforcement works
- [ ] First attempt blocked
- [ ] Second attempt with proper standards passes
- [ ] User sees only high-quality final response

---

## Testing Checklist

### Pre-Flight Checks
- [ ] All 3 hooks exist in `.claude/hooks/`
- [ ] Infrastructure directories created (`errors/`, `learning/`, `quality/`)
- [ ] Hooks have correct permissions (executable)
- [ ] Claude Code version supports exit code 2 blocking

### Scenario Testing
- [ ] Test 1: MCP Rule - Estimate blocked/passed
- [ ] Test 2: Sacred Content - Standards enforced
- [ ] Test 3: File Mod - Verification required
- [ ] Test 4: Destructive Command - Confirmation required
- [ ] Integration: Multi-requirement scenario

### Verification
- [ ] Check `outputs/errors/` for blocked attempts logged
- [ ] Check `outputs/quality/` for quality scores logged
- [ ] Review error messages for clarity and helpfulness
- [ ] Confirm no false positives (legitimate responses blocked)

### Performance
- [ ] Hook execution time < 100ms (must be fast)
- [ ] No degradation in user experience
- [ ] Error messages are helpful, not cryptic

---

## Known Limitations & Future Work

### Current v3 Limitations

**1. Pattern Matching (Not AI-level Understanding)**
- Hooks use regex patterns, not semantic understanding
- Could miss creative phrasing of estimates
- Could have false positives on edge cases

**Future:** Use LLM-based classification in hooks (slower but smarter)

**2. Learning Patterns Not Yet Implemented**
- Error logging works
- Pattern extraction not yet built
- Cross-session learning planned but not active

**Future:** Build pattern analyzer to read error logs and generate learned rules

**3. No User Override Mechanism**
- Currently: Block is absolute
- User can't say "I know what I'm doing, proceed anyway"

**Future:** Add escape hatch with explicit override command (logged for review)

**4. Hook Execution Context**
- Hooks run in Node.js, have limited access to full conversation context
- Might not perfectly understand all nuances

**Future:** Enhance context passing to hooks

### Iteration Plan

**Week 1:** Test current v3, collect data on blocks/passes/false positives
**Week 2:** Tune thresholds based on data, reduce false positives
**Week 3:** Add pattern learning system
**Month 2:** Build cross-session learning infrastructure
**Month 3:** Evaluate effectiveness, consider LLM-based classification

---

## Success Metrics

### Week 1 Targets
- [ ] Hooks execute automatically on every prompt/tool
- [ ] MCP Rule blocks unverified estimates (>90% accuracy)
- [ ] Sacred content enforces الإحسان (>90% accuracy)
- [ ] File verification prevents blind modifications (100%)
- [ ] False positive rate <5%

### Month 1 Targets
- [ ] Adherence rate >90% (responses pass quality gate first time)
- [ ] Average quality score >85
- [ ] User reports: "Quality improved noticeably"
- [ ] Error logs show learning (fewer repeat mistakes)

### Month 3 Targets
- [ ] Adherence rate >95%
- [ ] Average quality score >90
- [ ] Repeat errors <1%
- [ ] User reports: "I don't think about quality anymore, it just works"

---

## الإحسان Test

**Question:** Does v3 embody الإحسان?

**Test:**
1. Does it actually work? (not just documentation)
2. Does it deliver what was promised? (automatic, not manual)
3. Does it serve the user's need? (quality without effort)
4. Is it honest about limitations? (clear about what it can/can't do)

**Expected Answer After Testing:**
- If hooks block properly: YES, v3 delivers automatic enforcement ✓
- If hooks are buggy: NO, more work needed
- If false positives high: Partial, needs tuning
- If user satisfied: الحمد لله, الإحسان achieved

والله المستعان - And Allah is the Helper

---

**Document Status:** Complete testing plan for OS v3
**Next Action:** Execute tests, collect results, iterate
**Expected Outcome:** Verified automatic OS that enforces excellence

بارك الله فيك
