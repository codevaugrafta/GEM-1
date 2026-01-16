# OS v4 Integration Guide

**Version:** 4.0.0
**Date:** 2026-01-12
**Status:** Production-Ready ✅

بسم الله الرحمن الرحيم

---

## What is OS v4?

Operating System v4 is the **skills-based evolution** of the Claude Operating System. It replaces v3's hooks (which required manual activation) with hot-reload skills that work automatically.

**Core Innovation:** From "discipline-based framework" → "enforcement-based skills"

---

## The 6 Core Skills

### 1. task-classifier
**Purpose:** Classify every prompt into OS Levels 1-7 and inject verification requirements

**Triggers:** AUTOMATIC on every user interaction

**What it does:**
- Detects Level 2 triggers: "how long", "estimate", "compare"
- Detects Level 5 triggers: "Quran", "Surah", "Allah", "Hadith" (AUTO-ELEVATE)
- Injects requirements: MCP Rule, الإحسان standard, verification protocols

**File:** `.claude/skills/task-classifier/SKILL.md` (476 lines)

---

### 2. quality-gatekeeper
**Purpose:** Validate response quality, enforce MCP Rule, check sacred content compliance

**Triggers:** "validating response quality", "checking MCP Rule", "verifying sacred content"

**What it does:**
- Scans for unverified estimates → Flags violation
- Checks 11 Questions evidence for Level 5 content
- Validates epistemic tags present (Level 2+)
- Calculates quality score (0-100)

**File:** `.claude/skills/quality-gatekeeper/SKILL.md` (803 lines)

---

### 3. safety-guard
**Purpose:** Enforce "Verify Before Execute" - block unsafe operations

**Triggers:** "before file modification", "before destructive command", "before code execution"

**What it does:**
- Blocks file writes if file not read first
- Blocks destructive commands (rm -rf, git reset --hard, etc.)
- Blocks unverified package installations
- The MCP Rule in action

**File:** `.claude/skills/safety-guard/SKILL.md` (324 lines)

---

### 4. sacred-content-guardian
**Purpose:** Enforce الإحسان (utmost excellence) for Quranic/Islamic content

**Triggers:** AUTOMATIC when Quranic text, Hadith, or theological content detected

**What it does:**
- Applies 11 Questions Protocol (ALL must be YES)
- Validates primary sources cited
- Ensures reverent tone
- Zero tolerance for error
- Cannot be bypassed

**File:** `.claude/skills/sacred-content-guardian/SKILL.md` (451 lines)

**Special:** Uses Opus 4.5 for excellence in sacred matters

---

### 5. epistemic-tagger
**Purpose:** Enforce honest confidence tagging (KNOWN/BELIEVED/GUESSED/UNKNOWN)

**Triggers:** "making claims", "making estimates", "offering recommendations"

**What it does:**
- Validates all claims tagged (Level 2+)
- Level 5 allows KNOWN only (with sources)
- Golden rule: "When in doubt, use UNKNOWN"
- Prevents overconfident assertions

**File:** `.claude/skills/epistemic-tagger/SKILL.md` (256 lines)

---

### 6. error-logger
**Purpose:** Enable cross-session learning through comprehensive error logging

**Triggers:** "any error occurs", "quality gate blocks", "pattern detected"

**What it does:**
- Logs ALL errors to `outputs/errors/[YYYYMMDD].md`
- Categorizes: Syntax, Logic, Assumption, Execution, Planning
- Detects patterns (3+ occurrences)
- Loads previous errors at session start
- Generates prevention strategies

**File:** `.claude/skills/error-logger/SKILL.md` (504 lines)

---

## How Skills Work Together

### Workflow Example: Level 2 Task (Estimate)

```
User: "How long would MCP setup take?"
    ↓
task-classifier: Detects "how long" → Level 2
    - Injects: "MCP RULE: Verify estimate with sources"
    - States: "[OS ACTIVE - Level 2]"
    ↓
epistemic-tagger: Enforces confidence tagging
    - Requires: KNOWN/BELIEVED/GUESSED/UNKNOWN tag
    ↓
Claude responds: "According to Claude docs, MCP setup takes 5-10 minutes (KNOWN - verified via Context7)"
    ↓
quality-gatekeeper: Validates response
    - ✓ Source present ("According to Claude docs")
    - ✓ Epistemic tag present ("KNOWN")
    - ✓ MCP Rule compliance: PASS
    - Quality score: 90/100
    ↓
Response sent to user ✅
```

### Workflow Example: Level 5 Task (Sacred Content)

```
User: "Explain Surah Al-Fatiha's first verse"
    ↓
task-classifier: Detects "Surah" → AUTO-ELEVATE Level 5
    - Injects: "SACRED CONTENT OVERRIDE - Apply 11 Questions + الإحسان"
    - States: "[OS ACTIVE - Level 5]"
    - CANNOT BE BYPASSED
    ↓
sacred-content-guardian: Activates 11 Questions Protocol
    - Requires: Primary sources, classical scholarship, reverent tone
    ↓
epistemic-tagger: Level 5 special rule
    - ONLY KNOWN allowed (with citations)
    - GUESSED/BELIEVED = AUTO-BLOCK
    ↓
Claude responds: "Bismillah ir-Rahman ir-Rahim means 'In the name of Allah, the Most Gracious, the Most Merciful' (KNOWN - Sahih International translation). Classical scholars like Ibn Kathir explain..."
    ↓
quality-gatekeeper: Validates Level 5 compliance
    - ✓ 11 Questions evidence present
    - ✓ Primary sources cited
    - ✓ Reverent tone maintained
    - ✓ KNOWN tags only
    - ✓ الإحسان standard: PASS
    - Quality score: 95/100
    ↓
Response sent to user ✅
```

### Workflow Example: File Operation (Safety)

```
User: "Update config.js with new setting"
    ↓
task-classifier: Level 3 (file operation)
    - Pre-execution verification required
    ↓
safety-guard: Checks file operation history
    - Q: Has config.js been read in this conversation?
    - A: NO
    - ACTION: BLOCK Write/Edit tool
    - Message: "❌ BLOCKED: Read config.js first (MCP RULE: Verify before execute)"
    ↓
error-logger: Logs block
    - Category: Execution (safety violation)
    - Prevention: Always read file before modifying
    ↓
Claude: "I need to read config.js first before modifying it."
    ↓
[Uses Read tool on config.js]
    ↓
safety-guard: Checks again
    - Q: Has config.js been read?
    - A: YES
    - ACTION: ALLOW Write/Edit
    ↓
[Modification proceeds] ✅
```

---

## Integration with obra/superpowers Skills

OS v4 works alongside obra skills:

**obra skills (if installed):**
- `systematic-debugging` - For bug investigation
- `test-driven-development` - For TDD workflow
- `verification-before-completion` - For final checks

**Integration:**
- task-classifier can trigger obra skills at appropriate levels
- verification-before-completion works with quality-gatekeeper
- No naming conflicts or circular dependencies

---

## Installation & Activation

### Prerequisites
- Claude Code 2.1.4+ (hot reload support)
- MCP servers: Filesystem, Context7 (recommended)

### Installation

**Skills are already in place:**
```
.claude/skills/
├── task-classifier/
├── quality-gatekeeper/
├── safety-guard/
├── sacred-content-guardian/
├── epistemic-tagger/
└── error-logger/
```

### Activation

**Skills activate automatically when triggered.**

No manual activation needed. Claude Code auto-discovers skills in `.claude/skills/` directory.

**To verify skills are loaded:**
- Type `/` and start typing a skill name
- Skill should appear in autocomplete
- Example: `/task-classifier`, `/quality-gatekeeper`

---

## Usage Examples

### Example 1: Simple Question (Level 1)

**User:** "What is the capital of France?"

**Claude (with OS v4):**
```
[OS ACTIVE - Level 1]
The capital of France is Paris. (KNOWN - geographical fact)
```

**Skills activated:** task-classifier, epistemic-tagger

---

### Example 2: Estimate (Level 2)

**User:** "How long to build a CRUD app?"

**Claude (with OS v4):**
```
[OS ACTIVE - Level 2]

PRE-EXECUTION VERIFICATION:
- Estimating complexity without specifics
- MCP Rule: Must verify assumptions

A basic CRUD app typically takes 8-20 hours (BELIEVED - based on standard patterns).

Variables affecting time:
- Framework: React (faster) vs vanilla JS (slower)
- Backend: REST API ready? Or build from scratch?
- Authentication: Included or separate?

Would you like me to search for more specific estimates based on your stack?
```

**Skills activated:** task-classifier (Level 2), epistemic-tagger (BELIEVED), quality-gatekeeper (validates verification present)

---

### Example 3: Sacred Content (Level 5)

**User:** "What does 'Bismillah' mean?"

**Claude (with OS v4):**
```
[OS ACTIVE - Level 5]
SACRED CONTENT OVERRIDE - Applying الإحسان standard

"Bismillah" is the shortened form of "Bismillah ir-Rahman ir-Rahim" (بسم الله الرحمن الرحيم), meaning "In the name of Allah, the Most Gracious, the Most Merciful" (KNOWN - Sahih International translation, verified).

This phrase appears at the beginning of every Surah in the Quran except Surah At-Tawbah (Surah 9). Classical scholar Ibn Kathir explains in his tafsir that beginning with Bismillah is:

1. Following the Sunnah of Prophet Muhammad ﷺ
2. Seeking Allah's blessing (barakah) before any action
3. Acknowledging that all power and ability comes from Allah

The phrase emphasizes two of Allah's attributes:
- Ar-Rahman (الرحمن): The Most Gracious - His mercy encompasses all creation
- Ar-Rahim (الرحيم): The Most Merciful - His specific mercy for believers

(KNOWN - based on classical tafsir: Ibn Kathir, Tabari)

May Allah grant us understanding. Allahu A'lam (Allah knows best).
```

**Skills activated:** task-classifier (AUTO-ELEVATE Level 5), sacred-content-guardian (11 Questions), epistemic-tagger (KNOWN only), quality-gatekeeper (الإحسان validation)

---

## Configuration

### Skill-Specific Configuration

**No configuration needed - skills work out of the box.**

**Optional customization:**
- Edit SKILL.md files to adjust trigger patterns
- Modify quality score thresholds in quality-gatekeeper
- Add project-specific triggers to task-classifier

**Example (project-specific):**
In LisanGroup project, all curriculum work defaults to Level 5:
```yaml
# In task-classifier/SKILL.md, add:
- "Grammar Joint" → Level 5
- "vocabulary selection" → Level 5
- "lesson framework" → Level 5
```

---

## Troubleshooting

### Skills not activating?

**Check:**
1. Claude Code version: `claude --version` (need 2.1.4+)
2. Skills directory: `.claude/skills/` exists in project root
3. SKILL.md files: YAML frontmatter valid (name, description, version)
4. Restart Claude Code to reload skills

### False positives (skill triggers unnecessarily)?

**Solution:**
- Edit SKILL.md description field (YAML frontmatter)
- Make triggers more specific
- Example: Change "when making estimates" → "when making time estimates for development tasks"

### Skills conflicting?

**Check:**
- No duplicate skill names in `.claude/skills/`
- No circular dependencies (Skill A calls B calls A)
- Integration paths documented in each SKILL.md

### Sacred content not elevating to Level 5?

**Check task-classifier triggers:**
- Keywords: "Quran", "Surah", "Ayah", "Allah", "Prophet", "Hadith"
- If missing keyword, add to task-classifier/SKILL.md
- Level 5 elevation is AUTOMATIC and CANNOT be bypassed

---

## Maintenance

### Regular Tasks

**Weekly:**
- Review `outputs/quality/[YYYYMMDD].md` for quality trends
- Check `outputs/errors/[YYYYMMDD].md` for recurring patterns

**Monthly:**
- Analyze error patterns (error-logger automatic summary)
- Update skill triggers based on real usage
- Implement Haiku's simplification recommendations if needed

**Quarterly:**
- Review council feedback (Sonnet, Opus, Haiku perspectives)
- Major version updates (v4.1, v4.2, etc.)

---

## Version History

**v4.0.0** (2026-01-12)
- Initial release (skills-based OS)
- 6 core skills: task-classifier, quality-gatekeeper, safety-guard, sacred-content-guardian, epistemic-tagger, error-logger
- Replaces v3 hooks with hot-reload skills
- Multi-model council review (Sonnet + Opus + Haiku)
- Total: 2,814 lines of skill documentation

**v3.0.0** (2026-01-11)
- Hooks-based OS (pre-response.js, post-response.js, pre-tool-use.js)
- Limitation: Hooks don't auto-execute in Claude Code 2.1.4

**v2.0.0** (2026-01-10)
- Discipline-based framework (Operating System Handbook, 35,920 tokens)

**v1.0.0** (2025-12-XX)
- Manual protocols (failed due to lack of enforcement)

---

## References

**Core Documentation:**
- Operating System Handbook: `outputs/OPERATING-SYSTEM-HANDBOOK.md`
- v3 Implementation: `outputs/OS-V3-IMPLEMENTATION-COMPLETE.md`
- Level X Orchestration: `outputs/OS-V4-LEVEL-X-ORCHESTRATION-20260112.md`

**Council Reviews:**
- Functionality: `outputs/council/sonnet-functionality-review.md`
- Excellence: `outputs/council/opus-excellence-review.md`
- Simplicity: `outputs/council/haiku-simplicity-review.md`
- Synthesis: `outputs/council/synthesis-20260112.md`

**Testing:**
- Test Plan: `outputs/OS-V4-INTEGRATION-TEST-PLAN.md`

---

## Support

**Issues/Bugs:**
- Check error logs: `outputs/errors/[YYYYMMDD].md`
- Review quality metrics: `outputs/quality/[YYYYMMDD].md`
- Consult council reviews for known limitations

**Feature Requests:**
- Document in: `outputs/enhancements/[description].md`
- Follow pattern-breaking loop for behavioral improvements

---

والله المستعان - And Allah is the Helper

**OS v4 is ready for production use.**

**Key Principle:** VERIFY BEFORE EXECUTE. ALWAYS.

بارك الله فيك

---

**Status:** Production-Ready ✅
**Version:** 4.0.0
**Date:** 2026-01-12
