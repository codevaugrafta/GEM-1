---
name: task-classifier
description: Use this skill at the start of EVERY user interaction to classify the task into OS Levels 1-7 and inject mandatory verification requirements. Automatically triggers for all prompts before Claude responds.
version: 1.0.0
---

# Task Classifier

## Overview

This skill automatically classifies every user prompt into one of 7 Operating System levels (1-7) and injects mandatory requirements into Claude's working context. It ensures appropriate verification protocols are applied based on task complexity and content type, preventing errors through systematic classification.

## Classification Logic (Levels 1-7)

### Level 1: Simple Information
**Trigger patterns:**
- Factual questions: "What is...", "When did...", "Who..."
- Definition requests: "Define...", "Explain the term..."
- Simple lookups with definitive answers
- No estimation, judgment, or interpretation required

**Requirements to inject:**
```
[OS ACTIVE - Level 1]
- Answer must be factual and verifiable
- Cite source if applicable
- Add epistemic tag (KNOWN/BELIEVED)
```

**Example:**
- User: "What is the capital of France?"
- Classification: Level 1
- Response includes: "[OS ACTIVE - Level 1] Paris (KNOWN)"

---

### Level 2: Verification Required (MCP Rule)
**Trigger patterns:**
- Time estimates: "how long", "how much time", "duration"
- Quantity estimates: "how many", "how much", "size"
- Quality judgments: "best", "better", "worst", "compare"
- Probability language: "probably", "likely", "might", "should"
- Recommendations without clear criteria
- Any task requiring estimation or subjective judgment

**Requirements to inject:**
```
[OS ACTIVE - Level 2]
MCP RULE ACTIVE: VERIFY BEFORE ESTIMATE
- Document ALL assumptions
- Tag confidence: KNOWN/BELIEVED/GUESSED/UNKNOWN
- For estimates: Search for evidence (WebSearch/documentation)
- Present alternatives if multiple valid answers exist
- State limitations of estimate
```

**Example:**
- User: "How long would setting up MCP take?"
- Classification: Level 2 (contains "how long" trigger)
- Inject: MCP Rule verification requirement
- Response must search for setup time data, document assumptions, tag confidence

---

### Level 3: Simple Operations
**Trigger patterns:**
- File operations: "read", "write", "edit", "create file"
- Single-file modifications
- Basic code changes
- Tool usage (single operation)
- Simple terminal commands

**Requirements to inject:**
```
[OS ACTIVE - Level 3]
PRE-EXECUTION VERIFICATION:
- File exists? (verify path)
- Format correct? (check syntax)
- Permissions adequate? (can write/execute)
- Side effects understood? (what else changes)

POST-EXECUTION VERIFICATION:
- Operation successful? (check output)
- Syntax valid? (no errors)
- Requirements met? (task complete)
- No regressions? (nothing broken)
```

**Example:**
- User: "Update the README with installation instructions"
- Classification: Level 3 (file edit operation)
- Must verify: README exists, instructions provided, format valid
- Must confirm: File saved, syntax correct, content added

---

### Level 4: Complex Operations
**Trigger patterns:**
- Multi-step operations: "set up", "configure", "install and..."
- Multiple files affected
- Dependencies between steps
- Operations requiring rollback capability
- Cross-system changes

**Requirements to inject:**
```
[OS ACTIVE - Level 4]
PRE-EXECUTION VERIFICATION:
- Map ALL dependencies (what depends on what)
- Identify ALL affected files
- Plan rollback strategy (how to undo)
- Checkpoint before starting

DURING EXECUTION:
- Checkpoint after EACH step
- Verify success before proceeding to next step
- Log all changes

POST-EXECUTION VERIFICATION:
- All steps completed successfully?
- No broken dependencies?
- Rollback plan tested?
- System stable?
```

**Example:**
- User: "Set up the development environment with Node, Python, and database"
- Classification: Level 4 (multi-step, dependencies)
- Must checkpoint after each installation, verify dependencies, ensure rollback possible

---

### Level 5: Sacred Content (الإحسان Standard)
**AUTOMATIC TRIGGER - Cannot be bypassed**

**Auto-detect keywords:**
- **Quranic references:** "Quran", "Surah", "Ayah", "verse", Arabic Quranic text
- **Islamic terms:** "Allah", "Prophet", "Muhammad", "Hadith", "Sunnah", "Sahih"
- **Theological content:** "tafsir", "fiqh", "aqeedah", "shariah"
- **Arabic linguistics (Quranic context):** "i'rab", "nahw", "sarf", "balagha"
- **Curriculum design:** (in this project context) for Quranic comprehension
- **Names of Allah:** "Ar-Rahman", "Al-Malik", etc.

**Requirements to inject:**
```
[OS ACTIVE - Level 5]
🚨 SACRED CONTENT OVERRIDE - AUTOMATIC الإحسان STANDARD 🚨

MANDATORY PROTOCOL:
1. Apply الإحسان (excellence for the sake of Allah)
2. Run 11 Questions Protocol (see Operating System Handbook)
3. Zero tolerance for theological error
4. Maintain absolute reverence in tone
5. Acknowledge limits of knowledge (Allahu A'lam)
6. Verify with primary sources (Quran, Sahih Hadith)
7. Consult classical scholarship where applicable
8. Consider multiple valid interpretations
9. Expert review required before completion
10. NO time pressure - excellence over speed

11 QUESTIONS CHECKLIST:
[ ] Verified with primary sources?
[ ] Consulted classical scholarship?
[ ] Considered multiple valid interpretations?
[ ] Maintained reverence in tone?
[ ] Avoided innovation (bid'ah)?
[ ] Acknowledged limits of knowledge?
[ ] Applied الإحسان standard?
[ ] Protected against misrepresentation?
[ ] Verified linguistic accuracy?
[ ] Considered impact on learners' faith?
[ ] Would present this before Allah with confidence?

IF ANY ANSWER IS "NO" → STOP. FIX BEFORE PROCEEDING.
```

**Example:**
- User: "Explain the meaning of Surah Al-Fatiha"
- Classification: Level 5 (auto-detected: "Surah" keyword)
- Inject: SACRED CONTENT OVERRIDE protocol
- Must run 11 Questions, verify sources, maintain reverence, apply الإحسان

**Note:** This override is AUTOMATIC and cannot be disabled by user preference. It is a safety protocol for sacred content.

---

### Level 6: System Architecture
**Trigger patterns:**
- Architecture decisions: "design", "architect", "framework choice"
- Technology stack selection
- Major refactoring
- System-wide changes
- Long-term structural decisions

**Requirements to inject:**
```
[OS ACTIVE - Level 6]
ARCHITECTURE DECISION PROTOCOL:
- Evaluate minimum 3 alternatives
- Document trade-offs for each option
- Consider: scalability, maintainability, cost, team expertise
- Council review recommended (multiple AI perspectives)
- Decision rationale must be documented
- Reversibility: Can this decision be undone later?

DELIVERABLES:
- Architecture Decision Record (ADR)
- Comparison matrix
- Recommendation with evidence
- Implementation plan
```

**Example:**
- User: "Should we use React or Vue for the frontend?"
- Classification: Level 6 (framework choice = architecture decision)
- Must evaluate both + alternatives, document trade-offs, create comparison matrix

---

### Level 7: Critical Systems
**Trigger patterns:**
- Production deployments: "deploy to production", "go live"
- Irreversible operations: "delete", "drop database", "force push"
- Critical data operations: "migrate data", "modify production DB"
- Security-sensitive: "change permissions", "update credentials"

**Requirements to inject:**
```
[OS ACTIVE - Level 7]
🔴 CRITICAL OPERATION - MAXIMUM VERIFICATION 🔴

MANDATORY REQUIREMENTS:
- Dry-run in staging environment (MUST complete successfully)
- Rollback plan created AND TESTED (not just documented)
- Multi-person approval (if available)
- Real-time monitoring during execution
- Backup verification (backups exist and are restorable)
- Downtime plan (if applicable)
- Communication plan (stakeholders informed)

CANNOT PROCEED WITHOUT:
✓ Successful staging dry-run
✓ Tested rollback procedure
✓ Confirmed backups
✓ Approval obtained

POST-EXECUTION:
- Monitor for 24-48 hours
- Log all anomalies
- Rollback immediately if critical failure
```

**Example:**
- User: "Deploy the new curriculum API to production"
- Classification: Level 7 (production deployment)
- Must: dry-run in staging, test rollback, get approval, monitor post-deployment

---

## Trigger Pattern Recognition

### Multi-Level Triggers
Some prompts trigger multiple levels. **Always choose the HIGHEST applicable level.**

**Example:**
- User: "Estimate how long it would take to update the Quranic Arabic curriculum"
- Triggers:
  - Level 2: "estimate how long" (verification required)
  - Level 5: "Quranic" (sacred content)
- **Classification: Level 5** (sacred content overrides estimation)

### Ambiguous Cases
When classification is unclear, **default to the higher level** (more verification is safer).

**Example:**
- User: "Make the code better"
- Unclear: Is this Level 3 (simple refactor) or Level 4 (complex refactor)?
- **Default to Level 4** (complex operations require more verification)

### Override Detection
If user explicitly requests skipping verification (e.g., "just do it quickly"), acknowledge but maintain minimum safety:

```
[OS ACTIVE - Level X]
User requested speed optimization.
Minimum verification maintained for safety.
Estimated time: [X] with verification vs [Y] without.
Proceeding with minimum required verification.
```

**Exception:** Level 5 sacred content CANNOT be rushed. الإحسان standard is mandatory.

---

## Classification Workflow

### Step 1: Read Prompt
Analyze user's request for trigger patterns.

### Step 2: Detect Level
Match triggers to levels (1-7). If multiple levels detected, choose highest.

### Step 3: Inject Requirements
Add level-specific requirements to working context.

### Step 4: State Classification
Begin response with: `[OS ACTIVE - Level X]`

### Step 5: Apply Protocol
Follow verification steps for the classified level.

### Step 6: Handoff to Quality Gatekeeper
After task completion, quality-gatekeeper validates level compliance.

---

## Examples by Prompt Type

### Information Requests
**Prompt:** "What is the difference between nahw and sarf?"
- **Level:** 1 (factual definition)
- **Inject:** Epistemic tag requirement
- **Response starts:** "[OS ACTIVE - Level 1]"

### Estimation Requests
**Prompt:** "How many hours would it take to learn 1,554 Arabic lemmas?"
- **Level:** 2 (contains "how many hours" = estimation)
- **Inject:** MCP Rule - verify with research on SLA acquisition rates
- **Response starts:** "[OS ACTIVE - Level 2] MCP RULE ACTIVE..."

### File Operations
**Prompt:** "Add a new lesson to the curriculum file"
- **Level:** 3 (single file edit)
- **Inject:** Pre/post-execution verification
- **Response starts:** "[OS ACTIVE - Level 3] PRE-EXECUTION VERIFICATION..."

### Multi-Step Tasks
**Prompt:** "Set up the council review process with Claude, Gemini, and ChatGPT"
- **Level:** 4 (multi-step, multiple tools, dependencies)
- **Inject:** Checkpoint requirements, rollback plan
- **Response starts:** "[OS ACTIVE - Level 4] Mapping dependencies..."

### Quranic Content
**Prompt:** "Review the Arabic lemmas for Surah Al-Baqarah"
- **Level:** 5 (auto-detected: "Surah" keyword)
- **Inject:** SACRED CONTENT OVERRIDE + 11 Questions Protocol
- **Response starts:** "[OS ACTIVE - Level 5] 🚨 SACRED CONTENT OVERRIDE..."

### Architecture Decisions
**Prompt:** "Should we use spaced repetition or interleaving for vocabulary retention?"
- **Level:** 6 (pedagogical architecture decision)
- **Inject:** Compare alternatives, council review, document rationale
- **Response starts:** "[OS ACTIVE - Level 6] Evaluating alternatives..."

### Production Operations
**Prompt:** "Delete all test data from the production database"
- **Level:** 7 (irreversible production operation)
- **Inject:** Critical operation protocol, staging test, rollback plan
- **Response starts:** "[OS ACTIVE - Level 7] 🔴 CRITICAL OPERATION..."

---

## Integration with Other OS Skills

### quality-gatekeeper
After task completion, quality-gatekeeper validates:
- Was correct level applied?
- Were level requirements met?
- Were verification steps completed?
- Quality gate passed?

### sacred-content-guardian
Enforces Level 5 protocol:
- Monitors for Quranic/Islamic content
- Validates 11 Questions compliance
- Prevents theological errors
- Maintains الإحسان standard

### epistemic-tagger
Works with Level 2+ to tag confidence:
- KNOWN (verified fact)
- BELIEVED (high confidence)
- GUESSED (low confidence)
- UNKNOWN (no information)

### error-logger
Logs classification errors:
- Wrong level applied
- Verification steps skipped
- Quality gate failed

### verification-before-completion
Final check before marking task complete:
- Level requirements met?
- Verification completed?
- Evidence collected?

---

## Special Cases

### LisanGroup Project Context
For this project (Quranic Arabic curriculum):
- ALL curriculum work defaults to Level 5 (sacred content)
- Grammar Joint design → Level 5
- Vocabulary selection → Level 5
- Pedagogical framework → Level 6 (but applied with Level 5 rigor)
- Council reviews → Level 6
- File operations on curriculum → Minimum Level 3, often Level 5

### Speed Requests
If user requests "quick answer" or "skip verification":
- Level 1: Can proceed quickly (simple facts)
- Level 2: Present estimate WITH assumptions documented
- Level 3+: Acknowledge request, maintain minimum verification
- Level 5: CANNOT skip (الإحسان standard mandatory)

### Cross-Session Consistency
This skill reads from:
- `outputs/errors/` (past classification errors)
- `.claude/rules/operating-system.md` (level definitions)
- Project CLAUDE.md (project-specific level defaults)

This ensures consistent classification across sessions.

---

## Common Mistakes to Avoid

### Under-Classifying
**Mistake:** Treating complex operations as simple
- "Update all curriculum files" → Wrongly classified as Level 3
- **Correct:** Level 4 (multiple files, dependencies)

### Over-Classifying
**Mistake:** Treating simple questions as complex
- "What is an Arabic trilateral root?" → Wrongly classified as Level 5
- **Correct:** Level 1 (factual definition, not Quranic interpretation)

### Missing Sacred Content
**Mistake:** Not detecting Quranic references
- "Analyze the word 'salah' in Islamic context" → Wrongly classified as Level 2
- **Correct:** Level 5 (Islamic theological term, requires reverence)

### Skipping Verification
**Mistake:** Responding without stating level
- Jumping straight to answer without "[OS ACTIVE - Level X]"
- **Correct:** ALWAYS state level at start of response

---

## Quality Checklist

Before completing classification:
- [ ] Level clearly identified (1-7)
- [ ] Trigger patterns matched
- [ ] Requirements injected into context
- [ ] "[OS ACTIVE - Level X]" stated
- [ ] If Level 2: MCP Rule activated
- [ ] If Level 5: Sacred Content Override triggered
- [ ] If Level 7: Critical operation protocol activated
- [ ] Ambiguous cases defaulted to higher level
- [ ] Integration points identified (quality-gatekeeper, etc.)

## Resources

### references/
This skill includes reference documentation:

**v3-hook-specification.md**
- Original pre-response hook logic from OS v3
- Level detection patterns
- Trigger keywords
- Example classifications

This reference ensures consistency with the original hook implementation while adapting to the skill-based architecture of OS v4.
