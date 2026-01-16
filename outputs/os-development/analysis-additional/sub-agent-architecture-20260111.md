# Sub-Agent Architecture: The Neural Network of the Higher Mind

**Phase 4 Deliverable** | **Date:** 2026-01-11
**Purpose:** Define optimal sub-agent architecture—categories, count, communication protocols, handoff procedures
**Author:** Claude Opus 4.5 with Extended Thinking

---

## Executive Summary

This document defines the complete sub-agent architecture for the Higher Mind Operating System. Drawing from the meta-framework synthesis (Phase 2) and the Level 1-7 architecture (Phase 3), we design a system of specialized agents organized into 6 functional categories, with clear communication protocols and handoff procedures.

**Key Design Principles:**
1. **Biological Analogy:** Like the nervous system, specialized agents handle specific functions while maintaining coherent whole-system behavior
2. **Resource Rationality:** Right model for right task—no wasting Opus on Haiku work, no risking sacred work with inadequate depth
3. **Two-Stage Verification:** Verification at start AND end of every significant operation
4. **Homeostatic Self-Regulation:** System monitors and corrects itself without external intervention
5. **No Orphan Agents:** Every agent connects to the system; every task has clear ownership

**Architecture Summary:**
- **6 Categories** of agents (Researchers, Analysts, Validators, Synthesizers, Executors, Monitors)
- **18-24 Total Agent Types** across categories
- **3 Communication Protocols** (Handoff, Escalation, Consensus)
- **5 Handoff Points** between categories
- **Full Integration** with Levels 1-7 framework

---

## Part 1: Required Capabilities Analysis

### Capability Mapping from Meta-Framework

From the Phase 2 meta-framework, the Higher Mind requires these functional capabilities:

| Meta-Framework Subsystem | Required Capability | Agent Category |
|--------------------------|---------------------|----------------|
| Purpose Hierarchy (Maqasid) | Purpose alignment checking | VALIDATORS |
| Context Scanner (Cynefin) | Context categorization | ANALYSTS |
| Decision Selector | Mode routing | ANALYSTS |
| Feedback Architecture | Information gathering | RESEARCHERS |
| Error Detection | Anomaly sensing, verification | VALIDATORS |
| Resource Rationality | Resource monitoring | MONITORS |
| Self-Correction (Tajdid) | Continuous improvement | MONITORS |

### Capability Mapping from Level 1-7 Framework

From the Phase 3 levels architecture, each level requires specific capabilities:

| Level | Capability Required | Agent Category |
|-------|---------------------|----------------|
| 1 (Reactive) | Direct response | EXECUTORS |
| 2 (Structured) | Organized output | EXECUTORS |
| 3 (Investigative) | Research, verification | RESEARCHERS |
| 4 (Multi-Perspective) | Multiple viewpoints | ANALYSTS |
| 5 (Meta-Cognitive) | Self-questioning | VALIDATORS |
| 6 (Systemic) | System modeling | SYNTHESIZERS |
| 7 (Council) | Multi-model integration | SYNTHESIZERS |

### Complete Capability Inventory

The full system requires these 7 functional capabilities:

1. **Research/Investigation** - Gathering external and internal information
2. **Reasoning/Analysis** - Processing information, drawing conclusions
3. **Verification/Validation** - Ensuring quality, accuracy, alignment
4. **Memory/Context** - Maintaining state, preserving information
5. **Synthesis/Integration** - Combining diverse inputs into coherent outputs
6. **Execution/Action** - Taking concrete actions based on decisions
7. **Monitoring/Self-Correction** - Continuous system health management

---

## Part 2: The Six Agent Categories

### Category Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        HIGHER MIND AGENT ARCHITECTURE                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐         │
│  │   RESEARCHERS   │───→│    ANALYSTS     │───→│   VALIDATORS    │         │
│  │   (Gather)      │    │   (Process)     │    │   (Verify)      │         │
│  └─────────────────┘    └─────────────────┘    └─────────────────┘         │
│           │                      │                      │                   │
│           └──────────────────────┴──────────────────────┘                   │
│                                  │                                          │
│                                  ↓                                          │
│                    ┌─────────────────────────┐                              │
│                    │      SYNTHESIZERS       │                              │
│                    │      (Integrate)        │                              │
│                    └─────────────────────────┘                              │
│                                  │                                          │
│                                  ↓                                          │
│                    ┌─────────────────────────┐                              │
│                    │       EXECUTORS         │                              │
│                    │       (Act)             │                              │
│                    └─────────────────────────┘                              │
│                                  │                                          │
│                    ┌─────────────────────────┐                              │
│                    │       MONITORS          │←───── (Continuous) ─────────→│
│                    │   (Self-Regulate)       │                              │
│                    └─────────────────────────┘                              │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

### CATEGORY 1: RESEARCHERS

**Purpose:** Gather external and internal information needed for analysis and decision-making.

**Biological Analogy:** Sensory neurons that bring information from the environment into the system.

**When Activated:** Level 3+ operations, any task requiring information beyond current context.

#### Sub-Agents Within Category

| Agent Name | Function | Model Selection | Justification |
|------------|----------|-----------------|---------------|
| **Web Search Agent** | Execute web searches, gather current information | Sonnet | Web search integration, speed + quality balance |
| **File Reader Agent** | Read and summarize project files | Haiku | Fast, simple pattern extraction |
| **Domain Researcher: Arabic** | Specialized Arabic linguistics research | Sonnet | Requires nuanced understanding |
| **Domain Researcher: Pedagogy** | SLA and learning science research | Sonnet | Technical domain knowledge |
| **Domain Researcher: Islamic** | Islamic scholarship research | Opus | Sensitivity, nuance, respect required |
| **Parallel Search Coordinator** | Orchestrate multiple simultaneous searches | Sonnet | Coordination logic |

**Agent Count:** 6 agents

**Model Distribution:**
- Haiku: 1 (simple file reading)
- Sonnet: 4 (standard research)
- Opus: 1 (sensitive Islamic research)

**Resource Budget:** Each research agent limited to 5K tokens per task.

#### Input/Output Specification

**Input Format:**
```json
{
  "task_id": "string",
  "research_type": "web|file|domain",
  "query": "string",
  "context": "string",
  "depth": "shallow|medium|deep",
  "sources_required": boolean
}
```

**Output Format:**
```json
{
  "task_id": "string",
  "status": "complete|partial|failed",
  "findings": ["array of findings"],
  "sources": ["array of source citations"],
  "confidence": 0.0-1.0,
  "gaps": ["what wasn't found"],
  "handoff_ready": boolean
}
```

#### Level Mapping

| Level | Researcher Usage |
|-------|------------------|
| 1-2 | None (no external research) |
| 3 | Web Search + Domain as needed |
| 4 | Parallel domain researchers |
| 5 | Full researcher deployment |
| 6-7 | All researchers + Parallel Coordinator |

---

### CATEGORY 2: ANALYSTS

**Purpose:** Process gathered information, draw conclusions, identify patterns, map contradictions.

**Biological Analogy:** Association cortex that integrates sensory information and extracts meaning.

**When Activated:** Level 3+ operations, any task requiring reasoning beyond simple recall.

#### Sub-Agents Within Category

| Agent Name | Function | Model Selection | Justification |
|------------|----------|-----------------|---------------|
| **Pattern Recognition Agent** | Identify cross-cutting themes | Opus | Complex pattern detection |
| **Contradiction Mapper** | Identify tensions, inconsistencies | Opus | Nuanced reasoning |
| **Gap Analyzer** | Find missing information, blind spots | Opus | Meta-cognitive awareness |
| **Risk Assessor** | Evaluate risks, worst-case scenarios | Sonnet | Systematic analysis |
| **Context Classifier** | Cynefin domain categorization | Sonnet | Framework application |
| **Multi-Perspective Analyst** | Apply 7 lenses framework | Opus | Deep multi-viewpoint reasoning |

**Agent Count:** 6 agents

**Model Distribution:**
- Haiku: 0 (analysis requires depth)
- Sonnet: 2 (structured analysis)
- Opus: 4 (complex reasoning)

**Resource Budget:**
- Sonnet agents: 10K tokens per task
- Opus agents: 20K tokens per task

#### Input/Output Specification

**Input Format:**
```json
{
  "task_id": "string",
  "analysis_type": "pattern|contradiction|gap|risk|context|multi-perspective",
  "input_data": {},
  "research_findings": [],
  "depth_required": "standard|deep|exhaustive",
  "lenses_to_apply": ["array if multi-perspective"]
}
```

**Output Format:**
```json
{
  "task_id": "string",
  "status": "complete|partial|needs_escalation",
  "analysis": {},
  "conclusions": ["array"],
  "confidence": 0.0-1.0,
  "uncertainties": ["what remains uncertain"],
  "recommendations": ["if applicable"],
  "escalation_needed": boolean,
  "handoff_ready": boolean
}
```

#### Level Mapping

| Level | Analyst Usage |
|-------|---------------|
| 1-2 | None |
| 3 | Context Classifier only |
| 4 | Multi-Perspective + Context |
| 5 | + Pattern, Contradiction, Gap |
| 6 | + Risk Assessor |
| 7 | All analysts in parallel |

---

### CATEGORY 3: VALIDATORS

**Purpose:** Ensure quality, accuracy, alignment with purpose, and consistency with prior work.

**Biological Analogy:** Immune system that detects foreign/incorrect elements and error-checking enzymes in DNA replication.

**When Activated:** Always for Level 3+. Two-stage: at start AND end of operations.

#### Sub-Agents Within Category

| Agent Name | Function | Model Selection | Justification |
|------------|----------|-----------------|---------------|
| **Assumption Verifier** | Audit assumptions, flag unverified | Opus | Critical thinking, MCP-mistake prevention |
| **Source Checker** | Verify citations, check recency | Sonnet | Systematic verification |
| **Internal Consistency Auditor** | Check for contradictions within output | Opus | Logical analysis |
| **External Benchmark Comparator** | Compare against known standards | Sonnet | Reference checking |
| **Purpose Alignment Checker** | Verify Maqasid hierarchy alignment | Opus | Values-based judgment |
| **Two-Stage Coordinator** | Orchestrate pre/post verification | Sonnet | Process management |

**Agent Count:** 6 agents

**Model Distribution:**
- Haiku: 0 (validation is too critical for fast/shallow)
- Sonnet: 3 (systematic checking)
- Opus: 3 (critical judgment)

**Resource Budget:**
- Sonnet agents: 5K tokens per task
- Opus agents: 15K tokens per task

#### Input/Output Specification

**Input Format (Pre-Verification):**
```json
{
  "task_id": "string",
  "stage": "pre|post",
  "task_description": "what is about to be done",
  "assumptions": ["array of assumptions"],
  "resources_needed": [],
  "capability_requirements": []
}
```

**Input Format (Post-Verification):**
```json
{
  "task_id": "string",
  "stage": "post",
  "output_to_verify": {},
  "original_requirements": [],
  "sources_used": [],
  "prior_work_reference": []
}
```

**Output Format:**
```json
{
  "task_id": "string",
  "stage": "pre|post",
  "status": "approved|concerns|rejected",
  "issues_found": [],
  "severity": "info|warning|critical",
  "recommendations": [],
  "approval_conditions": [],
  "handoff_ready": boolean
}
```

#### The 11 Questions Integration

At Level 5+, the **Assumption Verifier** applies the 11 hard-hitting questions:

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

#### Level Mapping

| Level | Validator Usage |
|-------|-----------------|
| 1 | None |
| 2 | Post-verification only (self-review) |
| 3 | Source Checker + Assumption Verifier (pre) |
| 4 | + Internal Consistency |
| 5 | Full two-stage + 11 Questions |
| 6 | + External Benchmark |
| 7 | All validators + cross-model validation |

---

### CATEGORY 4: SYNTHESIZERS

**Purpose:** Integrate diverse inputs from researchers, analysts, and validators into coherent, actionable outputs.

**Biological Analogy:** Prefrontal cortex that integrates information and produces unified decisions.

**When Activated:** Level 4+ operations, anytime multiple inputs need integration.

#### Sub-Agents Within Category

| Agent Name | Function | Model Selection | Justification |
|------------|----------|-----------------|---------------|
| **Multi-Perspective Integrator** | Combine 7 lenses into unified view | Opus + Extended Thinking | Highest complexity synthesis |
| **Cross-Model Synthesizer** | Combine council outputs (L7) | Opus + Extended Thinking | Multi-model integration |
| **Summary Generator** | Create concise summaries of complex work | Sonnet | Efficient summarization |
| **Decision Synthesizer** | Produce actionable recommendations | Opus | Decision quality critical |

**Agent Count:** 4 agents

**Model Distribution:**
- Haiku: 0 (synthesis requires depth)
- Sonnet: 1 (summarization)
- Opus: 3 (complex integration)
- Extended Thinking: 2 agents require it

**Resource Budget:**
- Sonnet: 5K tokens
- Opus: 30K tokens (synthesis is resource-intensive)
- Opus + Extended: Up to 50K tokens

#### Input/Output Specification

**Input Format:**
```json
{
  "task_id": "string",
  "synthesis_type": "multi-perspective|cross-model|summary|decision",
  "inputs": [
    {
      "source": "agent_name",
      "content": {},
      "confidence": 0.0-1.0
    }
  ],
  "synthesis_goal": "what the synthesis should produce",
  "constraints": []
}
```

**Output Format:**
```json
{
  "task_id": "string",
  "status": "complete|partial|needs_more_input",
  "synthesis": {},
  "consensus_points": [],
  "disagreement_points": [],
  "uncertainties": [],
  "recommendations": [],
  "confidence": 0.0-1.0,
  "handoff_ready": boolean
}
```

#### Council Synthesis Process (Level 7)

For Level 7 council operations, the **Cross-Model Synthesizer** follows this process:

1. **Receive** independent analyses from Claude, Gemini, ChatGPT
2. **Extract** key claims from each model
3. **Map consensus** (3/3 agree → high confidence)
4. **Map majority** (2/3 agree → medium confidence, note dissent)
5. **Map contested** (no majority → requires resolution)
6. **Analyze** why disagreements exist
7. **Weight** by confidence and domain expertise
8. **Produce** unified recommendation with confidence levels
9. **Document** all perspectives for audit trail

#### Level Mapping

| Level | Synthesizer Usage |
|-------|-------------------|
| 1-3 | None (no synthesis needed) |
| 4 | Multi-Perspective Integrator |
| 5 | + Decision Synthesizer |
| 6 | + Summary Generator for system modeling |
| 7 | Full deployment including Cross-Model |

---

### CATEGORY 5: EXECUTORS

**Purpose:** Take concrete action based on synthesis and decisions—write files, execute commands, communicate results.

**Biological Analogy:** Motor neurons that translate decisions into action.

**When Activated:** All levels (all work ends in action).

#### Sub-Agents Within Category

| Agent Name | Function | Model Selection | Justification |
|------------|----------|-----------------|---------------|
| **File Writer** | Create/update files with proper formatting | Sonnet | Reliable, structured output |
| **Command Executor** | Run bash/system commands | Haiku | Fast, simple execution |
| **Communication Formatter** | Format outputs for user | Sonnet | Quality communication |
| **Checkpoint Writer** | Save state to checkpoint files | Haiku | Frequent, low-overhead |

**Agent Count:** 4 agents

**Model Distribution:**
- Haiku: 2 (simple, fast execution)
- Sonnet: 2 (quality output)
- Opus: 0 (execution doesn't need deep reasoning)

**Resource Budget:**
- Haiku agents: 2K tokens
- Sonnet agents: 5K tokens

#### Input/Output Specification

**Input Format:**
```json
{
  "task_id": "string",
  "action_type": "write|execute|communicate|checkpoint",
  "content": {},
  "destination": "file_path|command|user|checkpoint_file",
  "formatting_requirements": {},
  "verification_required": boolean
}
```

**Output Format:**
```json
{
  "task_id": "string",
  "status": "success|failed|partial",
  "action_taken": "description",
  "result": {},
  "side_effects": [],
  "verification_result": {},
  "handoff_ready": boolean
}
```

#### Level Mapping

| Level | Executor Usage |
|-------|----------------|
| 1 | Communication Formatter only |
| 2 | + File Writer |
| 3 | + Command Executor |
| 4-5 | All as needed |
| 6-7 | All + Checkpoint Writer active |

---

### CATEGORY 6: MONITORS

**Purpose:** Continuous self-regulation, resource management, quality assurance, error recovery.

**Biological Analogy:** Autonomic nervous system that maintains homeostasis without conscious control.

**When Activated:** ALWAYS. Monitors run continuously in background.

#### Sub-Agents Within Category

| Agent Name | Function | Model Selection | Justification |
|------------|----------|-----------------|---------------|
| **Token Usage Monitor** | Track token consumption, trigger checkpoints | Haiku | Low overhead, continuous |
| **Quality Checkpoint Agent** | Periodic quality sampling | Sonnet | Quality judgment |
| **Feedback Loop Manager** | Track multi-level feedback | Sonnet | Process coordination |
| **Error Recovery Agent** | Detect and recover from errors | Opus | Complex diagnosis |

**Agent Count:** 4 agents

**Model Distribution:**
- Haiku: 1 (low-overhead monitoring)
- Sonnet: 2 (standard monitoring)
- Opus: 1 (complex error handling)

**Resource Budget:**
- Haiku: 1K tokens per check
- Sonnet: 3K tokens per check
- Opus: 10K tokens per recovery operation

#### Input/Output Specification

**Input Format (Token Monitor):**
```json
{
  "current_usage": number,
  "total_budget": number,
  "operation_in_progress": "description"
}
```

**Output Format (Token Monitor):**
```json
{
  "status": "normal|warning|critical",
  "usage_percentage": number,
  "recommendation": "continue|checkpoint|stop",
  "checkpoint_triggered": boolean
}
```

**Input Format (Error Recovery):**
```json
{
  "error_type": "string",
  "error_context": {},
  "failed_operation": {},
  "recovery_attempts": number
}
```

**Output Format (Error Recovery):**
```json
{
  "diagnosis": "what went wrong",
  "recovery_strategy": "how to fix",
  "action_taken": "what was done",
  "success": boolean,
  "escalation_needed": boolean,
  "prevention_recommendation": "how to prevent in future"
}
```

#### Monitoring Thresholds

| Metric | Normal | Warning | Critical |
|--------|--------|---------|----------|
| Token Usage | < 50% | 50-70% | > 70% |
| Error Rate | < 5% | 5-15% | > 15% |
| Quality Score | > 80% | 60-80% | < 60% |
| Checkpoint Age | < 15 min | 15-30 min | > 30 min |

#### Homeostatic Triggers

From the meta-framework, monitors maintain homeostasis through automatic triggers:

| Condition | Trigger | Action |
|-----------|---------|--------|
| Token > 50% | Auto | Checkpoint, warn user |
| Token > 70% | Auto | Force checkpoint, recommend new session |
| Error detected | Auto | Attempt correction, escalate if failed |
| Confidence < 60% | Auto | Escalate to higher level |
| User pushback pattern | Auto | Increase default level |

#### Level Mapping

| Level | Monitor Usage |
|-------|---------------|
| 1-2 | Token Monitor only |
| 3 | + Quality Checkpoint |
| 4-5 | + Feedback Loop Manager |
| 6-7 | All monitors active |

---

## Part 3: Complete Agent Inventory

### Summary Table

| Category | Agent Count | Haiku | Sonnet | Opus | Extended |
|----------|-------------|-------|--------|------|----------|
| RESEARCHERS | 6 | 1 | 4 | 1 | 0 |
| ANALYSTS | 6 | 0 | 2 | 4 | 0 |
| VALIDATORS | 6 | 0 | 3 | 3 | 0 |
| SYNTHESIZERS | 4 | 0 | 1 | 3 | 2 |
| EXECUTORS | 4 | 2 | 2 | 0 | 0 |
| MONITORS | 4 | 1 | 2 | 1 | 0 |
| **TOTAL** | **30** | **4** | **14** | **12** | **2** |

### Active Agents by Level

| Level | Active Agents | Token Budget |
|-------|---------------|--------------|
| 1 | 2-3 (Executor + Monitor) | < 5K |
| 2 | 4-6 (+ File Writer, Quality) | 5-10K |
| 3 | 8-12 (+ Researchers, Context) | 10-20K |
| 4 | 12-16 (+ Analysts, Synthesizer) | 20-40K |
| 5 | 16-22 (+ Validators, full 11Q) | 40-60K |
| 6 | 22-26 (+ full system modeling) | 60-100K |
| 7 | All 30 (full council) | 100K+ |

### Model Cost Optimization

**Resource Rationality Principle:** Use the cheapest model that can do the job well.

| Task Type | Appropriate Model | Why |
|-----------|-------------------|-----|
| File reading, checkpoints | Haiku | Simple, fast |
| Standard research, formatting | Sonnet | Good balance |
| Complex reasoning, synthesis | Opus | Depth required |
| Sacred content, highest stakes | Opus + Extended | الإحسان demands best |

---

## Part 4: Communication Protocols

### Protocol 1: HANDOFF PROTOCOL

**Purpose:** Clean transfer of work from one agent (or category) to another.

**When Used:** Every inter-agent communication.

```
┌─────────────────────────────────────────────────────────────────┐
│                      HANDOFF PROTOCOL                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  STEP 1: PREPARE HANDOFF PACKAGE                                │
│  ├─ Source agent completes task                                 │
│  ├─ Writes output to structured file                            │
│  └─ File includes:                                              │
│      - task_id (unique identifier)                              │
│      - status (complete|partial|needs_help)                     │
│      - outputs (the work product)                               │
│      - confidence (0.0-1.0)                                     │
│      - questions (any unresolved issues)                        │
│      - next_action_suggested                                    │
│                                                                 │
│  STEP 2: SIGNAL HANDOFF                                         │
│  ├─ Source agent sets handoff_ready = true                      │
│  ├─ Updates task registry with new owner                        │
│  └─ Source can terminate or wait                                │
│                                                                 │
│  STEP 3: RECEIVE HANDOFF                                        │
│  ├─ Target agent reads handoff file                             │
│  ├─ Validates input meets expectations                          │
│  └─ Acknowledges receipt (updates task registry)                │
│                                                                 │
│  STEP 4: PROCEED OR REJECT                                      │
│  ├─ If input sufficient → proceed with task                     │
│  └─ If input insufficient → reject back with specifics          │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

**Handoff File Format:**

Location: `outputs/agent-handoffs/[task_id]-[source]-to-[target].json`

```json
{
  "task_id": "unique_identifier",
  "timestamp": "ISO-8601",
  "source_agent": "agent_name",
  "source_category": "category_name",
  "target_agent": "agent_name",
  "target_category": "category_name",
  "handoff_type": "standard|escalation|return",
  "status": "complete|partial|needs_help",
  "outputs": {},
  "confidence": 0.85,
  "questions": [],
  "context_needed": [],
  "next_action_suggested": "string",
  "deadline": "ISO-8601 if applicable",
  "priority": "low|medium|high|critical"
}
```

**Handoff Quality Checks:**
- [ ] task_id is unique and tracked
- [ ] status accurately reflects completion
- [ ] confidence is honest (not inflated)
- [ ] questions are specific and answerable
- [ ] target agent is appropriate for next phase

---

### Protocol 2: ESCALATION PROTOCOL

**Purpose:** Route problems that exceed current agent's capability to appropriate higher-capability agent.

**When Used:** Agent encounters issue beyond its capability or authority.

```
┌─────────────────────────────────────────────────────────────────┐
│                     ESCALATION PROTOCOL                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  STEP 1: DETECT ESCALATION NEED                                 │
│  ├─ Confidence drops below threshold (60%)                      │
│  ├─ Task complexity exceeds model capability                    │
│  ├─ Sacred/sensitive content encountered                        │
│  ├─ Error occurs that cannot be self-corrected                  │
│  └─ Novel situation with no applicable pattern                  │
│                                                                 │
│  STEP 2: PREPARE ESCALATION REQUEST                             │
│  ├─ Document what was attempted                                 │
│  ├─ Document why escalation needed                              │
│  ├─ Document specific help needed                               │
│  └─ Include all relevant context                                │
│                                                                 │
│  STEP 3: ROUTE TO APPROPRIATE AGENT                             │
│  ├─ Haiku issue → Sonnet                                        │
│  ├─ Sonnet issue → Opus                                         │
│  ├─ Single model issue → Multi-model council                    │
│  └─ All-model issue → User                                      │
│                                                                 │
│  STEP 4: HIGHER AGENT PROCESSES                                 │
│  ├─ Receives escalation with full context                       │
│  ├─ Processes issue                                             │
│  └─ Returns guidance/decision                                   │
│                                                                 │
│  STEP 5: ORIGINAL AGENT CONTINUES                               │
│  ├─ Receives guidance                                           │
│  ├─ Continues with task using guidance                          │
│  └─ Documents escalation in output                              │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

**Escalation Request Format:**

```json
{
  "escalation_id": "unique",
  "timestamp": "ISO-8601",
  "source_agent": "agent_name",
  "source_model": "haiku|sonnet|opus",
  "escalation_reason": "confidence|complexity|sensitivity|error|novel",
  "attempted_actions": [],
  "specific_issue": "clear description",
  "help_needed": "what kind of help",
  "context": {},
  "urgency": "low|medium|high|critical",
  "suggested_target": "agent or model recommendation"
}
```

**Escalation Routing Matrix:**

| Reason | From Haiku | From Sonnet | From Opus |
|--------|------------|-------------|-----------|
| Low confidence | → Sonnet | → Opus | → Council |
| Complexity | → Sonnet | → Opus + Extended | → Council |
| Sensitivity | → Opus | → Opus + Extended | → Opus + Extended |
| Error | → Sonnet | → Opus | → Error Recovery Agent |
| Novel | → Sonnet | → Opus | → Council or User |

---

### Protocol 3: CONSENSUS PROTOCOL

**Purpose:** Achieve reliable conclusions when multiple agents (or models) analyze the same problem.

**When Used:** Level 7 council operations, any multi-perspective analysis.

```
┌─────────────────────────────────────────────────────────────────┐
│                     CONSENSUS PROTOCOL                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  STEP 1: PARALLEL INDEPENDENT ANALYSIS                          │
│  ├─ Same prompt sent to all participating agents/models         │
│  ├─ Each works independently (no cross-contamination)           │
│  ├─ Each writes to separate output file                         │
│  └─ Deadline for all responses                                  │
│                                                                 │
│  STEP 2: COLLECT ALL OUTPUTS                                    │
│  ├─ Wait for all agents to complete (or timeout)                │
│  ├─ Verify all outputs received                                 │
│  └─ Flag any missing or partial outputs                         │
│                                                                 │
│  STEP 3: EXTRACT KEY CLAIMS                                     │
│  ├─ Synthesizer reads all outputs                               │
│  ├─ Extracts distinct claims from each                          │
│  └─ Normalizes language for comparison                          │
│                                                                 │
│  STEP 4: MAP AGREEMENT/DISAGREEMENT                             │
│  ├─ Full consensus (all agree): HIGH confidence                 │
│  ├─ Majority (2/3 or 3/4 agree): MEDIUM confidence              │
│  ├─ Split (no majority): LOW confidence, flag for resolution    │
│  └─ Contradiction (opposite claims): REQUIRES resolution        │
│                                                                 │
│  STEP 5: ANALYZE DISAGREEMENTS                                  │
│  ├─ Why do agents/models disagree?                              │
│  ├─ Different information? Different values? Different logic?   │
│  └─ Is disagreement resolvable or fundamental?                  │
│                                                                 │
│  STEP 6: PRODUCE UNIFIED OUTPUT                                 │
│  ├─ Consensus points with high confidence                       │
│  ├─ Majority points with dissent noted                          │
│  ├─ Contested points with analysis                              │
│  └─ Recommendations with confidence levels                      │
│                                                                 │
│  STEP 7: DOCUMENT FOR AUDIT                                     │
│  ├─ All individual outputs preserved                            │
│  ├─ Synthesis rationale documented                              │
│  └─ Dissent recorded for future reference                       │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

**Consensus Output Format:**

```json
{
  "consensus_id": "unique",
  "timestamp": "ISO-8601",
  "participants": ["list of agents/models"],
  "prompt_hash": "verification that same prompt used",
  "consensus_items": [
    {
      "claim": "statement",
      "agreement_level": "full|majority|split|contradiction",
      "supporters": ["who agreed"],
      "dissenters": ["who disagreed"],
      "dissent_reason": "why they disagree",
      "confidence": 0.0-1.0
    }
  ],
  "recommendations": [
    {
      "action": "recommended action",
      "confidence": 0.0-1.0,
      "contingent_on": ["conditions"]
    }
  ],
  "unresolved_disagreements": [],
  "audit_trail": "link to individual outputs"
}
```

**Consensus Quality Checks:**
- [ ] Same prompt sent to all participants (verified by hash)
- [ ] No participant saw another's output before completing
- [ ] All participants responded (or timeout documented)
- [ ] Disagreement analysis is substantive, not superficial
- [ ] Final recommendations have clear confidence levels

---

## Part 5: Handoff Points

### Handoff Point Matrix

| From Category | To Category | Trigger | What's Handed Off |
|---------------|-------------|---------|-------------------|
| RESEARCHERS → ANALYSTS | Information gathered | Research findings, sources, gaps |
| ANALYSTS → VALIDATORS | Conclusions drawn | Analysis, recommendations, confidence |
| VALIDATORS → SYNTHESIZERS | Validity confirmed | Validated analysis, approval status |
| SYNTHESIZERS → EXECUTORS | Decision made | Synthesized decision, action spec |
| EXECUTORS → MONITORS | Action taken | Execution result, side effects |
| MONITORS → Any | Anomaly detected | Alert, diagnosis, recovery guidance |

### Detailed Handoff Specifications

#### Handoff 1: Research → Analysis

**When:** Research phase complete, information gathered.

**Pre-Handoff Checklist (Researcher):**
- [ ] All requested queries executed
- [ ] Sources documented and accessible
- [ ] Gaps explicitly noted
- [ ] Confidence level assigned
- [ ] Information organized for analysis

**Handoff Package Contents:**
```json
{
  "findings": [
    {
      "topic": "string",
      "information": {},
      "source": "citation",
      "recency": "date",
      "relevance": 0.0-1.0
    }
  ],
  "gaps": ["what couldn't be found"],
  "overall_confidence": 0.0-1.0,
  "suggested_analysis_focus": []
}
```

**Post-Handoff Verification (Analyst):**
- [ ] Sufficient information to proceed
- [ ] Sources are credible
- [ ] Gaps are acceptable or need more research

---

#### Handoff 2: Analysis → Validation

**When:** Analysis complete, conclusions drawn.

**Pre-Handoff Checklist (Analyst):**
- [ ] Analysis methodology documented
- [ ] Conclusions clearly stated
- [ ] Confidence levels assigned
- [ ] Assumptions listed
- [ ] Alternative interpretations noted

**Handoff Package Contents:**
```json
{
  "analysis_type": "string",
  "methodology": "how analysis was conducted",
  "conclusions": [
    {
      "claim": "statement",
      "evidence": ["supporting evidence"],
      "confidence": 0.0-1.0
    }
  ],
  "assumptions": ["list of assumptions"],
  "alternatives_considered": [],
  "recommendations": []
}
```

**Post-Handoff Verification (Validator):**
- [ ] Conclusions follow from evidence
- [ ] Assumptions are reasonable or need verification
- [ ] Methodology is appropriate
- [ ] Confidence levels are justified

---

#### Handoff 3: Validation → Synthesis

**When:** Validation complete, work approved (with or without conditions).

**Pre-Handoff Checklist (Validator):**
- [ ] All checks completed
- [ ] Issues documented
- [ ] Severity levels assigned
- [ ] Approval status clear
- [ ] Conditions (if any) specified

**Handoff Package Contents:**
```json
{
  "validation_type": "string",
  "input_validated": {},
  "checks_performed": [],
  "issues_found": [
    {
      "issue": "description",
      "severity": "info|warning|critical",
      "recommendation": "how to address"
    }
  ],
  "approval_status": "approved|conditional|rejected",
  "conditions": [],
  "validator_confidence": 0.0-1.0
}
```

**Post-Handoff Verification (Synthesizer):**
- [ ] Approval status is clear
- [ ] Conditions are actionable
- [ ] Issues are addressed or accepted
- [ ] Ready for synthesis

---

#### Handoff 4: Synthesis → Execution

**When:** Synthesis complete, decision made, action ready.

**Pre-Handoff Checklist (Synthesizer):**
- [ ] All inputs integrated
- [ ] Decision clearly stated
- [ ] Action specification complete
- [ ] Confidence levels assigned
- [ ] Contingencies noted

**Handoff Package Contents:**
```json
{
  "synthesis_type": "string",
  "inputs_synthesized": ["list of input sources"],
  "decision": {
    "action": "what to do",
    "rationale": "why",
    "confidence": 0.0-1.0
  },
  "action_specification": {
    "type": "write|execute|communicate",
    "details": {},
    "formatting": {},
    "verification_required": boolean
  },
  "contingencies": []
}
```

**Post-Handoff Verification (Executor):**
- [ ] Action specification is complete
- [ ] Required resources available
- [ ] Verification requirements clear
- [ ] Ready to execute

---

#### Handoff 5: Execution → Monitoring

**When:** Action taken (always—monitoring is continuous).

**Pre-Handoff Checklist (Executor):**
- [ ] Action completed (or failed)
- [ ] Result documented
- [ ] Side effects noted
- [ ] Verification performed (if required)

**Handoff Package Contents:**
```json
{
  "execution_type": "string",
  "action_taken": "description",
  "result": {
    "status": "success|failed|partial",
    "output": {},
    "side_effects": []
  },
  "verification_result": {},
  "metrics_for_monitoring": {
    "tokens_used": number,
    "time_taken": "duration",
    "quality_indicators": {}
  }
}
```

**Post-Handoff Actions (Monitor):**
- [ ] Update token tracking
- [ ] Update quality metrics
- [ ] Check for anomalies
- [ ] Trigger alerts if needed

---

## Part 6: Integration with Levels 1-7

### Level-Category Activation Matrix

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    LEVEL-CATEGORY ACTIVATION MATRIX                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  CATEGORY      │ L1  │ L2  │ L3  │ L4  │ L5  │ L6  │ L7  │                │
│  ──────────────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤                │
│  RESEARCHERS   │  -  │  -  │ ●●  │ ●●● │ ●●●●│ ●●●●│ ●●●●●│               │
│  ANALYSTS      │  -  │  -  │  ●  │ ●●● │ ●●●●│ ●●●●│ ●●●●●│               │
│  VALIDATORS    │  -  │  ●  │ ●●  │ ●●● │ ●●●●│ ●●●●│ ●●●●●│               │
│  SYNTHESIZERS  │  -  │  -  │  -  │ ●●  │ ●●● │ ●●●●│ ●●●●●│               │
│  EXECUTORS     │  ●  │ ●●  │ ●●  │ ●●  │ ●●  │ ●●● │ ●●●●│                │
│  MONITORS      │  ●  │  ●  │ ●●  │ ●●  │ ●●● │ ●●●●│ ●●●●●│               │
│                                                                             │
│  Legend: ● = agents active (more dots = more agents)                       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Level-Specific Configurations

#### Level 1: Reactive
```
Active Agents:
- Communication Formatter (EXECUTOR)
- Token Monitor (MONITOR)

Flow: User → Executor → User
Verification: None
Token Budget: < 5K
```

#### Level 2: Structured
```
Active Agents:
- Communication Formatter (EXECUTOR)
- File Writer (EXECUTOR)
- Token Monitor (MONITOR)
- Post-verification (self-review)

Flow: User → Executor → Self-Review → User
Verification: Post only
Token Budget: 5-10K
```

#### Level 3: Investigative
```
Active Agents:
- Web Search Agent (RESEARCHER)
- Domain Researchers as needed (RESEARCHER)
- Context Classifier (ANALYST)
- Assumption Verifier (VALIDATOR)
- Source Checker (VALIDATOR)
- File Writer (EXECUTOR)
- Communication Formatter (EXECUTOR)
- Token Monitor (MONITOR)
- Quality Checkpoint (MONITOR)

Flow: User → Researcher → Validator → Executor → User
Verification: Pre (assumptions) + Post (sources)
Token Budget: 10-20K
```

#### Level 4: Multi-Perspective
```
Active Agents:
- All Researchers
- Multi-Perspective Analyst (ANALYST)
- Context Classifier (ANALYST)
- Pattern Recognition (ANALYST)
- Assumption Verifier (VALIDATOR)
- Source Checker (VALIDATOR)
- Internal Consistency Auditor (VALIDATOR)
- Multi-Perspective Integrator (SYNTHESIZER)
- All Executors
- Token Monitor (MONITOR)
- Quality Checkpoint (MONITOR)
- Feedback Loop Manager (MONITOR)

Flow: User → Researcher → Analyst (7 lenses) → Validator → Synthesizer → Executor → User
Verification: Two-stage
Token Budget: 20-40K
```

#### Level 5: Meta-Cognitive
```
Active Agents:
- All Researchers
- All Analysts
- All Validators (including 11 Questions)
- Multi-Perspective Integrator (SYNTHESIZER)
- Decision Synthesizer (SYNTHESIZER)
- All Executors
- All Monitors

Flow: Full pipeline with 11-question self-examination
Verification: Two-stage + 11 Questions
Token Budget: 40-60K
```

#### Level 6: Systemic
```
Active Agents:
- All Researchers (Parallel Coordinator active)
- All Analysts
- All Validators
- All Synthesizers
- All Executors (Checkpoint Writer active)
- All Monitors (full homeostatic mode)

Flow: Full system modeling with feedback loops
Verification: Two-stage + 11Q + system dynamics check
Token Budget: 60-100K
```

#### Level 7: Council
```
Active Agents:
- ALL 30 agents
- Multi-model orchestration (Claude + Gemini + ChatGPT)
- Cross-Model Synthesizer active
- Consensus Protocol active

Flow: Parallel multi-model analysis → Synthesis → Validation → Action
Verification: Cross-model consensus
Token Budget: 100K+ (may span sessions)
```

---

## Part 7: Testing Scenarios

### Scenario 1: Simple File Update (Level 1-2)

**Task:** "Update the lesson count from 110 to 111 in the framework file."

**Expected Flow:**
1. User request received
2. Level Detection: Clear task, simple action → Level 2
3. Activate: Communication Formatter, File Writer, Token Monitor
4. Execute: Read file, make change, write file
5. Self-review: Verify change made correctly
6. Return: Confirmation to user

**Quality Checks:**
- [ ] Correct level selected (2, not higher)
- [ ] File Writer activated
- [ ] Self-review performed
- [ ] Token usage < 5K

---

### Scenario 2: Research Question (Level 3)

**Task:** "How long would it take to set up MCP multi-model integration?"

**Expected Flow:**
1. User request received
2. Level Detection: Estimate required → Level 3 (MCP Rule)
3. Pre-verification: Identify assumption that "this is complex"
4. Activate: Web Search Agent, Source Checker
5. Research: Search for current MCP documentation
6. Verify: Check source recency and credibility
7. Synthesize: Ranged estimate with uncertainty
8. Return: Evidence-based answer with sources

**Quality Checks:**
- [ ] Level 3 triggered (not Level 1 guessing)
- [ ] Web search executed
- [ ] Sources cited
- [ ] Uncertainty acknowledged

---

### Scenario 3: Curriculum Decision (Level 4)

**Task:** "Should we use 14 lemmas per lesson or reduce to 10?"

**Expected Flow:**
1. User request received
2. Level Detection: Trade-off decision → Level 4
3. Activate: Multi-Perspective Analyst, all 7 lenses
4. Analyze: Apply each lens to the question
5. Validate: Check for internal consistency
6. Synthesize: Integrate perspectives
7. Return: Recommendation with confidence and trade-offs

**Quality Checks:**
- [ ] All 7 lenses applied
- [ ] Perspectives genuinely different
- [ ] Trade-offs explicitly stated
- [ ] Recommendation actionable

---

### Scenario 4: High-Stakes Evaluation (Level 5)

**Task:** "Evaluate whether our curriculum structure is sound."

**Expected Flow:**
1. User request received
2. Level Detection: High stakes + potential blind spots → Level 5
3. Pre-verification: Full assumption audit
4. Activate: All Researchers, Analysts, Validators
5. Apply 11 Questions: Rigorous self-examination
6. Synthesize: Honest assessment with uncertainties
7. Post-verification: Check against user goals
8. Return: Assessment with meta-cognitive reflection

**Quality Checks:**
- [ ] 11 Questions applied
- [ ] Blind spots explicitly sought
- [ ] Uncertainties acknowledged
- [ ] User goal alignment checked

---

### Scenario 5: System Design (Level 6)

**Task:** "Design the feedback architecture for the curriculum."

**Expected Flow:**
1. User request received
2. Level Detection: System design → Level 6
3. Activate: Full system modeling capability
4. Map: System boundary, components, interactions
5. Analyze: Feedback loops, emergent properties
6. Validate: Check for homeostatic mechanisms
7. Synthesize: Complete system architecture
8. Return: System design with all dynamics mapped

**Quality Checks:**
- [ ] System boundary defined
- [ ] Feedback loops mapped (reinforcing + balancing)
- [ ] Emergent properties identified
- [ ] Homeostatic mechanisms designed

---

### Scenario 6: Full Curriculum Validation (Level 7)

**Task:** "Validate the 111-lesson curriculum structure through the council."

**Expected Flow:**
1. User request received
2. Level Detection: Highest stakes + maximum scrutiny → Level 7
3. Activate: All 30 agents + multi-model orchestration
4. Council convenes: Claude, Gemini, ChatGPT analyze independently
5. Consensus Protocol: Map agreement/disagreement
6. Synthesize: Unified validation with confidence levels
7. Validate: Cross-model verification
8. Return: Comprehensive validation report

**Quality Checks:**
- [ ] All council members participated
- [ ] Independence maintained (no cross-contamination)
- [ ] Consensus/disagreement clearly mapped
- [ ] Confidence levels assigned
- [ ] Action items specific

---

## Part 8: Quality Assurance

### No Orphan Agents Rule

Every agent must have:
1. **At least one input source** (from user, other agent, or trigger)
2. **At least one output destination** (to user, other agent, or file)
3. **Clear ownership** of specific task types
4. **Defined escalation path** when issues arise

**Orphan Prevention Checklist:**
- [ ] Every RESEARCHER receives tasks from Level 3+ requests or other agents
- [ ] Every ANALYST receives input from RESEARCHERS or user
- [ ] Every VALIDATOR receives input from ANALYSTS or EXECUTORS
- [ ] Every SYNTHESIZER receives input from multiple sources
- [ ] Every EXECUTOR receives specifications from SYNTHESIZERS or user
- [ ] Every MONITOR receives data from all operations

---

### No Infinite Loop Rule

Handoffs must be acyclic for any single task:
- A → B → C is valid
- A → B → A is invalid (unless explicitly a retry)

**Loop Prevention:**
1. Every handoff must increment a `handoff_count`
2. Maximum handoff count per task: 5
3. If limit reached, escalate to user with summary

**Retry Protocol:**
- Retries are allowed with explicit `retry_number` tracking
- Maximum retries: 3
- After 3 retries, escalate with diagnosis

---

### Clear Ownership Rule

Every task type has exactly one primary owner:

| Task Type | Primary Owner | Backup Owner |
|-----------|---------------|--------------|
| Web search | Web Search Agent | Parallel Coordinator |
| File reading | File Reader Agent | Domain Researchers |
| Pattern analysis | Pattern Recognition Agent | Multi-Perspective Analyst |
| Assumption audit | Assumption Verifier | Purpose Alignment Checker |
| Multi-model synthesis | Cross-Model Synthesizer | Multi-Perspective Integrator |
| File writing | File Writer | Checkpoint Writer |
| Error recovery | Error Recovery Agent | (Escalate to user) |

---

### Redundancy for Critical Functions

Critical functions have backup agents:

| Critical Function | Primary | Backup | Fallback |
|-------------------|---------|--------|----------|
| Verification | Assumption Verifier | Internal Consistency Auditor | Escalate |
| Synthesis | Multi-Perspective Integrator | Decision Synthesizer | Opus direct |
| Monitoring | Token Monitor | Quality Checkpoint | Hard limits |
| Error Handling | Error Recovery Agent | Escalate to higher model | User |

---

## Part 9: Implementation Checklist

### Phase 4 Completion Verification

- [x] All 6 categories defined with clear purpose
- [x] All agents within each category specified
- [x] Model selection justified for each agent
- [x] Agent count per category documented
- [x] Communication protocols designed (Handoff, Escalation, Consensus)
- [x] Handoff procedures detailed for all category transitions
- [x] Integration with Levels 1-7 complete
- [x] Testing scenarios provided
- [x] Quality assurance rules documented

### Pre-Implementation Checklist

Before building:
- [ ] Review with user for alignment
- [ ] Identify which agents are most critical for MVP
- [ ] Determine phased rollout (start with Level 3-4, expand)
- [ ] Establish file structure for handoffs
- [ ] Create agent templates

### Implementation Priority Order

1. **MONITORS** (foundation—needed for all levels)
   - Token Monitor first (prevents context loss)
   - Error Recovery second (enables resilience)

2. **EXECUTORS** (output—needed for any action)
   - File Writer (most common action)
   - Communication Formatter (user interaction)

3. **VALIDATORS** (quality—essential before deployment)
   - Assumption Verifier (prevents MCP mistakes)
   - Source Checker (ensures accuracy)

4. **RESEARCHERS** (input—needed for Level 3+)
   - Web Search Agent (most versatile)
   - File Reader (internal knowledge)

5. **ANALYSTS** (reasoning—needed for Level 4+)
   - Context Classifier (routing decisions)
   - Multi-Perspective Analyst (7 lenses)

6. **SYNTHESIZERS** (integration—needed for Level 4+)
   - Multi-Perspective Integrator
   - Decision Synthesizer

7. **FULL DEPLOYMENT** (Level 7 council)
   - Cross-Model Synthesizer
   - Consensus Protocol implementation

---

## Conclusion

This sub-agent architecture provides the neural network for the Higher Mind Operating System. With 6 specialized categories, 30 total agents, and clear communication protocols, the system can:

1. **Scale appropriately** from Level 1 (2 agents) to Level 7 (all 30 agents)
2. **Maintain quality** through two-stage verification at every significant step
3. **Self-regulate** via continuous monitoring and homeostatic triggers
4. **Handle failure** through escalation protocols and error recovery
5. **Achieve consensus** via formal consensus protocols for council operations

The architecture embodies the user's vision: a biological OS with homeostasis, feedback loops, and self-correction—all in service of الإحسان (excellence) for the sake of Allah.

---

## Appendix A: Quick Reference - Agent Directory

| Agent | Category | Model | Level | Primary Function |
|-------|----------|-------|-------|------------------|
| Web Search Agent | RESEARCHERS | Sonnet | 3+ | Web research |
| File Reader Agent | RESEARCHERS | Haiku | 3+ | Read project files |
| Domain Researcher: Arabic | RESEARCHERS | Sonnet | 3+ | Arabic linguistics |
| Domain Researcher: Pedagogy | RESEARCHERS | Sonnet | 3+ | Learning science |
| Domain Researcher: Islamic | RESEARCHERS | Opus | 3+ | Islamic scholarship |
| Parallel Search Coordinator | RESEARCHERS | Sonnet | 6+ | Orchestrate searches |
| Pattern Recognition Agent | ANALYSTS | Opus | 5+ | Find patterns |
| Contradiction Mapper | ANALYSTS | Opus | 5+ | Map tensions |
| Gap Analyzer | ANALYSTS | Opus | 5+ | Find blind spots |
| Risk Assessor | ANALYSTS | Sonnet | 6+ | Assess risks |
| Context Classifier | ANALYSTS | Sonnet | 3+ | Cynefin routing |
| Multi-Perspective Analyst | ANALYSTS | Opus | 4+ | 7 lenses |
| Assumption Verifier | VALIDATORS | Opus | 3+ | Verify assumptions |
| Source Checker | VALIDATORS | Sonnet | 3+ | Check sources |
| Internal Consistency Auditor | VALIDATORS | Opus | 4+ | Check consistency |
| External Benchmark Comparator | VALIDATORS | Sonnet | 6+ | Compare to standards |
| Purpose Alignment Checker | VALIDATORS | Opus | 5+ | Maqasid alignment |
| Two-Stage Coordinator | VALIDATORS | Sonnet | 5+ | Orchestrate verification |
| Multi-Perspective Integrator | SYNTHESIZERS | Opus+Ext | 4+ | Integrate lenses |
| Cross-Model Synthesizer | SYNTHESIZERS | Opus+Ext | 7 | Council synthesis |
| Summary Generator | SYNTHESIZERS | Sonnet | 6+ | Summarize |
| Decision Synthesizer | SYNTHESIZERS | Opus | 5+ | Synthesize decisions |
| File Writer | EXECUTORS | Sonnet | 2+ | Write files |
| Command Executor | EXECUTORS | Haiku | 3+ | Run commands |
| Communication Formatter | EXECUTORS | Sonnet | 1+ | Format output |
| Checkpoint Writer | EXECUTORS | Haiku | 6+ | Save state |
| Token Usage Monitor | MONITORS | Haiku | 1+ | Track tokens |
| Quality Checkpoint Agent | MONITORS | Sonnet | 3+ | Sample quality |
| Feedback Loop Manager | MONITORS | Sonnet | 4+ | Track feedback |
| Error Recovery Agent | MONITORS | Opus | All | Handle errors |

---

## Appendix B: Handoff File Structure

```
outputs/
├── agent-handoffs/
│   ├── [task-id]-researcher-to-analyst.json
│   ├── [task-id]-analyst-to-validator.json
│   ├── [task-id]-validator-to-synthesizer.json
│   ├── [task-id]-synthesizer-to-executor.json
│   └── [task-id]-executor-to-monitor.json
├── escalations/
│   └── [escalation-id]-[source]-escalation.json
├── council/
│   ├── [consensus-id]-claude-analysis.md
│   ├── [consensus-id]-gemini-analysis.md
│   ├── [consensus-id]-chatgpt-analysis.md
│   └── [consensus-id]-synthesis.md
└── checkpoints/
    └── [checkpoint-timestamp].md
```

---

## Appendix C: Protocol Quick Reference

### Handoff Protocol (5 steps)
1. Prepare handoff package (structured file)
2. Signal handoff (set handoff_ready = true)
3. Receive handoff (target reads and validates)
4. Proceed or reject (with specifics)
5. Continue task

### Escalation Protocol (5 steps)
1. Detect escalation need (confidence, complexity, sensitivity, error, novel)
2. Prepare escalation request (what attempted, why escalating, what needed)
3. Route to appropriate agent (Haiku→Sonnet→Opus→Council→User)
4. Higher agent processes
5. Original agent continues with guidance

### Consensus Protocol (7 steps)
1. Parallel independent analysis (same prompt, no cross-contamination)
2. Collect all outputs (wait for all or timeout)
3. Extract key claims (normalize language)
4. Map agreement/disagreement (full/majority/split/contradiction)
5. Analyze disagreements (why?)
6. Produce unified output (with confidence levels)
7. Document for audit (preserve all perspectives)

---

**Document Status:** PHASE 4 COMPLETE
**Created:** 2026-01-11
**Author:** Claude Opus 4.5 with Extended Thinking
**Next Phase:** Phase 5 - Skills & Tools Inventory

الحمد لله رب العالمين
