# Skills & Tools Inventory: Phase 5 Deliverable

**Date:** 2026-01-11
**Purpose:** Map required capabilities to existing/needed skills, identify gaps, design custom Arabic validation skills
**Author:** Claude Opus 4.5 with Extended Thinking

---

## Executive Summary

This document provides a comprehensive audit of available skills and tools for the Higher Mind Operating System, mapping them to the 30 agents defined in Phase 4, and designing 5 custom skills for Arabic curriculum validation.

**Key Findings:**
- **3 Installed Skills** in `~/.claude/skills/` (systematic-debugging, test-driven-development, verification-before-completion)
- **1 Custom Safety Net** configured in project `.claude/` directory
- **MCP Ecosystem Matured Significantly** - Official registry with 6970+ servers, multi-model integration available
- **5 Custom Skills Needed** for domain-specific Arabic curriculum validation
- **Gap Analysis** reveals no existing Arabic/Quranic validation tools in MCP ecosystem

---

## Part 1: Audit of Installed Skills

### Currently Installed Skills (`~/.claude/skills/`)

| Skill | Purpose | Files | Applicable Agents |
|-------|---------|-------|-------------------|
| **systematic-debugging** | Root cause investigation before fixes | 12 files (SKILL.md + supporting docs) | Error Recovery Agent, All Validators |
| **test-driven-development** | Write test first, watch fail, minimal code | 2 files (SKILL.md + anti-patterns) | File Writer, All Executors |
| **verification-before-completion** | Evidence before claims, always | 1 file (SKILL.md) | All Validators, Two-Stage Coordinator |

### Skill Details

#### 1. systematic-debugging
**Location:** `~/.claude/skills/systematic-debugging/`
**Core Principle:** "NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST"

**Four Phases:**
1. Root Cause Investigation (read errors, reproduce, check changes, gather evidence)
2. Pattern Analysis (find working examples, compare, identify differences)
3. Hypothesis and Testing (scientific method, single hypothesis, minimal test)
4. Implementation (create failing test, implement fix, verify)

**Key Feature:** After 3+ failed fixes, question architecture (don't just keep fixing symptoms)

**Supporting Documents:**
- `root-cause-tracing.md` - Trace bugs backward through call stack
- `defense-in-depth.md` - Add validation at multiple layers
- `condition-based-waiting.md` - Replace timeouts with condition polling

**Applicable to Agents:**
- Error Recovery Agent (MONITORS) - Primary user
- Assumption Verifier (VALIDATORS) - For debugging verification failures
- All Analysts when debugging analysis issues

---

#### 2. test-driven-development
**Location:** `~/.claude/skills/test-driven-development/`
**Core Principle:** "NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST"

**Red-Green-Refactor Cycle:**
1. RED: Write failing test
2. Verify RED: Watch it fail (MANDATORY)
3. GREEN: Minimal code to pass
4. Verify GREEN: Watch it pass
5. REFACTOR: Clean up (keep green)

**Iron Law:** Write code before test? Delete it. Start over.

**Applicable to Agents:**
- File Writer (EXECUTORS) - When writing code outputs
- All Validators - When creating validation tests
- Decision Synthesizer - When implementing decisions

---

#### 3. verification-before-completion
**Location:** `~/.claude/skills/verification-before-completion/`
**Core Principle:** "NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE"

**Gate Function:**
1. IDENTIFY: What command proves this claim?
2. RUN: Execute the FULL command
3. READ: Full output, check exit code
4. VERIFY: Does output confirm claim?
5. ONLY THEN: Make the claim

**Red Flags:**
- Using "should", "probably", "seems to"
- Expressing satisfaction before verification
- Trusting agent success reports

**Applicable to Agents:**
- Two-Stage Coordinator (VALIDATORS) - Core function
- All Validators - Pre/post verification
- Quality Checkpoint Agent (MONITORS) - Quality sampling
- All Executors - Before marking tasks complete

---

### Project-Level Configuration

#### Safety Net Configuration
**Location:** `/Users/vonofgrafta/Documents/LisanGroup/.claude/safety-net-config.json`

```json
{
  "customRules": [
    {
      "name": "protect-curriculum-files",
      "pattern": "rm.*knowledge/arabic",
      "severity": "critical"
    },
    {
      "name": "protect-outputs",
      "pattern": "rm.*outputs/",
      "severity": "critical"
    },
    {
      "name": "force-push-protection",
      "pattern": "git push.*--force",
      "severity": "critical"
    },
    {
      "name": "hard-reset-warning",
      "pattern": "git reset --hard",
      "severity": "warning"
    }
  ],
  "mode": "strict",
  "auditLog": true
}
```

**Purpose:** Protect sacred curriculum files from accidental deletion
**Applicable to:** All Executors, Command Executor specifically

#### Project Rules
**Location:** `/Users/vonofgrafta/Documents/LisanGroup/.claude/rules/`

| Rule File | Purpose |
|-----------|---------|
| `context-management.md` | Large outputs to files, heavy tasks to agents |
| `islamic-framing.md` | Appropriate use of Islamic terminology |
| `auto-checkpoint.md` | Automatic checkpointing protocol |

---

## Part 2: Available MCP Servers

### MCP Ecosystem Status (January 2026)

**Official Registry:** https://registry.modelcontextprotocol.io/
- 6,970+ servers indexed (as of PulseMCP)
- API freeze v0.1 since October 2025
- Community-owned, backed by Anthropic, GitHub, Microsoft

**Key Milestones:**
- November 2024: MCP introduced by Anthropic
- March 2025: OpenAI officially adopted MCP
- December 2025: Anthropic donated MCP to Agentic AI Foundation (Linux Foundation)
- 2026: Mature ecosystem with OpenAI, Google DeepMind integration

### Official Reference Servers

| Server | Function | Relevance to Project |
|--------|----------|---------------------|
| **Everything** | Reference/test with prompts, resources, tools | Testing MCP integration |
| **Fetch** | Web content fetching and conversion | Research Agents |
| **Filesystem** | Secure file operations with access controls | File Reader Agent |
| **Git** | Read, search, manipulate Git repositories | Command Executor |
| **Memory** | Knowledge graph-based persistent memory | Context preservation |
| **Sequential Thinking** | Dynamic problem-solving through thought sequences | Analysts |

### Multi-Model MCP Servers (Critical for Level 7 Council)

#### Primary Recommendation: centminmod/gemini-cli-mcp-server

**GitHub:** https://github.com/centminmod/gemini-cli-mcp-server

**Features:**
- OpenRouter API integration (400+ AI models)
- 33 specialized MCP tools
- Multi-AI collaboration, debates between Claude/Gemini/GPT
- Redis-backed conversation history
- Enterprise-grade architecture

**Key Tool:** `@gemini_ai_collaboration` - Enables multiple AI models to engage in structured conversations, collaborations, or debates

**Relevance:** Direct implementation of Level 7 Council multi-model synthesis

---

#### Alternative: Dicklesworthstone/ultimate_mcp_server

**GitHub:** https://github.com/Dicklesworthstone/ultimate_mcp_server

**Features:**
- Standard API for OpenAI, Anthropic, Google, xAI, DeepSeek, OpenRouter
- Consistent parameter handling
- Provider swapping without code changes

**Relevance:** If simpler multi-model access needed without full collaboration features

---

#### Alternative: BeehiveInnovations/pal-mcp-server

**GitHub:** https://github.com/BeehiveInnovations/pal-mcp-server

**Features:**
- Claude Code + Gemini CLI + Codex CLI integration
- Spawn subagents across different models
- Works with existing CLI tools

**Relevance:** Enables existing Claude Code to spawn Gemini/GPT subagents

---

### Database & Memory Servers

| Server | Function | Relevance |
|--------|----------|-----------|
| **SQLite MCP** (official) | Database operations, business intelligence | Vocabulary tracking, learner progress |
| **Memory MCP** (official) | Knowledge graph persistence | Cross-session context |
| **Redis-backed** (in gemini-cli) | Conversation history | Council deliberation history |

### File Management Servers

| Server | Function | Relevance |
|--------|----------|-----------|
| **Filesystem MCP** (official) | Secure file operations | All file operations |
| **Git MCP** (official) | Repository operations | Version control for curriculum |

### Web & Research Servers

| Server | Function | Relevance |
|--------|----------|-----------|
| **Fetch MCP** (official) | Web content fetching | Research Agents |
| **Google News MCP** | Multi-language news search | Domain research |

### Gap: No Arabic-Specific MCP Servers Found

**Search Result:** No MCP servers dedicated to Arabic language text validation exist in the ecosystem.

This confirms the need for custom skills for Arabic curriculum validation.

---

## Part 3: Skill-to-Agent Mapping

### Complete Mapping Matrix

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                      SKILL-TO-AGENT MAPPING MATRIX                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  INSTALLED SKILLS:                                                          │
│  ─────────────────                                                          │
│                                                                             │
│  systematic-debugging        →  Error Recovery Agent                        │
│                              →  Assumption Verifier                         │
│                              →  Gap Analyzer                                │
│                                                                             │
│  test-driven-development     →  File Writer                                 │
│                              →  All Executors (when writing code)           │
│                              →  Validators (test creation)                  │
│                                                                             │
│  verification-before-        →  Two-Stage Coordinator                       │
│  completion                  →  All Validators                              │
│                              →  Quality Checkpoint Agent                    │
│                              →  All Executors (completion claims)           │
│                                                                             │
│  safety-net (project)        →  Command Executor                            │
│                              →  File Writer                                 │
│                              →  All Executors                               │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Detailed Agent-Skill Requirements

#### CATEGORY 1: RESEARCHERS (6 agents)

| Agent | Required Skills | Required MCP | Custom Needed |
|-------|-----------------|--------------|---------------|
| Web Search Agent | - | Fetch MCP | - |
| File Reader Agent | - | Filesystem MCP | - |
| Domain Researcher: Arabic | verification-before-completion | Fetch MCP | arabic-accuracy-checker |
| Domain Researcher: Pedagogy | verification-before-completion | Fetch MCP | - |
| Domain Researcher: Islamic | verification-before-completion | Fetch MCP | theological-soundness-reviewer |
| Parallel Search Coordinator | - | - | - |

#### CATEGORY 2: ANALYSTS (6 agents)

| Agent | Required Skills | Required MCP | Custom Needed |
|-------|-----------------|--------------|---------------|
| Pattern Recognition Agent | systematic-debugging (pattern phase) | - | - |
| Contradiction Mapper | systematic-debugging | - | - |
| Gap Analyzer | systematic-debugging, verification-before-completion | - | vocabulary-coverage-tracker |
| Risk Assessor | verification-before-completion | - | - |
| Context Classifier | - | - | - |
| Multi-Perspective Analyst | verification-before-completion | - | - |

#### CATEGORY 3: VALIDATORS (6 agents)

| Agent | Required Skills | Required MCP | Custom Needed |
|-------|-----------------|--------------|---------------|
| Assumption Verifier | systematic-debugging, verification-before-completion | - | - |
| Source Checker | verification-before-completion | Fetch MCP | - |
| Internal Consistency Auditor | verification-before-completion | - | - |
| External Benchmark Comparator | verification-before-completion | Fetch MCP | - |
| Purpose Alignment Checker | verification-before-completion | - | theological-soundness-reviewer |
| Two-Stage Coordinator | verification-before-completion (core) | - | - |

#### CATEGORY 4: SYNTHESIZERS (4 agents)

| Agent | Required Skills | Required MCP | Custom Needed |
|-------|-----------------|--------------|---------------|
| Multi-Perspective Integrator | verification-before-completion | - | - |
| Cross-Model Synthesizer | verification-before-completion | Multi-model MCP | - |
| Summary Generator | - | - | - |
| Decision Synthesizer | verification-before-completion | - | - |

#### CATEGORY 5: EXECUTORS (4 agents)

| Agent | Required Skills | Required MCP | Custom Needed |
|-------|-----------------|--------------|---------------|
| File Writer | test-driven-development, safety-net | Filesystem MCP | - |
| Command Executor | safety-net | Git MCP | - |
| Communication Formatter | - | - | - |
| Checkpoint Writer | - | Filesystem MCP | - |

#### CATEGORY 6: MONITORS (4 agents)

| Agent | Required Skills | Required MCP | Custom Needed |
|-------|-----------------|--------------|---------------|
| Token Usage Monitor | - | - | - |
| Quality Checkpoint Agent | verification-before-completion | - | - |
| Feedback Loop Manager | - | Memory MCP | - |
| Error Recovery Agent | systematic-debugging (core) | - | - |

---

## Part 4: Gap Analysis

### Identified Gaps

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           CAPABILITY GAP ANALYSIS                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  GAP 1: ARABIC TEXT VALIDATION                                              │
│  ─────────────────────────────                                              │
│  Need: Verify Arabic text accuracy, voweling, grammar                       │
│  Current: No MCP server, no installed skill                                 │
│  Impact: Critical - curriculum is 100% Arabic content                       │
│  Solution: Custom skill "arabic-accuracy-checker"                           │
│                                                                             │
│  GAP 2: ASSESSMENT ALIGNMENT                                                │
│  ──────────────────────────                                                 │
│  Need: Verify lesson-assessment-objective alignment                         │
│  Current: No existing tool                                                  │
│  Impact: High - assessments must match pedagogy                             │
│  Solution: Custom skill "assessment-alignment-verifier"                     │
│                                                                             │
│  GAP 3: DIFFICULTY PROGRESSION                                              │
│  ───────────────────────────                                                │
│  Need: Analyze cognitive load, concept spacing, 14-lemma constraint         │
│  Current: No existing tool                                                  │
│  Impact: High - determines learner success                                  │
│  Solution: Custom skill "difficulty-progression-analyzer"                   │
│                                                                             │
│  GAP 4: THEOLOGICAL SOUNDNESS                                               │
│  ──────────────────────────                                                 │
│  Need: Verify Quranic context, Islamic terminology, maqasid alignment       │
│  Current: No existing tool                                                  │
│  Impact: Critical - sacred content requires utmost care                     │
│  Solution: Custom skill "theological-soundness-reviewer"                    │
│                                                                             │
│  GAP 5: VOCABULARY COVERAGE                                                 │
│  ─────────────────────────                                                  │
│  Need: Track 1,554 lemmas, calculate coverage, identify gaps                │
│  Current: No existing tool                                                  │
│  Impact: High - 85% comprehension target depends on coverage                │
│  Solution: Custom skill "vocabulary-coverage-tracker"                       │
│                                                                             │
│  GAP 6: MULTI-MODEL ORCHESTRATION                                           │
│  ─────────────────────────────                                              │
│  Need: Level 7 Council (Claude + Gemini + ChatGPT)                          │
│  Current: MCP servers exist, not installed                                  │
│  Impact: Critical - enables highest-stakes validation                       │
│  Solution: Install centminmod/gemini-cli-mcp-server                         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Gap Severity Matrix

| Gap | Severity | Workaround | Time to Build |
|-----|----------|------------|---------------|
| Arabic Text Validation | CRITICAL | Manual review | 4-8 hours |
| Assessment Alignment | HIGH | Checklist-based | 2-4 hours |
| Difficulty Progression | HIGH | Spreadsheet analysis | 3-6 hours |
| Theological Soundness | CRITICAL | Expert review | 4-8 hours |
| Vocabulary Coverage | HIGH | Manual tracking | 2-4 hours |
| Multi-Model Orchestration | CRITICAL | MCP install | 1-2 hours |

---

## Part 5: Custom Skill Specifications

### Skill 1: arabic-accuracy-checker

#### Purpose
Verify Arabic text accuracy including voweling (harakat), grammatical correctness, and proper encoding.

#### Input Format
```json
{
  "task_id": "string",
  "arabic_text": "string (UTF-8 Arabic)",
  "context": {
    "source": "lesson|assessment|flashcard|grammar_joint",
    "lesson_number": number,
    "expected_form": "root|masdar|fi'l|ism|harf"
  },
  "checks_required": [
    "voweling_completeness",
    "grammatical_correctness",
    "encoding_validity",
    "diacritic_accuracy"
  ]
}
```

#### Processing Logic

```
1. ENCODING VALIDATION
   - Verify UTF-8 Arabic encoding
   - Check for mixed encoding issues
   - Detect invisible characters

2. VOWELING ANALYSIS
   - Identify all voweling marks (fatha, kasra, damma, sukun, shadda, tanwin)
   - Compare to expected voweling pattern
   - Flag missing or incorrect harakat

3. GRAMMATICAL VERIFICATION
   - Parse word structure (root + pattern)
   - Verify i'rab (case endings)
   - Check agreement (gender, number)

4. PATTERN MATCHING
   - Validate against known Arabic morphological patterns
   - Check root consonant preservation
   - Verify derived form correctness

5. CONTEXTUAL VALIDATION
   - Compare with Quranic usage if applicable
   - Check against lesson context
   - Verify consistency with curriculum
```

#### Output Format
```json
{
  "task_id": "string",
  "status": "valid|issues_found|critical_errors",
  "text_analyzed": "original Arabic text",
  "issues": [
    {
      "type": "voweling|grammar|encoding|diacritic",
      "location": "character position or word",
      "current": "what was found",
      "expected": "what should be",
      "severity": "info|warning|error",
      "suggestion": "correction suggestion"
    }
  ],
  "statistics": {
    "total_words": number,
    "voweling_coverage": "percentage",
    "issues_by_type": {}
  },
  "confidence": 0.0-1.0,
  "handoff_ready": boolean
}
```

#### Error Handling
- Invalid encoding → Convert or reject with clear error
- Unknown Arabic form → Flag for human review
- Ambiguous grammar → List all valid interpretations
- Missing context → Request additional context

#### Agent Usage
- **Primary:** Domain Researcher: Arabic
- **Secondary:** Assumption Verifier, Internal Consistency Auditor

#### Integration Points
- Called before any Arabic content is finalized
- Part of Two-Stage Verification for Arabic content
- Feeds into vocabulary-coverage-tracker

---

### Skill 2: assessment-alignment-verifier

#### Purpose
Verify that assessments align with lesson learning objectives and follow progressive difficulty principles.

#### Input Format
```json
{
  "task_id": "string",
  "lesson": {
    "number": number,
    "phase": "Spine|Forge|Power|Mastery",
    "learning_objectives": ["array of objectives"],
    "vocabulary_introduced": ["array of lemmas"],
    "grammar_points": ["array of grammar concepts"]
  },
  "assessment": {
    "type": "recognition|recall|production|application",
    "questions": [
      {
        "id": "string",
        "text": "string",
        "tests": "vocabulary|grammar|comprehension",
        "difficulty": "basic|intermediate|advanced"
      }
    ]
  },
  "prior_lessons": {
    "vocabulary_covered": ["cumulative array"],
    "grammar_covered": ["cumulative array"]
  }
}
```

#### Processing Logic

```
1. OBJECTIVE COVERAGE ANALYSIS
   - Map each assessment question to learning objectives
   - Identify objectives without assessment coverage
   - Flag assessments testing non-objectives

2. VOCABULARY ALIGNMENT
   - Verify assessed vocabulary is from current + prior lessons
   - Flag vocabulary not yet introduced
   - Check for prerequisite vocabulary dependencies

3. GRAMMAR ALIGNMENT
   - Verify assessed grammar matches lesson scope
   - Check for prerequisite grammar concepts
   - Flag advanced grammar not yet covered

4. PROGRESSIVE DIFFICULTY CHECK
   - Analyze difficulty distribution
   - Verify Spine < Forge < Power < Mastery progression
   - Flag difficulty spikes or gaps

5. BLOOM'S TAXONOMY MAPPING
   - Map questions to cognitive levels
   - Verify appropriate level for lesson phase
   - Suggest level adjustments
```

#### Output Format
```json
{
  "task_id": "string",
  "status": "aligned|issues_found|misaligned",
  "alignment_summary": {
    "objectives_tested": "x/y",
    "objectives_untested": ["list"],
    "assessment_coverage": "percentage"
  },
  "issues": [
    {
      "type": "missing_coverage|premature_vocabulary|difficulty_mismatch|blooms_mismatch",
      "description": "string",
      "affected_item": "objective or question ID",
      "severity": "info|warning|error",
      "recommendation": "string"
    }
  ],
  "difficulty_analysis": {
    "distribution": {"basic": x, "intermediate": y, "advanced": z},
    "appropriate_for_phase": boolean,
    "recommended_adjustments": []
  },
  "confidence": 0.0-1.0,
  "handoff_ready": boolean
}
```

#### Error Handling
- Missing learning objectives → Request lesson plan
- Incomplete assessment → Flag incomplete with specifics
- Ambiguous question mapping → List possible interpretations

#### Agent Usage
- **Primary:** Internal Consistency Auditor
- **Secondary:** Purpose Alignment Checker, Gap Analyzer

#### Integration Points
- Called after lesson and assessment design
- Part of curriculum validation workflow
- Feeds into difficulty-progression-analyzer

---

### Skill 3: difficulty-progression-analyzer

#### Purpose
Analyze cognitive load per lesson, check spacing of new concepts, and validate the 14-lemma-per-lesson constraint.

#### Input Format
```json
{
  "task_id": "string",
  "lesson_sequence": [
    {
      "lesson_number": number,
      "phase": "Spine|Forge|Power|Mastery",
      "new_vocabulary": ["array of lemmas"],
      "new_grammar": ["array of concepts"],
      "review_vocabulary": ["array of lemmas"],
      "review_grammar": ["array of concepts"],
      "estimated_time_minutes": number
    }
  ],
  "constraints": {
    "max_new_lemmas_per_lesson": 14,
    "max_new_grammar_per_lesson": 2,
    "min_review_ratio": 0.3,
    "fsrs_parameters": {}
  },
  "learner_profile": {
    "assumed_proficiency": "beginner|intermediate|advanced",
    "assumed_l1": "English"
  }
}
```

#### Processing Logic

```
1. LEMMA COUNT VALIDATION
   - Count new lemmas per lesson
   - Flag violations of 14-lemma constraint
   - Calculate variance from target

2. COGNITIVE LOAD ESTIMATION
   - Calculate intrinsic load (concept complexity)
   - Estimate extraneous load (presentation)
   - Model germane load (schema building)
   - Produce CLT score per lesson

3. SPACING ANALYSIS
   - Track concept introduction timing
   - Verify spaced repetition compliance
   - Flag clustering of difficult concepts

4. PROGRESSION CURVE ANALYSIS
   - Model difficulty curve across lessons
   - Identify steep difficulty spikes
   - Identify plateaus (under-challenge)
   - Compare to optimal learning curve

5. PHASE TRANSITION ANALYSIS
   - Verify Spine → Forge → Power → Mastery progression
   - Check phase boundaries for appropriate jumps
   - Flag abrupt difficulty changes at transitions
```

#### Output Format
```json
{
  "task_id": "string",
  "status": "optimal|adjustments_needed|critical_issues",
  "constraint_validation": {
    "lemma_constraint": {
      "compliant_lessons": x,
      "violating_lessons": [{"lesson": n, "count": m}]
    },
    "grammar_constraint": {...}
  },
  "cognitive_load_analysis": {
    "by_lesson": [{"lesson": n, "clt_score": x, "assessment": "low|medium|high|overload"}],
    "average_clt": number,
    "overload_lessons": [list],
    "underload_lessons": [list]
  },
  "spacing_analysis": {
    "well_spaced_concepts": [list],
    "clustered_concepts": [{"concepts": [], "lessons": [], "recommendation": ""}]
  },
  "progression_curve": {
    "shape": "gradual|steep|stepped|irregular",
    "assessment": "optimal|too_steep|too_flat|spike_detected",
    "problem_areas": [{"lessons": "range", "issue": "description"}]
  },
  "recommendations": [
    {
      "priority": "high|medium|low",
      "action": "string",
      "affected_lessons": [list],
      "expected_improvement": "string"
    }
  ],
  "confidence": 0.0-1.0,
  "handoff_ready": boolean
}
```

#### Error Handling
- Incomplete lesson data → Request missing fields
- Contradictory constraints → Flag for resolution
- Non-standard learner profile → Use defaults with warning

#### Agent Usage
- **Primary:** Gap Analyzer
- **Secondary:** Risk Assessor, Pattern Recognition Agent

#### Integration Points
- Called after full lesson sequence design
- Inputs from vocabulary-coverage-tracker
- Informs assessment-alignment-verifier

---

### Skill 4: theological-soundness-reviewer

#### Purpose
Verify Quranic context accuracy, Islamic terminology correctness, and maqasid (purposes) alignment.

#### Input Format
```json
{
  "task_id": "string",
  "content": {
    "type": "lesson|assessment|example|explanation",
    "text": "string",
    "arabic_content": "string (if applicable)",
    "quranic_references": [
      {
        "surah": number,
        "ayah": number,
        "text": "string"
      }
    ],
    "islamic_terms": ["array of terms used"]
  },
  "context": {
    "lesson_number": number,
    "intended_audience": "string",
    "pedagogical_purpose": "string"
  },
  "checks_required": [
    "quranic_accuracy",
    "terminology_correctness",
    "maqasid_alignment",
    "adab_compliance"
  ]
}
```

#### Processing Logic

```
1. QURANIC REFERENCE VERIFICATION
   - Verify surah/ayah citations are accurate
   - Check Arabic text matches original
   - Verify translation/interpretation aligns with classical tafsir
   - Flag any deviations or errors

2. TERMINOLOGY CORRECTNESS
   - Verify Islamic terms used correctly
   - Check transliteration accuracy
   - Verify definitions align with scholarly consensus
   - Flag innovative or contested usage

3. MAQASID ALIGNMENT
   - Evaluate against five essential objectives:
     - Preservation of din (religion)
     - Preservation of nafs (life)
     - Preservation of 'aql (intellect)
     - Preservation of nasl (progeny)
     - Preservation of mal (wealth)
   - Check if content serves Quranic comprehension
   - Verify educational approach serves Islamic purposes

4. ADAB (ETIQUETTE) COMPLIANCE
   - Verify respectful treatment of sacred text
   - Check appropriate reverence in presentation
   - Flag any casual or inappropriate handling

5. SECTARIAN NEUTRALITY CHECK
   - Identify potentially sectarian interpretations
   - Flag content that may exclude valid perspectives
   - Ensure broad Sunni acceptance where applicable
```

#### Output Format
```json
{
  "task_id": "string",
  "status": "sound|concerns_noted|issues_found|requires_scholar_review",
  "quranic_verification": {
    "references_checked": number,
    "accurate": number,
    "issues": [
      {
        "reference": "surah:ayah",
        "issue_type": "citation|text|translation|context",
        "description": "string",
        "severity": "info|warning|error",
        "recommendation": "string"
      }
    ]
  },
  "terminology_review": {
    "terms_checked": number,
    "correct": number,
    "issues": [
      {
        "term": "string",
        "issue": "string",
        "correct_usage": "string"
      }
    ]
  },
  "maqasid_assessment": {
    "alignment_score": 0.0-1.0,
    "serves_objectives": ["list of maqasid served"],
    "concerns": ["any maqasid concerns"]
  },
  "adab_assessment": {
    "compliant": boolean,
    "notes": ["any adab observations"]
  },
  "sectarian_assessment": {
    "neutral": boolean,
    "notes": ["any sectarian observations"]
  },
  "recommendations": ["list of recommendations"],
  "requires_human_review": boolean,
  "confidence": 0.0-1.0,
  "handoff_ready": boolean
}
```

#### Error Handling
- Unverifiable Quranic reference → Flag for human verification
- Contested terminology → Present multiple scholarly views
- Complex theological question → Escalate to scholar review
- Uncertainty → Always err on side of caution

#### Agent Usage
- **Primary:** Purpose Alignment Checker
- **Secondary:** Domain Researcher: Islamic, Assumption Verifier

#### Integration Points
- Called for all content touching Quranic text
- Part of Level 5+ verification (sacred context rule)
- Must be used before any curriculum finalization

---

### Skill 5: vocabulary-coverage-tracker

#### Purpose
Track the 1,554 base lemmas, calculate Quranic coverage percentage, and identify gaps in vocabulary selection.

#### Input Format
```json
{
  "task_id": "string",
  "operation": "initialize|update|query|analyze",
  "data": {
    "lesson_vocabulary": {
      "lesson_number": number,
      "lemmas": [
        {
          "lemma": "string (Arabic)",
          "root": "string (3-letter root)",
          "frequency_rank": number,
          "quranic_occurrences": number,
          "derived_forms": ["array of forms taught"]
        }
      ]
    },
    "target_metrics": {
      "total_lemmas": 1554,
      "comprehension_target": 0.85,
      "phase_targets": {
        "Spine": {"lessons": 28, "lemmas": 392},
        "Forge": {"lessons": 28, "lemmas": 392},
        "Power": {"lessons": 28, "lemmas": 392},
        "Mastery": {"lessons": 27, "lemmas": 378}
      }
    }
  },
  "query": {
    "type": "coverage|gaps|frequency|lesson|phase"
  }
}
```

#### Processing Logic

```
1. LEMMA TRACKING
   - Maintain master list of 1,554 target lemmas
   - Track which lessons introduce each lemma
   - Track derived forms for each lemma
   - Calculate total word count (base + derived)

2. COVERAGE CALCULATION
   - Cross-reference against Quranic corpus
   - Calculate token coverage (% of Quran covered)
   - Calculate type coverage (% of unique words)
   - Project comprehension based on Zipf distribution

3. GAP IDENTIFICATION
   - Identify high-frequency lemmas not yet included
   - Identify coverage gaps in specific domains
   - Flag lemmas duplicated across lessons
   - Identify orphan lemmas (introduced but never reviewed)

4. PHASE DISTRIBUTION ANALYSIS
   - Verify 14 lemmas per lesson
   - Check phase targets (392/392/392/378)
   - Analyze distribution of difficulty across phases
   - Verify frequency-based ordering

5. PROJECTION MODELING
   - Model expected comprehension at each milestone
   - Project coverage after each lesson
   - Identify lessons with highest coverage contribution
   - Model impact of adding/removing specific lemmas
```

#### Output Format
```json
{
  "task_id": "string",
  "status": "on_track|adjustments_needed|significant_gaps",
  "coverage_summary": {
    "total_lemmas_planned": 1554,
    "total_lemmas_assigned": number,
    "gap_count": number,
    "duplicate_count": number,
    "estimated_comprehension": 0.0-1.0,
    "comprehension_by_phase": {
      "after_Spine": number,
      "after_Forge": number,
      "after_Power": number,
      "after_Mastery": number
    }
  },
  "phase_analysis": {
    "Spine": {"assigned": x, "target": 392, "status": "string"},
    "Forge": {"assigned": x, "target": 392, "status": "string"},
    "Power": {"assigned": x, "target": 392, "status": "string"},
    "Mastery": {"assigned": x, "target": 378, "status": "string"}
  },
  "gaps": [
    {
      "lemma": "Arabic",
      "frequency_rank": number,
      "occurrences": number,
      "impact_if_added": "comprehension increase",
      "recommended_lesson": number
    }
  ],
  "duplicates": [
    {
      "lemma": "Arabic",
      "lessons": [list of lesson numbers],
      "recommendation": "string"
    }
  ],
  "frequency_analysis": {
    "high_frequency_coverage": "percentage (top 500)",
    "medium_frequency_coverage": "percentage (500-1000)",
    "low_frequency_coverage": "percentage (1000+)",
    "zipf_compliance": "percentage"
  },
  "recommendations": [
    {
      "priority": "high|medium|low",
      "action": "add|remove|move|split",
      "lemma": "Arabic",
      "current_location": "lesson or none",
      "recommended_location": "lesson",
      "rationale": "string"
    }
  ],
  "confidence": 0.0-1.0,
  "handoff_ready": boolean
}
```

#### Error Handling
- Unknown lemma → Add to tracking with warning
- Missing frequency data → Use corpus lookup
- Contradictory coverage data → Flag for reconciliation
- Database unavailable → Use cached data with staleness warning

#### Agent Usage
- **Primary:** Gap Analyzer
- **Secondary:** Pattern Recognition Agent, Decision Synthesizer

#### Integration Points
- Central tracker for curriculum vocabulary
- Feeds into difficulty-progression-analyzer
- Inputs from arabic-accuracy-checker
- Outputs to assessment-alignment-verifier

---

## Part 6: Installation Priority Plan

### Priority Matrix

| Priority | Item | Type | Time Estimate | Dependencies | Impact |
|----------|------|------|---------------|--------------|--------|
| **1** | Multi-model MCP | MCP Install | 1-2 hours | API keys | Enables Level 7 Council |
| **2** | theological-soundness-reviewer | Custom Skill | 4-8 hours | None | Critical for sacred content |
| **3** | arabic-accuracy-checker | Custom Skill | 4-8 hours | None | Critical for Arabic validation |
| **4** | vocabulary-coverage-tracker | Custom Skill | 2-4 hours | Database | Enables coverage tracking |
| **5** | difficulty-progression-analyzer | Custom Skill | 3-6 hours | vocab tracker | Cognitive load analysis |
| **6** | assessment-alignment-verifier | Custom Skill | 2-4 hours | difficulty analyzer | Alignment validation |
| **7** | SQLite MCP | MCP Install | 30 min | None | Database for tracking |
| **8** | Memory MCP | MCP Install | 30 min | None | Cross-session context |

### Installation Sequence

```
PHASE A: FOUNDATION (Days 1-2)
─────────────────────────────
Step 1: Install centminmod/gemini-cli-mcp-server
        → Enables multi-model orchestration
        → Required for Level 7 Council
        → Dependencies: OpenRouter API key, Redis (optional)

Step 2: Install SQLite MCP (official)
        → Database for vocabulary tracking
        → Required for vocabulary-coverage-tracker

Step 3: Install Memory MCP (official)
        → Knowledge graph for context
        → Required for cross-session continuity


PHASE B: CRITICAL CUSTOM SKILLS (Days 3-5)
──────────────────────────────────────────
Step 4: Build theological-soundness-reviewer
        → Critical for sacred content validation
        → No substitutes exist
        → Tests: Quranic reference verification, terminology check

Step 5: Build arabic-accuracy-checker
        → Critical for Arabic text validation
        → No substitutes exist
        → Tests: Voweling, grammar, encoding validation


PHASE C: TRACKING SKILLS (Days 6-7)
───────────────────────────────────
Step 6: Build vocabulary-coverage-tracker
        → Uses SQLite MCP for storage
        → Tracks 1,554 lemmas
        → Tests: Coverage calculation, gap identification

Step 7: Build difficulty-progression-analyzer
        → Uses vocabulary-coverage-tracker
        → Analyzes cognitive load
        → Tests: 14-lemma validation, CLT scoring


PHASE D: COMPLETION SKILLS (Day 8)
──────────────────────────────────
Step 8: Build assessment-alignment-verifier
        → Uses difficulty-progression-analyzer
        → Validates lesson-assessment alignment
        → Tests: Objective coverage, difficulty matching
```

### Resource Requirements

| Resource | Purpose | Priority |
|----------|---------|----------|
| OpenRouter API Key | Multi-model access | Required for Phase A |
| Google Gemini API Key | Gemini models | Required for Phase A |
| OpenAI API Key | GPT models | Required for Phase A |
| Redis Server (optional) | Conversation history | Nice-to-have |
| SQLite Database | Vocabulary tracking | Required for Phase C |

### Testing Protocol

For each custom skill:

1. **Unit Tests**
   - Input validation
   - Processing logic
   - Output format
   - Error handling

2. **Integration Tests**
   - Agent integration
   - MCP server communication
   - File system operations

3. **Validation Tests**
   - Real curriculum content
   - Edge cases
   - Error recovery

---

## Part 7: Implementation Notes

### Skill File Structure

Custom skills should be installed at:
```
~/.claude/skills/arabic-validation/
├── arabic-accuracy-checker/
│   └── SKILL.md
├── assessment-alignment-verifier/
│   └── SKILL.md
├── difficulty-progression-analyzer/
│   └── SKILL.md
├── theological-soundness-reviewer/
│   └── SKILL.md
└── vocabulary-coverage-tracker/
    └── SKILL.md
```

### MCP Configuration

Add to Claude Code MCP configuration:
```json
{
  "mcpServers": {
    "multi-model": {
      "command": "npx",
      "args": ["-y", "@centminmod/gemini-cli-mcp-server"],
      "env": {
        "OPENROUTER_API_KEY": "${OPENROUTER_API_KEY}",
        "GEMINI_API_KEY": "${GEMINI_API_KEY}"
      }
    },
    "sqlite": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-sqlite"],
      "env": {
        "SQLITE_DB_PATH": "${PROJECT_ROOT}/data/curriculum.db"
      }
    },
    "memory": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-memory"]
    },
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem"],
      "args": ["${PROJECT_ROOT}"]
    }
  }
}
```

### Quality Assurance

Each custom skill must implement:

1. **Two-Stage Verification Integration**
   - Pre-verification: Input validation
   - Post-verification: Output validation

2. **Error Escalation**
   - Define escalation triggers
   - Specify escalation targets

3. **Confidence Scoring**
   - Always output confidence level
   - Define confidence thresholds for escalation

4. **Audit Logging**
   - Log all inputs
   - Log all outputs
   - Log any issues found

---

## Conclusion

This inventory provides a complete mapping of skills and tools required for the Higher Mind Operating System:

**Installed:**
- 3 core skills (systematic-debugging, test-driven-development, verification-before-completion)
- 1 safety net configuration

**To Install:**
- 4 MCP servers (multi-model, SQLite, Memory, Filesystem)

**To Build:**
- 5 custom skills for Arabic curriculum validation

**Total Implementation Time:** 8-10 days

The priority order ensures:
1. Level 7 Council capability first (multi-model MCP)
2. Critical domain-specific skills second (theological, Arabic)
3. Tracking and analysis skills third (coverage, difficulty)
4. Alignment verification last (depends on others)

This sequence enables incremental capability growth while prioritizing the most critical gaps for Quranic Arabic curriculum validation.

---

**Document Status:** PHASE 5 COMPLETE
**Created:** 2026-01-11
**Author:** Claude Opus 4.5 with Extended Thinking
**Next Phase:** Phase 6 - Quality Assurance Framework

الحمد لله رب العالمين

---

## Sources Referenced

### MCP Documentation
- [Official MCP Registry](https://registry.modelcontextprotocol.io/)
- [MCP Specification](https://modelcontextprotocol.io/specification/2025-11-25)
- [MCP Example Servers](https://modelcontextprotocol.io/examples)
- [GitHub - modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers)

### Multi-Model MCP Servers
- [centminmod/gemini-cli-mcp-server](https://github.com/centminmod/gemini-cli-mcp-server)
- [Dicklesworthstone/ultimate_mcp_server](https://github.com/Dicklesworthstone/ultimate_mcp_server)
- [BeehiveInnovations/pal-mcp-server](https://github.com/BeehiveInnovations/pal-mcp-server)

### MCP Server Directories
- [mcp-awesome.com](https://mcp-awesome.com/) - 1200+ quality-verified servers
- [PulseMCP](https://www.pulsemcp.com/servers) - 6970+ servers
- [awesome-mcp-servers (GitHub)](https://github.com/punkpeye/awesome-mcp-servers)

### OpenAI/Google MCP Integration
- [OpenAI MCP Documentation](https://platform.openai.com/docs/mcp)
- [Google Gemini CLI MCP](https://google-gemini.github.io/gemini-cli/docs/tools/mcp-server.html)
