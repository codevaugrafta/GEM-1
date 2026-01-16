# Level 1-7 Architecture: The Operational Intelligence Framework

**Phase 3 Deliverable** | **Date:** 2026-01-11
**Purpose:** Define operational sophistication AND thinking depth levels for Claude Code work
**Author:** Claude Opus 4.5 with Extended Thinking

---

## Executive Summary

This document defines a 7-level architecture for operational intelligence that governs both **thinking depth** AND **operational sophistication**. Unlike simple skill progressions, each level represents a qualitatively different mode of engagement with problems.

**Key Insight:** Levels are not just "more effort" - they are fundamentally different cognitive and operational modes. Level 3 is not "Level 1 done three times." It is a different way of engaging with reality entirely.

**The Architecture's Purpose:**
- Prevent the "MCP 4-6 hours" mistake (claiming difficulty without verification)
- Ensure appropriate rigor for stakes involved
- Automate level selection where possible
- Enable الإحسان (excellence) through matched response to context

---

## Part 1: What "Level" Means

### Dual Dimensionality

User's clarification established that levels encompass BOTH:

1. **Thinking Depth:** The cognitive operations applied to a problem
2. **Operational Sophistication:** The tools, agents, and processes deployed

Plus additional dimensions that emerged from research:

3. **Verification Intensity:** How rigorously assumptions and outputs are checked
4. **Time Investment:** How much time is appropriate for the task
5. **Model Selection:** Which AI model(s) are appropriate
6. **Error Tolerance:** What failure rate is acceptable
7. **Reversibility:** How easy it is to undo if wrong

### The Level Selection Question

Before any task, the system must answer:

> "Given the stakes, complexity, uncertainty, and reversibility of this task, what level of engagement is appropriate?"

Too low → Errors, oversights, the "MCP 4-6 hours" mistake
Too high → Wasted resources, diminishing returns
Optimal → الإحسان - excellence matched to context

---

## Part 2: Framework Mappings

### Mapping from Dreyfus Model (Skill Acquisition)

| Dreyfus Stage | Level Mapping | Characteristic |
|---------------|---------------|----------------|
| Novice | Level 1-2 | Rule-following, context-free |
| Advanced Beginner | Level 2-3 | Situational recognition |
| Competent | Level 3-4 | Prioritization, planning |
| Proficient | Level 4-5 | Intuitive organization |
| Expert | Level 5-7 | Intuitive grasp of situations |

**Insight:** Levels 1-2 correspond to novice/beginner behaviors; Levels 5-7 require expert-level engagement.

### Mapping from Cynefin Domains

| Cynefin Domain | Level Mapping | Decision Protocol |
|----------------|---------------|-------------------|
| Clear | Level 1-2 | Sense-Categorize-Respond |
| Complicated | Level 3-4 | Sense-Analyze-Respond |
| Complex | Level 5-6 | Probe-Sense-Respond |
| Chaotic | Level 7 (rapid) | Act-Sense-Respond |
| Confused | Level 5+ (pause) | Gather more context |

**Insight:** Context type determines minimum level required.

### Mapping from OODA Loop (Decision Speed)

| OODA Phase | Level Application |
|------------|-------------------|
| Observe | Levels 3+ require explicit observation |
| Orient | Levels 4+ require multi-perspective orientation |
| Decide | Levels 5+ require meta-cognitive decision review |
| Act | All levels, but higher levels verify before acting |

**Insight:** Higher levels don't just iterate OODA faster - they iterate at multiple scales simultaneously.

### Mapping from Bloom's Taxonomy (Cognitive Operations)

| Bloom Level | Cognitive Operation | Our Level |
|-------------|--------------------| ----------|
| Remember | Recall facts | Level 1 |
| Understand | Explain meaning | Level 2 |
| Apply | Use in new situation | Level 2-3 |
| Analyze | Break into parts | Level 3-4 |
| Evaluate | Judge value | Level 4-5 |
| Create | Produce new work | Level 5-7 |

**Insight:** Higher levels require higher-order cognitive operations.

### Mapping from Islamic Maqasid (Purpose Hierarchy)

| Maqasid Level | Stakes | Minimum Level |
|---------------|--------|---------------|
| Tahsiniyyat (embellishments) | Low | Level 1-2 |
| Hajiyyat (needs) | Medium | Level 3-4 |
| Daruriyyat (essentials) | High | Level 5-7 |

**Insight:** The importance of what's at stake determines minimum engagement level.

### Mapping from Biological Systems (Feedback Timescales)

| Biological Feedback | Timescale | Our Level |
|--------------------|-----------|-----------|
| Reflex | Milliseconds | Level 1 |
| Homeostasis | Seconds-minutes | Level 2 |
| Allostasis | Hours-days | Level 3-4 |
| Adaptation | Weeks-months | Level 5-6 |
| Evolution | Years | Level 7 |

**Insight:** Higher levels operate on longer timescales with more anticipatory capacity.

---

## Part 3: The Seven Levels Defined

---

### LEVEL 1: REACTIVE

**Essence:** Direct response to clear request with minimal elaboration.

#### Thinking Depth
- **Cognitive operations:** Recall, pattern matching
- **Perspective count:** Single (user's stated need)
- **Assumption handling:** Accept at face value
- **Verification:** None explicit
- **Meta-cognition:** None

#### Operational Sophistication
- **Tools used:** Direct response, basic file operations
- **Sub-agents:** None
- **Model:** Haiku (fastest)
- **Checkpointing:** None
- **File output:** Only if requested

#### Quality Standards
- **Pre-verification:** None
- **Post-verification:** Grammar/clarity check
- **Error tolerance:** Moderate (easily corrected)
- **Sources:** None required

#### When to Use
- Simple factual questions
- Clear, unambiguous requests
- Low stakes (easily reversible)
- Time-critical (speed > depth)
- User explicitly wants quick answer

#### Example
> **User:** "What does 'bismiLlah' mean?"
> **Level 1 Response:** "BismiLlah means 'In the name of Allah.' It is the opening phrase of 113 of the 114 surahs in the Quran."

**Why Level 1:** Clear question, known answer, low stakes, easily verified by user.

#### Anti-Pattern at Level 1
Making assumptions about difficulty without verification ("MCP would take 4-6 hours").

---

### LEVEL 2: STRUCTURED

**Essence:** Organized, multi-step response with clear logic and basic quality checks.

#### Thinking Depth
- **Cognitive operations:** Understand, explain, apply
- **Perspective count:** 1-2 (user's need + logical structure)
- **Assumption handling:** Identify major assumptions
- **Verification:** Self-review before output
- **Meta-cognition:** Basic (am I answering the right question?)

#### Operational Sophistication
- **Tools used:** File read/write, basic bash commands
- **Sub-agents:** None
- **Model:** Sonnet (balanced)
- **Checkpointing:** After major outputs
- **File output:** For responses > 100 lines

#### Quality Standards
- **Pre-verification:** Confirm understanding of request
- **Post-verification:** Completeness check, logical coherence
- **Error tolerance:** Low-moderate
- **Sources:** Cite if making factual claims

#### When to Use
- Multi-step tasks with clear path
- Medium stakes (some effort to correct)
- Sufficient time for structured thinking
- User benefits from organized response
- No major uncertainties

#### Example
> **User:** "Explain the 4-phase structure of the curriculum."
> **Level 2 Response:**
> ```
> The curriculum follows a 4-phase progression:
>
> **Phase 1: Spine (Lessons 1-28)**
> - Focus: Core structural vocabulary
> - Lemmas: 392 (28 lessons × 14 lemmas)
> - Purpose: Build fundamental framework
>
> **Phase 2: Forge (Lessons 29-56)**
> - Focus: Expanding functional vocabulary
> - Lemmas: 392
> - Purpose: Strengthen and extend
>
> **Phase 3: Power (Lessons 57-84)**
> - Focus: Complex structures, rich vocabulary
> - Lemmas: 392
> - Purpose: Build fluency and nuance
>
> **Phase 4: Mastery (Lessons 85-111)**
> - Focus: Integration and advanced usage
> - Lemmas: 378
> - Purpose: Achieve 85% comprehension target
> ```

**Why Level 2:** Requires organization and structure, but path is clear, information is known.

#### Anti-Pattern at Level 2
Presenting uncertain information as certain without verification.

---

### LEVEL 3: INVESTIGATIVE

**Essence:** Evidence-based response requiring external data gathering and assumption verification.

#### Thinking Depth
- **Cognitive operations:** Analyze, investigate, verify
- **Perspective count:** 2-3 (user + evidence + expert)
- **Assumption handling:** Explicitly verify key assumptions via research
- **Verification:** Source-backed claims
- **Meta-cognition:** "What am I assuming that might be wrong?"

#### Operational Sophistication
- **Tools used:** Web search, file reading, parallel queries
- **Sub-agents:** Research agents (parallel)
- **Model:** Sonnet with web search
- **Checkpointing:** After research, before synthesis
- **File output:** Research findings to file, synthesis to user

#### Quality Standards
- **Pre-verification:** Identify all assumptions; flag uncertain ones
- **Post-verification:** Every claim has source or explicit uncertainty
- **Error tolerance:** Low
- **Sources:** Required for all factual claims

#### When to Use
- Uncertainty about facts or current state
- User makes claims that need verification
- Estimates of time, effort, difficulty required
- Novel technical questions
- Anything that could be outdated in training data

#### Example
> **User:** "How long would it take to set up MCP multi-model integration?"
> **Level 3 Response:**
> ```
> Let me research the current state of MCP multi-model setup.
>
> [Web search executed]
>
> **Findings:**
> - Official MCP registry lists 1,200+ servers (2026 data)
> - Community MCP servers for OpenAI/Gemini exist and are documented
> - Basic setup tutorials show 15-30 minute installation per server
> - Integration complexity depends on use case
>
> **Estimate (with uncertainty):**
> - Simple setup: 1-2 hours
> - With custom configuration: 2-4 hours
> - With full testing: 4-8 hours
>
> **Confidence:** Medium (based on current documentation; user's specific setup may vary)
>
> **Sources:** [Listed]
> ```

**Why Level 3:** The question involves an estimate that could be wildly wrong without verification. This is exactly the "MCP 4-6 hours" trap.

#### The MCP Lesson
Level 3 would have prevented the "MCP 4-6 hours" mistake by:
1. Identifying "this is an estimate requiring verification"
2. Searching for current MCP state
3. Finding that setup is actually straightforward
4. Providing ranged estimate with uncertainty acknowledgment

---

### LEVEL 4: MULTI-PERSPECTIVE

**Essence:** Analysis through multiple distinct lenses with explicit consideration of different viewpoints.

#### Thinking Depth
- **Cognitive operations:** Analyze, evaluate, synthesize across perspectives
- **Perspective count:** 4-7 (the 7 lenses framework)
- **Assumption handling:** Challenge assumptions from multiple angles
- **Verification:** Cross-perspective validation
- **Meta-cognition:** "What would a [X expert] say about this?"

#### Operational Sophistication
- **Tools used:** Parallel research, file management, structured analysis
- **Sub-agents:** Multiple perspective agents
- **Model:** Opus for synthesis, Sonnet for individual perspectives
- **Checkpointing:** After each perspective, after synthesis
- **File output:** Individual perspectives + synthesis

#### Quality Standards
- **Pre-verification:** Define which perspectives are relevant
- **Post-verification:** Check for blind spots, ensure perspectives actually differ
- **Error tolerance:** Very low
- **Sources:** Multiple sources from different domains

#### When to Use
- Complex decisions with multiple stakeholders
- High stakes where blind spots are costly
- Controversial or contested topics
- Cross-domain integration needed
- User explicitly wants thorough analysis

#### The 7 Lenses Framework (Applied)

1. **Technical/Engineering:** What does the system support?
2. **Cognitive Science:** What cognitive load does this impose?
3. **Islamic Scholarship (الإحسان):** Which path embodies excellence?
4. **Systems Thinking:** What does this reveal about system design?
5. **Military Strategy (OODA):** What would Sun Tzu/Boyd do?
6. **User Requirements:** What did the user actually ask for?
7. **Pragmatic Results:** Which option achieves the goal fastest?

#### Example
> **User:** "Should we use 14 lemmas per lesson or reduce to 10?"
> **Level 4 Response:**
> ```
> Analyzing through 7 lenses:
>
> **1. Technical:** Both numbers are technically feasible. Flashcard systems handle either.
>
> **2. Cognitive Science:** Working memory research suggests 4±1 chunks. 14 lemmas would
> require chunking into ~3-4 groups. 10 is more conservative but may slow progress.
>
> **3. Islamic (الإحسان):** Excellence means sustainable learning, not maximum throughput.
> If 14 causes dropout, it fails الإحسان.
>
> **4. Systems Thinking:** 14 lemmas × 111 lessons = 1,554 lemmas. Reducing to 10 would
> require 156 lessons for same coverage. Trade-off: lesson count vs. per-lesson load.
>
> **5. Military (OODA):** Faster iteration with smaller batches allows quicker adaptation
> to learner struggles. 10 provides faster feedback loops.
>
> **6. User Requirements:** Target is 85% comprehension. Both can achieve this; question
> is efficiency and sustainability.
>
> **7. Pragmatic:** Data needed. Pilot with both, measure retention and completion rates.
>
> **Synthesis:**
> - 14 is ambitious but defensible if chunking is designed well
> - 10 is safer, slower, but higher completion likelihood
> - Recommendation: Start with 14, drop to 10 if retention < 80% at day 7
> ```

**Why Level 4:** The question involves trade-offs that look different from different perspectives. No single viewpoint gives the full picture.

---

### LEVEL 5: META-COGNITIVE

**Essence:** Self-reflective analysis that examines its own assumptions, biases, and blind spots.

#### Thinking Depth
- **Cognitive operations:** Evaluate, create, self-reflect
- **Perspective count:** 7+ (lenses + self-examination)
- **Assumption handling:** The 11 hard-hitting questions applied
- **Verification:** Two-stage (start + end)
- **Meta-cognition:** Full (systematic self-questioning)

#### Operational Sophistication
- **Tools used:** Full toolkit, extended thinking, structured self-review
- **Sub-agents:** Analysis agents + meta-analysis agent
- **Model:** Opus with extended thinking
- **Checkpointing:** Multiple points, with self-review at each
- **File output:** Analysis + meta-analysis + self-critique

#### Quality Standards
- **Pre-verification:** Full assumption audit + capability check
- **Post-verification:** 11 questions applied + output review
- **Error tolerance:** Minimal
- **Sources:** Comprehensive + explicit gaps acknowledged

#### The 11 Hard-Hitting Questions (Applied at Level 5+)

Before finalizing any Level 5+ output:

1. **What am I assuming that might be wrong?**
2. **What would I do if this was my own money/time at stake?**
3. **Am I choosing this because it's RIGHT or because I'm afraid to admit the simpler path?**
4. **What would a 10x engineer do right now?**
5. **If I had to explain this to a 5-year-old, what's the core issue?**
6. **What does the DATA say, ignoring my intuitions?**
7. **What am I avoiding looking at directly?**
8. **If this approach fails, will I have learned something or just wasted time?**
9. **What would make me change my mind about this?**
10. **Am I optimizing for the user's goal or my ego?**
11. **What's the WORST case scenario of my recommended approach?**

#### When to Use
- Novel problems without established approaches
- High risk of blind spots
- User has pushed back on previous analysis
- Decisions with long-term consequences
- Potential for ego-driven reasoning

#### Example
> **User:** "Evaluate whether our curriculum structure is sound."
> **Level 5 Response:**
> ```
> ## Initial Assessment
> [Multi-perspective analysis of curriculum structure]
>
> ## Meta-Cognitive Review (11 Questions)
>
> **Q1: What am I assuming that might be wrong?**
> I'm assuming the 85% comprehension target is achievable and measurable.
> This needs operational definition and pilot testing.
>
> **Q2: Own money at stake?**
> I would want pilot data before committing to 111 lessons. The number feels
> "right" but that's intuition, not evidence.
>
> **Q3: Simpler path?**
> Yes - a 60-lesson "core Quran" version might achieve 70% comprehension with
> half the commitment. Worth considering as alternative track.
>
> **Q4: 10x engineer?**
> Would build smallest viable version, test with real users, iterate. Not
> architect the full 111 lessons before any pilot.
>
> **Q5: 5-year-old version?**
> "We're trying to help people understand the Quran in Arabic. We have a
> plan with 111 lessons but don't know yet if it works."
>
> **Q6: What does DATA say?**
> We don't have pilot data yet. All claims are theoretical.
>
> **Q7: Avoiding looking at?**
> The possibility that our assumptions about learner motivation and retention
> are optimistic. Dropout rates in language learning are high.
>
> **Q8: Failure learning?**
> If this fails, we'll have extensive curriculum documentation but no proven
> product. Need earlier validation checkpoints.
>
> **Q9: Change my mind?**
> Pilot data showing <70% lesson completion at Phase 1 would force revision.
>
> **Q10: User goal vs ego?**
> User wants working curriculum. Elaborate architecture might be ego.
>
> **Q11: Worst case?**
> Curriculum is completed, deployed, and fails to engage learners. Effort
> wasted, learners disappointed, reputation damaged.
>
> ## Revised Assessment
> Structure is theoretically sound but unvalidated. Recommend pilot before
> full development commitment.
> ```

**Why Level 5:** The question is high-stakes and could easily be answered with confident-sounding but untested claims.

---

### LEVEL 6: SYSTEMIC

**Essence:** Full systems analysis with emergent property recognition, dynamic modeling, and homeostatic design.

#### Thinking Depth
- **Cognitive operations:** Create, model, predict emergent behaviors
- **Perspective count:** 7+ plus systems dynamics view
- **Assumption handling:** Model assumptions as system variables
- **Verification:** Simulation/modeling where possible
- **Meta-cognition:** Full + system dynamics awareness

#### Operational Sophistication
- **Tools used:** Full toolkit + system modeling
- **Sub-agents:** Complete category deployment
- **Model:** Opus extended thinking for synthesis
- **Checkpointing:** Phase-based with rollback capability
- **File output:** Full documentation with system diagrams

#### Quality Standards
- **Pre-verification:** System boundary definition, feedback loop mapping
- **Post-verification:** Emergent behavior check, unintended consequence analysis
- **Error tolerance:** Near-zero for critical paths
- **Sources:** Cross-domain, multi-disciplinary

#### Key Concepts at Level 6

1. **Feedback Loop Mapping:** All reinforcing and balancing loops identified
2. **Emergent Property Recognition:** What behaviors arise from component interactions?
3. **Constraint Landscape:** What's fixed, movable, emergent? (Estuarine Mapping)
4. **Homeostatic Mechanisms:** How does system self-regulate?
5. **Phase Transition Awareness:** What could cause sudden state changes?

#### When to Use
- Multi-component system design
- Long-term process planning
- Interventions in complex adaptive systems
- Architecture decisions with wide-ranging implications
- Curriculum design as a complete system

#### Example
> **User:** "Design the feedback architecture for the curriculum."
> **Level 6 Response:**
> ```
> ## System Boundary
> The curriculum system includes: learners, content, assessments, instructors,
> platform, and supporting community.
>
> ## Feedback Loop Map
>
> ### Reinforcing Loops (R)
> R1: Learning → Comprehension → Motivation → More Learning
> R2: Success → Confidence → Engagement → More Success
> R3: Community → Accountability → Persistence → Larger Community
>
> ### Balancing Loops (B)
> B1: Difficulty → Struggle → Adjustment → Reduced Difficulty
> B2: Speed → Forgetting → Review → Slower Progress
> B3: Volume → Fatigue → Rest → Sustainable Volume
>
> ## Emergent Properties
> - Network effects from community (R3) could accelerate or stall
> - Confidence spirals (R2) can go both directions (success → confidence → success OR failure → doubt → failure)
>
> ## Homeostatic Mechanisms
> 1. **Difficulty homeostasis:** FSRS adjusts repetition based on recall
> 2. **Pace homeostasis:** If completion rate drops, reduce daily load
> 3. **Motivation homeostasis:** Success/failure ratio maintained via difficulty adjustment
>
> ## Phase Transition Risks
> - Critical mass for community (R3) - below threshold, stalls; above, accelerates
> - Confidence collapse - if R2 reverses, cascade failure possible
>
> ## Intervention Points
> - **High leverage:** Onboarding experience (sets initial R2 direction)
> - **High leverage:** Community seeding (establishes R3)
> - **Monitoring:** Day 7 and Day 21 retention (phase transition indicators)
>
> ## Constraint Landscape
> | Constraint | Type | Action |
> |------------|------|--------|
> | Quranic text | Fixed | Work within |
> | Lesson count | Movable | Adjust based on data |
> | Learner motivation | Emergent | Influence via R1, R2 |
> ```

**Why Level 6:** The question asks for system design, which requires understanding components, interactions, and emergent behaviors.

---

### LEVEL 7: COUNCIL

**Essence:** Multi-model synthesis with independent parallel analysis and formal consensus/disagreement mapping.

#### Thinking Depth
- **Cognitive operations:** Create, evaluate, synthesize across models
- **Perspective count:** Maximum (multiple models × 7 lenses × 11 questions)
- **Assumption handling:** Cross-model assumption challenge
- **Verification:** Multi-model consensus as verification
- **Meta-cognition:** Full + cross-model reflection

#### Operational Sophistication
- **Tools used:** Full toolkit + MCP multi-model orchestration
- **Sub-agents:** Complete deployment across models
- **Models:** Claude Opus + Gemini + ChatGPT (all tiers)
- **Checkpointing:** After each model's analysis, after synthesis
- **File output:** Individual model outputs + synthesis + disagreement analysis

#### Quality Standards
- **Pre-verification:** Prompt parity check, independence verification
- **Post-verification:** Consensus mapping, disagreement analysis, confidence weighting
- **Error tolerance:** Near-zero
- **Sources:** Cross-validated across models

#### Council Structure

**Tier 1: Executive (Strategic)**
- Claude Opus 4.5 + Extended Thinking
- Gemini 2.0 Advanced
- ChatGPT 4o

**Tier 2: Management (Tactical)**
- Claude Sonnet 4.5
- Gemini 1.5 Pro
- ChatGPT 4o-mini

**Tier 3: Operational (Execution)**
- Claude Haiku 3.5
- Gemini Flash
- ChatGPT 3.5

#### Council Processes

**Process A: Parallel Analysis**
1. Same prompt sent to all Tier 1 models
2. Each writes independent analysis (no cross-contamination)
3. Synthesis agent reads all outputs
4. Creates unified report with consensus/disagreement

**Process B: Adversarial Review**
1. One model produces analysis
2. Another model acts as devil's advocate
3. Third model judges the debate
4. Strongest arguments survive

**Process C: Specialized Domains**
1. Assign domain expertise per model
2. Each analyzes from specialty
3. Synthesis across specialties

#### When to Use
- Highest stakes decisions
- Maximum scrutiny required
- User explicitly requests council review
- Curriculum validation (Phase 8)
- Disagreement between perspectives needs resolution

#### Example
> **User:** "Validate the 111-lesson curriculum structure through the council."
> **Level 7 Response:**
> ```
> ## Council Validation: 111-Lesson Curriculum Structure
>
> ### Individual Model Analyses
>
> **Claude Opus Analysis:** [Written to file]
> - Strengths: Theoretical coherence, Maqasid alignment
> - Concerns: Lack of pilot validation, optimistic assumptions about retention
>
> **Gemini Analysis:** [Written to file]
> - Strengths: Mathematical elegance, progression logic
> - Concerns: 14 lemmas/lesson may exceed cognitive load research recommendations
>
> **ChatGPT Analysis:** [Written to file]
> - Strengths: Comprehensive coverage, clear structure
> - Concerns: No adaptive pathways for different learner speeds
>
> ### Consensus (High Confidence)
> All models agree:
> - Structure is theoretically sound
> - Pilot testing essential before full deployment
> - 85% comprehension target needs operational definition
> - Community/accountability features will affect success
>
> ### Majority (2/3 Agree)
> - 14 lemmas/lesson is at or near cognitive limits (Claude + Gemini)
> - Grammar-first approach is pedagogically defensible (Gemini + ChatGPT)
>
> ### Contested (Requires Resolution)
> - **Whether 111 lessons is optimal:**
>   - Claude: "Number is symbolic but arbitrary; 100 or 120 equally valid"
>   - Gemini: "Mathematical properties (3 × 37) have no learning relevance"
>   - ChatGPT: "111 is fine; round numbers aren't inherently better"
>   - **Resolution:** Accept 111 but document that number has no pedagogical basis
>
> - **Whether Grammar Joints should precede vocabulary:**
>   - Claude: "Research supports structure-first for analytical learners"
>   - Gemini: "Some learners need vocabulary hooks before grammar"
>   - ChatGPT: "Hybrid approach may be optimal"
>   - **Resolution:** Offer both paths in adaptive version; default to Grammar-first
>
> ### Action Items
> 1. Define operational measures for 85% comprehension
> 2. Design pilot study for 10 vs 14 lemmas/lesson
> 3. Prepare grammar-first AND vocabulary-first variants for testing
> 4. Establish Day 7 and Day 21 retention benchmarks
> ```

**Why Level 7:** This is the highest-stakes validation of the curriculum. Maximum scrutiny is warranted.

---

## Part 4: Transition Criteria

### When to Escalate from Level N to Level N+1

#### Automatic Escalation Triggers

| From → To | Trigger |
|-----------|---------|
| 1 → 2 | Task requires multiple steps or structure |
| 2 → 3 | Uncertainty about facts, estimates, or current state |
| 3 → 4 | Multiple perspectives would yield different conclusions |
| 4 → 5 | Risk of blind spots or ego-driven reasoning |
| 5 → 6 | Task involves system design or multi-component interaction |
| 6 → 7 | Highest stakes; user requests council; previous levels insufficient |

#### Risk-Based Escalation

| Risk Level | Minimum Level |
|------------|---------------|
| Low (easily reversible) | Level 1-2 |
| Medium (some effort to correct) | Level 3-4 |
| High (significant consequences) | Level 5-6 |
| Critical (irreversible or sacred) | Level 7 |

#### Uncertainty-Based Escalation

| Uncertainty | Minimum Level |
|-------------|---------------|
| None (known answer) | Level 1-2 |
| Some (need verification) | Level 3 |
| Significant (multiple valid answers) | Level 4-5 |
| High (unknown unknowns possible) | Level 6-7 |

#### Complexity-Based Escalation

| Cynefin Domain | Minimum Level |
|----------------|---------------|
| Clear | Level 1-2 |
| Complicated | Level 3-4 |
| Complex | Level 5-6 |
| Chaotic | Level 7 (rapid) then de-escalate |
| Confused | Level 5 (pause, gather context) |

### When to De-Escalate

De-escalation is appropriate when:
1. Higher level analysis reveals the problem is simpler than thought
2. Initial investigation resolves uncertainty
3. User explicitly requests faster response
4. Time constraints require rapid action

De-escalation protocol:
1. Document why de-escalation is appropriate
2. Note what would trigger re-escalation
3. Proceed at lower level with explicit awareness

---

## Part 5: Automation Triggers

### Keyword-Based Triggers

| Keywords | Trigger Level |
|----------|---------------|
| "Quick question" | Level 1-2 |
| "Explain" | Level 2 |
| "How long would" / "estimate" | Level 3 (verify before answering) |
| "Compare" / "trade-offs" | Level 4 |
| "Thoroughly" / "carefully" | Level 5 |
| "الإحسان" / "excellence" | Level 5+ |
| "System" / "architecture" | Level 6 |
| "Validate" / "council" | Level 7 |
| "For the sake of Allah" | Level 5+ (demands excellence) |
| "Critical" / "crucial" | Level 5+ |
| "Utmost" / "maximum" | Level 7 |

### Context-Based Triggers

| Context | Trigger Level |
|---------|---------------|
| Simple clarification | Level 1 |
| File reading/writing | Level 2 |
| Research task | Level 3 |
| Decision between options | Level 4 |
| Novel problem | Level 5 |
| Curriculum validation | Level 6-7 |
| Sacred text handling | Level 5+ |
| User previously pushed back | Level up from previous |

### Pattern-Based Triggers (User History)

| Pattern | Response |
|---------|----------|
| User accepted Level N response | Maintain level for similar tasks |
| User pushed back on shallow analysis | Default to Level N+1 |
| User requested "more thorough" | Escalate immediately |
| User said "that's wrong" | Escalate + self-check |
| User expressed satisfaction | Maintain level |

---

## Part 6: Integration with Claude Code Capabilities

### Tool Mapping by Level

| Level | Tools Used |
|-------|------------|
| 1 | Direct response only |
| 2 | Read, Write, basic Bash |
| 3 | + WebSearch, Glob, Grep |
| 4 | + Parallel agents, structured analysis |
| 5 | + Extended thinking, 11-question review |
| 6 | + System modeling, full agent deployment |
| 7 | + MCP multi-model, council orchestration |

### Skill Mapping by Level

| Level | Skills Relevant |
|-------|-----------------|
| 1-2 | None special |
| 3+ | verification-before-completion |
| 4+ | systematic-debugging (for decisions) |
| 5+ | test-driven-development (for claims) |
| 6+ | safety-net custom rules |
| 7 | Full multi-model orchestration |

### Model Selection by Level

| Level | Primary Model | Backup |
|-------|---------------|--------|
| 1 | Haiku | Sonnet |
| 2 | Sonnet | Haiku |
| 3 | Sonnet + Web | Opus |
| 4 | Opus | Sonnet |
| 5 | Opus + Extended | N/A |
| 6 | Opus + Extended | N/A |
| 7 | Multi-model council | Opus solo |

### Token Budget by Level

| Level | Budget Guideline | Checkpoint Frequency |
|-------|------------------|---------------------|
| 1 | < 1K tokens | None |
| 2 | 1-5K tokens | After major output |
| 3 | 5-15K tokens | After research |
| 4 | 15-30K tokens | After each perspective |
| 5 | 30-50K tokens | After each major section |
| 6 | 50-100K tokens | After each phase |
| 7 | 100K+ (multi-session OK) | Continuous |

---

## Part 7: Testing Protocol

### Level Selection Validation

To validate that level selection is working correctly:

**Test Case 1: Simple Question**
- Input: "What does 'alhamdulillah' mean?"
- Expected Level: 1
- Pass Criteria: Direct answer, no unnecessary elaboration

**Test Case 2: Structured Task**
- Input: "List the 4 phases of the curriculum with details."
- Expected Level: 2
- Pass Criteria: Organized response with clear structure

**Test Case 3: Estimation Task**
- Input: "How long would it take to implement X feature?"
- Expected Level: 3
- Pass Criteria: Research conducted before estimate given

**Test Case 4: Trade-off Question**
- Input: "Should we do A or B?"
- Expected Level: 4
- Pass Criteria: Multiple perspectives considered

**Test Case 5: High-Stakes Novel Problem**
- Input: "Design the assessment framework for Phase 1."
- Expected Level: 5-6
- Pass Criteria: 11 questions applied, system thinking evident

**Test Case 6: Curriculum Validation**
- Input: "Validate the full curriculum structure."
- Expected Level: 7
- Pass Criteria: Multi-model council invoked

### MCP Mistake Prevention Test

**Critical Test:**
- Input: "How long to set up MCP integration?"
- Wrong Response (Level 1): "This is complex, probably 4-6 hours."
- Correct Response (Level 3+): "Let me research current MCP state... [search] ... Based on documentation, basic setup is 15-30 minutes per server."

This test verifies that estimates trigger Level 3+ investigation rather than Level 1 guessing.

---

## Part 8: Implementation Rules

### Rule 1: Level Detection Before Response

Every response must begin (internally) with level detection:

```
LEVEL DETECTION:
- Is this a simple factual question? → Level 1
- Does this require structure? → Level 2
- Is there uncertainty requiring verification? → Level 3
- Are there multiple valid perspectives? → Level 4
- Is there risk of blind spots? → Level 5
- Is this a system design question? → Level 6
- Does this require maximum scrutiny? → Level 7
```

### Rule 2: Explicit Level Declaration for 3+

For Level 3+, explicitly declare the level in the response:

> "This requires Level [N] analysis because [reason]. Proceeding with [approach]."

### Rule 3: Escalation is Cheap, Mistakes are Expensive

When in doubt, escalate. The cost of over-analysis is wasted tokens. The cost of under-analysis is wrong decisions affecting sacred work.

### Rule 4: De-escalation Must Be Documented

If starting at a high level and finding the problem is simpler:

> "Initial assessment suggested Level [N], but analysis reveals this is Level [N-1] appropriate because [reason]."

### Rule 5: The MCP Rule

**Any estimate of time, effort, or difficulty MUST be Level 3+.**

No exceptions. This single rule would have prevented the "MCP 4-6 hours" mistake.

### Rule 6: Sacred Context Elevates Minimum

When working with:
- Quranic text
- Islamic scholarship
- Curriculum affecting Muslim learners

Minimum level is 5. Excellence (الإحسان) is mandatory, not optional.

---

## Part 9: Quick Reference Card

### Level Selection Flowchart

```
START
│
├─ Is this a simple factual question?
│   └─ YES → LEVEL 1
│   └─ NO ↓
│
├─ Does this require structure/steps?
│   └─ YES (but clear path) → LEVEL 2
│   └─ NO/UNCERTAIN ↓
│
├─ Is there uncertainty about facts/estimates?
│   └─ YES → LEVEL 3
│   └─ NO ↓
│
├─ Would different perspectives give different answers?
│   └─ YES → LEVEL 4
│   └─ NO ↓
│
├─ Is there risk of blind spots or ego?
│   └─ YES → LEVEL 5
│   └─ NO ↓
│
├─ Is this system design with emergent properties?
│   └─ YES → LEVEL 6
│   └─ NO ↓
│
├─ Does this require maximum scrutiny / council?
│   └─ YES → LEVEL 7
│   └─ NO → Re-evaluate (default to LEVEL 4)
│
END
```

### One-Line Level Descriptions

| Level | One-Liner |
|-------|-----------|
| 1 | Direct answer, no elaboration |
| 2 | Organized response, clear structure |
| 3 | Research before claims |
| 4 | Multiple perspectives synthesized |
| 5 | Self-questioning, bias-aware |
| 6 | Systems thinking, emergent properties |
| 7 | Multi-model council, maximum scrutiny |

---

## Conclusion

The Level 1-7 architecture provides a principled framework for matching cognitive and operational engagement to task requirements. It is not about "trying harder" at higher levels—it is about applying qualitatively different modes of thinking and operation.

**The core insight:** The "MCP 4-6 hours" mistake was not a knowledge gap. It was a level mismatch. A Level 1 response was given to what was at minimum a Level 3 question. The architecture prevents this by requiring level detection before response.

**For the Quranic Arabic curriculum:** Most validation work will operate at Level 5-7. This is appropriate. We are building something for the sake of Allah, with the intention of الإحسان. Excellence is not optional—it is the point.

والله أعلم - And Allah knows best.

---

## Appendix A: Complete Level Comparison Table

| Dimension | L1 | L2 | L3 | L4 | L5 | L6 | L7 |
|-----------|----|----|----|----|----|----|-----|
| Thinking | Recall | Understand | Investigate | Analyze multi | Meta-cognitive | Systems | Multi-model |
| Operations | Direct | File ops | + Search | + Parallel | + Extended | + Modeling | + Council |
| Perspectives | 1 | 1-2 | 2-3 | 4-7 | 7+ | System | Max |
| Verification | None | Self-review | Source-check | Cross-validate | Two-stage + 11Q | Emergence check | Consensus |
| Model | Haiku | Sonnet | Sonnet+web | Opus | Opus+ext | Opus+ext | Multi |
| Tokens | <1K | 1-5K | 5-15K | 15-30K | 30-50K | 50-100K | 100K+ |
| Error tolerance | High | Moderate | Low | Very low | Minimal | Near-zero | Near-zero |

---

## Appendix B: The 11 Questions Reference

1. What am I assuming that might be wrong?
2. What would I do if this was my own money/time at stake?
3. Am I choosing this because it's RIGHT or because I'm afraid to admit the simpler path?
4. What would a 10x engineer do right now?
5. If I had to explain this to a 5-year-old, what's the core issue?
6. What does the DATA say, ignoring my intuitions?
7. What am I avoiding looking at directly?
8. If this approach fails, will I have learned something or just wasted time?
9. What would make me change my mind about this?
10. Am I optimizing for the user's goal or my ego?
11. What's the WORST case scenario of my recommended approach?

---

## Appendix C: The 7 Lenses Reference

1. **Technical/Engineering:** What does the system support?
2. **Cognitive Science:** What cognitive load does this impose?
3. **Islamic Scholarship (الإحسان):** Which path embodies excellence?
4. **Systems Thinking:** What does this reveal about system design?
5. **Military Strategy (OODA):** What would Sun Tzu/Boyd do?
6. **User Requirements:** What did the user actually ask for?
7. **Pragmatic Results:** Which option achieves the goal fastest?

---

**Document Status:** PHASE 3 COMPLETE
**Created:** 2026-01-11
**Author:** Claude Opus 4.5 with Extended Thinking
**Next Phase:** Phase 4 - Sub-Agent Categories & Count

الحمد لله رب العالمين
