# Task Classifier - v3 Hook Specification

**Source:** `.claude/hooks/pre-response.js` (pre-response hook)

## Purpose
Automatically classify every user prompt into appropriate OS levels (1-7) and inject mandatory requirements into Claude's context.

## Core Logic from v3

### Level Detection Triggers

**Level 1 (Simple Information):**
- Factual questions
- Definition requests
- No estimation or judgment required

**Level 2 (Verification Required - MCP Rule):**
- Trigger words: "how long", "how much", "estimate", "probably", "likely"
- Comparison requests: "best", "better", "compare"
- Judgment calls without clear verification
- MUST inject: "MCP RULE: Verify estimate with WebSearch/sources"

**Level 3-4 (Operations):**
- File reading/writing
- Multi-step operations
- Tool usage

**Level 5 (Sacred Content - الإحسان):**
- Auto-detect keywords:
  - Quranic text (Arabic or English)
  - Surah names, verse references
  - Islamic terms: "Allah", "Prophet", "Hadith", "Sunnah"
  - Theological claims
  - Arabic linguistics in Quranic context
- MUST inject: "SACRED CONTENT DETECTED - Apply الإحسان standard + 11 Questions Protocol"

**Level 6-7 (Architecture/Critical):**
- System design decisions
- Production changes
- Irreversible operations

## Implementation Requirements

### Skill Must:
1. Classify EVERY prompt before Claude responds
2. Inject requirements into prompt context
3. State classification level explicitly: "[OS ACTIVE - Level X]"
4. Cannot be bypassed by user

### Output Format
```
[OS ACTIVE - Level X]
[If Level 2+: Pre-execution verification required]
[If Level 5: Sacred Content Override - الإحسان standard mandatory]
```

## Example Triggers

**Level 2 Example:**
- Input: "How long would setting up MCP take?"
- Detect: "how long" trigger
- Inject: "MCP RULE: Must verify estimate with WebSearch"
- Output: "[OS ACTIVE - Level 2]"

**Level 5 Example:**
- Input: "Explain Surah Al-Fatiha"
- Detect: "Surah" keyword
- Inject: "SACRED CONTENT OVERRIDE - Apply 11 Questions Protocol"
- Output: "[OS ACTIVE - Level 5]"

## Integration Points
- Works with quality-gatekeeper (validates level compliance)
- Works with sacred-content-guardian (Level 5 enforcement)
- Works with epistemic-tagger (Level 2+ confidence tagging)
