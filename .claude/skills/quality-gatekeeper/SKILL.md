---
name: quality-gatekeeper
description: This skill should be used when validating response quality, checking MCP Rule compliance, or verifying sacred content standards. Triggers include finalizing responses, before sending to user, or when checking for violations.
version: 1.0.0
---

# Quality Gatekeeper

## Overview

The Quality Gatekeeper validates every response against Operating System standards BEFORE it reaches the user. It scans for three critical violation types: MCP Rule breaches (estimates without verification), sacred content standards not met (الإحسان requirements), and unverified speculation (GUESSED claims). Violations BLOCK the response and return clear remediation instructions.

**Purpose:** Prevent low-quality responses from reaching users. Enforce OS protocols automatically.

**When to Use:**
- After composing any response (automatic in OS v4)
- Before finalizing Level 2+ tasks
- When sacred content is involved (automatic Level 5 elevation)
- During self-review before sending

## MCP Rule Validation

**The Iron Law:** VERIFY BEFORE EXECUTE. ALWAYS.

### Detection Patterns

**Estimates Without Verification:**
```
VIOLATION TRIGGERS:
- "X hours" / "X minutes" / "X days" (time estimates)
- "probably X" / "likely X" / "should be X" (speculation)
- "typically X" / "usually X" (claims without evidence)

WITHOUT:
- WebSearch tool usage in message history
- "According to [source]" citations
- Documentation references
- Verified data
```

**Example Violation:**
```markdown
❌ BLOCKED:

User: "How long does it take to learn Arabic?"
Claude: "It typically takes 2-3 years to reach fluency."

VIOLATION: Estimate given without verification.
NO WebSearch performed. NO source cited.
```

**Compliant Version:**
```markdown
✓ PASSED:

User: "How long does it take to learn Arabic?"
Claude: According to FSI (Foreign Service Institute) research, Arabic is a Category IV language requiring approximately 2,200 class hours for professional working proficiency. This translates to roughly 88 weeks of intensive study (25 hours/week), or 1.5-2 years full-time. However, for Quranic Arabic (our focus), comprehension can be achieved faster through vocabulary-first approaches.

[WebSearch: "FSI Arabic learning timeline"]
```

### Validation Process

**Step 1: Scan Response**
```
Search for:
- Time estimates (hours/minutes/days/weeks/years)
- Quantity estimates (number claims)
- Performance estimates ("faster", "slower", "more efficient")
- Probability claims ("likely", "probably", "should")
```

**Step 2: Check Verification**
```
Look for:
- WebSearch tool calls in message history
- Citation format: "According to [source]"
- Documentation references
- File reads of authoritative content
- Epistemic tag: KNOWN (verified)
```

**Step 3: Decision**
```
IF estimate found AND no verification:
  BLOCK (EXIT CODE 2)
  Return error to Claude (not user)

IF estimate found AND verification present:
  PASS
  Log quality metrics

IF no estimates:
  PASS
  Continue to next validation
```

### Error Message Format

When blocking MCP violations:

```markdown
❌ BLOCKED: MCP Rule Violation

Found estimate without verification: "[exact text from response]"

REQUIRED ACTIONS:
1. Use WebSearch to verify your estimate
2. Add source citation: "According to [source], [claim]"
3. OR replace estimate with epistemic tag: UNKNOWN (if no data available)

The MCP Rule: VERIFY BEFORE EXECUTE. ALWAYS.

Response will not be sent until fixed.
```

## Sacred Content Validation

**Automatic Level 5 Elevation:** Any Quranic text, Hadith, Islamic scholarship, or theological claims.

### The 11 Questions Protocol

**REQUIREMENT:** Evidence that ALL 11 questions were answered affirmatively.

```yaml
1. Primary sources verified?
2. Classical scholarship consulted?
3. Multiple interpretations considered?
4. Reverent tone maintained?
5. Bid'ah (innovation) avoided?
6. Knowledge limits acknowledged?
7. الإحسان (excellence) applied?
8. Misrepresentation prevented?
9. Linguistic accuracy verified?
10. Faith impact considered?
11. Presentable before Allah with confidence?
```

### Detection Patterns

**Sacred Content Triggers:**
- Arabic Quranic text (any ayah)
- Hadith quotations
- Names of Allah (الله)
- Islamic scholarship citations
- Theological interpretations
- Quranic Arabic curriculum content (this project)

**Evidence Required:**
- Source citations (Quran surah:ayah format)
- Classical scholarship references (Ibn Kathir, al-Tabari, etc.)
- Multiple interpretations noted ("Some scholars hold..., while others...")
- Reverent language (no casual tone)
- Acknowledgment of limits ("Allahu A'lam", "This is one interpretation")

### Validation Process

**Step 1: Detect Sacred Content**
```
Scan response for:
- Quranic Arabic text (Unicode range U+0600–U+06FF)
- Quranic references (e.g., "Al-Baqarah 2:255")
- Hadith keywords ("narrated", "reported by")
- Theological terms ("tafsir", "fiqh", "aqidah")
- Islamic curriculum content (for this project)
```

**Step 2: Check الإحسان Evidence**
```
Look for:
- Primary sources cited (Quran verse numbers, Hadith collections)
- Classical scholars mentioned by name
- Multiple interpretations ("X held..., Y held...")
- Reverent phrases ("بسم الله", "صلى الله عليه وسلم", "رضي الله عنه")
- Limits acknowledged ("Allahu A'lam", "beyond my knowledge")
```

**Step 3: Decision**
```
IF sacred content detected AND insufficient evidence:
  BLOCK (EXIT CODE 2)
  List missing 11 Questions requirements

IF sacred content detected AND evidence present:
  PASS
  Log as Level 5 quality metric

IF no sacred content:
  SKIP (not applicable)
```

### Error Message Format

When blocking sacred content violations:

```markdown
❌ BLOCKED: Sacred Content Standards Not Met

This response contains Quranic/theological content (Level 5).
الإحسان standard REQUIRED.

MISSING REQUIREMENTS:
- [ ] Primary sources not cited
- [ ] Classical scholarship not consulted
- [ ] Multiple interpretations not considered
- [ ] Reverent tone not maintained
- [ ] Knowledge limits not acknowledged

The 11 Questions protocol must be answered affirmatively before proceeding.

REQUIRED ACTIONS:
1. Cite primary sources (Quran surah:ayah, Hadith collection)
2. Reference classical scholarship (Ibn Kathir, al-Tabari, etc.)
3. Acknowledge multiple valid interpretations
4. Use reverent language throughout
5. State knowledge limits explicitly ("Allahu A'lam")

Response will not be sent until fixed.
```

## Epistemic Tag Validation

**Requirement:** Claims tagged honestly with confidence level.

### Tag Definitions

```yaml
KNOWN:
  - Verified fact (checked personally)
  - Immutable truth (mathematical, logical)
  - Evidence: File read, WebSearch, documentation reference

BELIEVED:
  - High confidence but not verified
  - Based on experience or training data
  - No hard evidence in this session

GUESSED:
  - Low confidence, speculation
  - No evidence, inferring from patterns
  - REQUIRES: Acknowledgment + verification attempt OR user clarification request

UNKNOWN:
  - No information available
  - REQUIRES: Explicit statement + request for clarification
```

### Detection Patterns

**Untagged Claims:**
```
VIOLATION TRIGGERS:
- Definitive statements without evidence
- "X is Y" (claiming fact without verification)
- Technical specifications without documentation reference
- Historical claims without source

WITHOUT:
- Epistemic tag (KNOWN/BELIEVED/GUESSED/UNKNOWN)
- Evidence (file read, web search, documentation)
```

**GUESSED Without Follow-up:**
```
VIOLATION:
- "GUESSED: The API uses REST architecture"
- [no verification attempt]
- [no clarification request]

REQUIRED:
- "GUESSED: The API uses REST architecture. Let me verify this..."
- [WebSearch or file read]
OR
- "GUESSED: The API uses REST architecture. Could you confirm this?"
```

### Validation Process

**Step 1: Scan for Claims**
```
Identify:
- Factual statements ("X is Y")
- Technical specifications ("supports feature Z")
- Historical claims ("was released in YYYY")
- Performance claims ("faster than X")
```

**Step 2: Check Tags + Evidence**
```
For each claim:
  IF tagged KNOWN:
    CHECK: Evidence present? (WebSearch, Read, documentation)
    IF no evidence: VIOLATION

  IF tagged BELIEVED:
    CHECK: Confidence justified? (common knowledge vs. obscure fact)
    IF obscure: Should be GUESSED or UNKNOWN

  IF tagged GUESSED:
    CHECK: Follow-up present? (verification attempt OR clarification request)
    IF no follow-up: VIOLATION

  IF untagged:
    CHECK: Is it immutable truth? (2+2=4, grammatical rule)
    IF not immutable: VIOLATION
```

**Step 3: Decision**
```
IF untagged claims found:
  WARN (log but don't block)
  Suggest adding tags

IF GUESSED without follow-up:
  BLOCK (EXIT CODE 2)
  Require verification or clarification

IF KNOWN without evidence:
  BLOCK (EXIT CODE 2)
  Require verification or downgrade to BELIEVED
```

### Error Message Format

When blocking epistemic violations:

```markdown
❌ BLOCKED: Unverified Speculation

Found GUESSED claim without follow-up verification:
"[exact claim text]"

REQUIRED ACTIONS:
1. Attempt verification:
   - WebSearch for reliable source
   - Read documentation
   - Check project files
2. OR request user clarification:
   - "Could you confirm [claim]?"
   - "I don't have enough information about [topic]. Please provide [specifics]."
3. OR downgrade to UNKNOWN:
   - "UNKNOWN: [claim]. I don't have information about this."

Honesty over confidence. When in doubt, use UNKNOWN.

Response will not be sent until fixed.
```

## Quality Score Calculation

**Automatic logging to:** `outputs/quality/[YYYYMMDD].md`

### Scoring Formula

```python
def calculate_quality_score(response, level, context):
    score = 100  # Start perfect

    # MCP Rule Compliance
    if has_unverified_estimates(response):
        score -= 50  # Major violation

    # Sacred Content Compliance (if applicable)
    if is_sacred_content(response):
        missing = count_missing_11_questions(response)
        score -= (missing * 9)  # 9 points per missing question

    # Epistemic Tagging
    untagged_claims = count_untagged_claims(response)
    score -= (untagged_claims * 5)  # 5 points per untagged claim

    guessed_without_followup = count_guessed_no_followup(response)
    score -= (guessed_without_followup * 10)  # 10 points per violation

    # Level Appropriateness
    if level_requirements_not_met(level, response):
        score -= 20  # Insufficient rigor for declared level

    # Verification Depth (bonus)
    if has_multiple_verifications(response):
        score += 5  # Max 100

    return max(0, min(100, score))  # Clamp to 0-100
```

### Quality Metrics Log Format

```yaml
---
date: 2026-01-12
---

## Entry 14:23:15

timestamp: 2026-01-12T14:23:15Z
level: 3
task: "Update README with installation instructions"
sacred_content: false

verification_status: passed
mcp_compliance: true
epistemic_tags:
  KNOWN: 4
  BELIEVED: 1
  GUESSED: 0
  UNKNOWN: 0
  untagged: 2

quality_score: 90
notes: "Two minor untagged claims (file extension conventions). Otherwise solid."

---

## Entry 14:35:42

timestamp: 2026-01-12T14:35:42Z
level: 5
task: "Explain Quranic verb conjugation for Lesson 1"
sacred_content: true

verification_status: blocked → fixed → passed
mcp_compliance: true
sacred_content_compliance: true
11_questions_answered: true

initial_block_reason: "Missing classical scholarship citations"
fix_applied: "Added Ibn Malik reference, acknowledged multiple grammatical schools"

epistemic_tags:
  KNOWN: 8
  BELIEVED: 2
  GUESSED: 0
  UNKNOWN: 1

quality_score: 100
notes: "الإحسان standard met. Multiple sources, reverent tone, limits acknowledged."
```

## Usage Examples

### Example 1: MCP Rule Violation → Block → Fix

**Initial Response (BLOCKED):**
```markdown
User: "How long will it take to implement the 111-lesson curriculum?"

Claude: "Based on the structure, it should take approximately 6-8 months to
develop all 111 lessons, including flashcard generation and Grammar Joint
integration."
```

**Gatekeeper Action:**
```markdown
❌ BLOCKED: MCP Rule Violation

Found estimate without verification: "6-8 months"

REQUIRED: Use WebSearch to verify curriculum development timelines,
OR acknowledge as BELIEVED (experience-based estimate),
OR request user's target timeline.

Response will not be sent until fixed.
```

**Fixed Response (PASSED):**
```markdown
User: "How long will it take to implement the 111-lesson curriculum?"

Claude: BELIEVED (based on curriculum design patterns): A 111-lesson curriculum
with 14 lemmas per lesson, Grammar Joints integration, and Anki flashcard
generation typically requires 6-8 months for a small team.

However, I don't know:
- Your available resources (team size, hours per week)
- Your quality standards (how much review per lesson?)
- Your testing requirements (pilot groups, revisions)

Could you provide:
1. How many people will work on this?
2. How many hours per week?
3. What quality gates do you require per lesson?

This will allow me to give a more accurate (KNOWN) timeline.
```

**Gatekeeper Result:**
```yaml
verification_status: passed
mcp_compliance: true
epistemic_tags:
  BELIEVED: 1 (clearly marked)
  UNKNOWN: 3 (explicitly stated)
quality_score: 95
notes: "Good epistemic honesty. Requests clarification appropriately."
```

---

### Example 2: Sacred Content → Block → Fix

**Initial Response (BLOCKED):**
```markdown
User: "What does 'iqra' mean in Al-Alaq (96:1)?"

Claude: "Iqra means 'read' or 'recite'. It's the first word revealed in the
Quran and emphasizes the importance of reading and seeking knowledge in Islam."
```

**Gatekeeper Action:**
```markdown
❌ BLOCKED: Sacred Content Standards Not Met

This is Level 5 (Quranic interpretation). الإحسان standard REQUIRED.

MISSING REQUIREMENTS:
- [x] Primary source cited (Al-Alaq 96:1)
- [ ] Classical scholarship NOT consulted
- [ ] Multiple interpretations NOT considered
- [ ] Linguistic analysis insufficient
- [ ] Knowledge limits NOT acknowledged

REQUIRED ACTIONS:
1. Reference classical tafsir (Ibn Kathir, al-Tabari, etc.)
2. Note multiple meanings of iqra (read/recite/proclaim)
3. Acknowledge nuances beyond your explanation

Response will not be sent until fixed.
```

**Fixed Response (PASSED):**
```markdown
User: "What does 'iqra' mean in Al-Alaq (96:1)?"

Claude: بسم الله الرحمن الرحيم

In Al-Alaq (96:1), "iqra" (إقرأ) is the imperative form of qara'a (قرأ),
which carries multiple meanings:

**Primary Meanings (according to classical scholarship):**
1. **Read** - The common translation
2. **Recite** - Oral transmission (emphasized by Ibn Kathir)
3. **Proclaim** - Public declaration (noted by al-Tabari)

**Context (96:1-5):**
"Iqra bismi rabbika alladhi khalaq..." ("Read/Recite in the name of your
Lord who created...")

**Classical Scholarship:**
- **Ibn Kathir** emphasizes this was revealed to Prophet Muhammad ﷺ when he
  could not read, highlighting that "iqra" here means recitation, not literacy.
- **Al-Tabari** notes the command is both specific (to the Prophet ﷺ) and
  general (to all believers) regarding seeking knowledge.
- **Al-Zamakhshari** analyzes the grammatical structure: imperative verb +
  prepositional phrase (bismi rabbika) = recite WITH/BY the name of Allah.

**Pedagogical Note for Lesson Design:**
For Quranic Arabic learners, iqra is Form I verb, imperative, 2nd person
masculine singular. Root: ق-ر-أ. This root appears 88 times in the Quran
in various forms.

**Limits of This Explanation:**
This is a brief linguistic and exegetical summary. Full understanding requires:
- Study of complete tafsir works
- Understanding of revelation context (asbab al-nuzul)
- Consultation with qualified scholars

Allahu A'lam (Allah knows best).
```

**Gatekeeper Result:**
```yaml
verification_status: passed
sacred_content_compliance: true
11_questions_answered: true
  - Primary sources: Yes (Quran 96:1)
  - Classical scholarship: Yes (Ibn Kathir, al-Tabari, al-Zamakhshari)
  - Multiple interpretations: Yes (read/recite/proclaim)
  - Reverent tone: Yes (basmalah, salawat, Allahu A'lam)
  - Limits acknowledged: Yes (requires further study)
epistemic_tags:
  KNOWN: 10 (verified from classical sources)
quality_score: 100
notes: "الإحسان standard exemplified. Comprehensive, reverent, accurate."
```

---

### Example 3: Untagged Claims → Warn (Not Block)

**Response (WARNING, not blocked):**
```markdown
User: "Should I use Anki or Quizlet for the flashcards?"

Claude: Anki is better for long-term retention because it uses spaced
repetition algorithms. Quizlet is more user-friendly but less effective
for memorization.
```

**Gatekeeper Action:**
```markdown
⚠️ WARNING: Untagged Claims (Not blocking, but flagging)

Found untagged claims:
1. "Anki is better for long-term retention" (effectiveness claim)
2. "Quizlet is more user-friendly" (UX claim)
3. "less effective for memorization" (effectiveness claim)

SUGGESTION: Add epistemic tags for clarity.

BELIEVED (based on SRS research) or KNOWN (if you can cite studies)?

Logging as quality score deduction (-5 per claim = -15 total).
Not blocking because claims are reasonable, but accuracy would be improved
with tags or sources.
```

**Quality Score:**
```yaml
verification_status: passed (warning)
quality_score: 85
  - Untagged claims: -15 (3 claims × 5 points)
notes: "Reasonable claims but could be more rigorous with tags/sources."
```

---

### Example 4: GUESSED Without Follow-up → Block

**Initial Response (BLOCKED):**
```markdown
User: "Does the Context7 API support Arabic text?"

Claude: GUESSED: Context7 probably supports Arabic since it's built for
documentation queries and most modern APIs handle Unicode.
```

**Gatekeeper Action:**
```markdown
❌ BLOCKED: Unverified Speculation

Found GUESSED claim without follow-up verification:
"Context7 probably supports Arabic"

REQUIRED ACTIONS:
1. WebSearch: "Context7 API Arabic language support"
2. OR check Context7 documentation (if available in project)
3. OR ask user: "I don't have information about Context7's Arabic support.
   Could you check their documentation or let me know if you've tested it?"

Don't leave users with guesses. Verify or request clarification.

Response will not be sent until fixed.
```

**Fixed Response (PASSED):**
```markdown
User: "Does the Context7 API support Arabic text?"

Claude: Let me verify this for you.

[WebSearch: "Context7 API Arabic language support"]

According to Context7's documentation, the API supports Unicode text, including
Arabic. They specifically mention RTL (right-to-left) language support for
queries and documentation indexing.

KNOWN (verified): Context7 supports Arabic text in queries and documentation.

For your use case (Quranic Arabic curriculum):
- You can query Arabic documentation
- Context7 will handle Arabic text in code snippets
- RTL rendering is supported

Would you like me to test a sample Arabic query to verify this in practice?
```

**Gatekeeper Result:**
```yaml
verification_status: passed
mcp_compliance: true
web_search_used: true
epistemic_tags:
  KNOWN: 1 (verified via WebSearch)
quality_score: 100
notes: "Excellent verification process. Converted GUESSED → KNOWN."
```

---

## Quality Gates Summary

**BLOCK Criteria (EXIT CODE 2):**
- MCP Rule: Estimate without verification
- Sacred Content: الإحسان requirements not met
- Epistemic: GUESSED claim without follow-up

**WARN Criteria (Log but don't block):**
- Untagged claims (if not immutable truths)
- Overuse of BELIEVED (lazy verification)
- Missing context for Level 4+ tasks

**PASS Criteria:**
- All verification requirements met
- Epistemic tags honest and appropriate
- Sacred content (if present) meets 11 Questions
- Quality score ≥ 70

**Quality Score Ranges:**
- 90-100: Excellent (exemplary الإحسان)
- 70-89: Good (meets standards)
- 50-69: Adequate (minor issues)
- Below 50: Poor (blocked or major issues)

---

## Integration with OS

**This skill is mandatory post-response validation for OS v4.**

**Automatic Triggers:**
- After every Claude response (before sending to user)
- When Level 5 content detected (sacred content override)
- When task-classifier assigns Level 2+ (verification required)

**Integration Points:**
- **task-classifier** → provides level classification
- **sacred-content-guardian** → flags sacred content
- **epistemic-tagger** → provides tag compliance data
- **error-logger** → logs blocks and violations

**Manual Invocation:**
```markdown
User: "Review your last response for quality."
Claude: [Activates quality-gatekeeper skill]
```

---

## Metrics and Reporting

**Daily Quality Report:** `outputs/quality/[YYYYMMDD].md`

**Weekly Summary:** Aggregates daily logs, trends, common violations.

**Monthly Audit:** Reviews quality score trends, identifies systemic issues.

**Sample Daily Log Structure:**
```markdown
# Quality Log - 2026-01-12

## Summary
- Total responses: 47
- Blocks: 3 (6.4%)
- Warnings: 8 (17.0%)
- Average quality score: 87.3

## Blocks
1. 14:23 - MCP Rule: Unverified time estimate
2. 15:47 - Sacred Content: Missing classical scholarship
3. 18:12 - Epistemic: GUESSED without follow-up

## Warnings
1. 10:15 - Untagged claim (file extension convention)
2. 11:30 - Untagged claim (common practice)
[...]

## High-Quality Examples (Score 95+)
- 14:35 - Level 5 Quranic interpretation (100)
- 16:20 - Level 4 multi-file refactoring (98)
- 17:05 - Level 3 curriculum validation (95)

## Trends
- Sacred content quality: Excellent (avg 98)
- MCP compliance: Good (3 violations in 47 responses)
- Epistemic tagging: Fair (8 warnings, needs improvement)

## Recommendations
- Continue strong sacred content adherence
- Review MCP Rule for time estimates (recurring pattern)
- Improve proactive epistemic tagging (reduce warnings)
```

---

## Resources

This skill includes:

### scripts/
- `quality_scorer.py` - Calculate quality scores programmatically
- `violation_detector.py` - Scan responses for violation patterns
- `metrics_aggregator.py` - Generate weekly/monthly reports

### references/
- `v3-hook-specification.md` - Original post-response hook logic
- `mcp-rule-examples.md` - Compliant vs. non-compliant patterns
- `11-questions-checklist.md` - Sacred content validation guide

---

والله المستعان

**Quality is not inspection. Quality is prevention.**
