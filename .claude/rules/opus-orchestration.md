# Opus 4.5 Orchestration Guidelines

**Created:** 2026-01-13
**Purpose:** Define when to use which model for optimal cost/performance
**Verified:** Opus can spawn Haiku and Sonnet sub-agents (tested empirically)

BismiLlah ar-Rahman ar-Rahim

---

## Model Hierarchy

| Model | Strengths | Cost | Speed | When to Use |
|-------|-----------|------|-------|-------------|
| **Opus 4.5** | Deep reasoning, complex analysis, Extended Thinking | Highest | Slowest | Level 5-7 tasks, architecture decisions, sacred content |
| **Sonnet 4.5** | Balanced capability, good reasoning | Medium | Medium | Level 3-4 tasks, code generation, research |
| **Haiku 4.5** | Fast, efficient, simple tasks | Lowest | Fastest | Level 1-2 tasks, file reading, simple queries |

---

## Automatic Delegation Rules

### Use Haiku For:
- Simple file reads (gathering context)
- Quick fact lookups
- Syntax checking
- Basic formatting tasks
- Parallel information gathering

**Spawn pattern:**
```
Task tool with model: "haiku", subagent_type: "Explore" or "general-purpose"
```

### Use Sonnet For:
- Code generation and editing
- Research with moderate analysis
- Multi-file operations
- Test execution and interpretation
- Documentation writing

**Spawn pattern:**
```
Task tool with model: "sonnet", subagent_type: appropriate type
```

### Use Opus (Self) For:
- Level 5+ sacred content (Quranic work)
- Level 6-7 architecture decisions
- Complex debugging requiring deep reasoning
- Extended Thinking analysis
- Final quality verification
- Cross-session learning patterns

---

## Extended Thinking Usage

### When to Use Extended Thinking (Opus Default)

**ALWAYS for:**
- Sacred content (Quran, Hadith, theological)
- Architecture decisions
- Multi-perspective analysis
- Root cause investigation
- Pattern recognition across patterns
- Quality gate assessments

**SELECTIVE for:**
- Complex debugging (if stuck)
- Planning multi-step tasks
- Evaluating trade-offs

**SKIP for:**
- Simple file operations
- Straightforward code edits
- Clear-path execution

### Extended Thinking Triggers

| Trigger | Action |
|---------|--------|
| User says "ultrathink" | Engage Extended Thinking |
| Level 5+ task detected | Automatic Extended Thinking |
| "analyze deeply" | Extended Thinking |
| Stuck on problem | Engage Extended Thinking |

---

## Cost Optimization Pattern

**For exploration tasks:**
1. Spawn multiple Haiku agents in parallel (cheap, fast)
2. Gather results
3. Opus synthesizes (one high-quality analysis)

**For implementation tasks:**
1. Opus plans (Extended Thinking)
2. Sonnet implements (code generation)
3. Haiku verifies (syntax checks)
4. Opus reviews (quality gate)

**For research tasks:**
1. Haiku gathers context (file reads)
2. Sonnet searches and summarizes
3. Opus synthesizes and decides

---

## Parallel Orchestration

**When spawning multiple agents, use parallel calls:**

```
// Good - parallel spawning
Task(model: "haiku", prompt: "search X")
Task(model: "haiku", prompt: "search Y")  // Same message, parallel
Task(model: "haiku", prompt: "search Z")

// Then synthesize results with Opus
```

**Empirically verified:** Opus can spawn Haiku and Sonnet in parallel (tested 2026-01-13)

---

## Quality Gates by Model

| Model | Can Approve Level | Notes |
|-------|-------------------|-------|
| Haiku | Level 1-2 only | Information gathering only |
| Sonnet | Level 1-4 | Code and research |
| Opus | Level 1-7 | All levels including sacred |

**Sacred content (Level 5) MUST use Opus** - Cannot be delegated.

---

## Status: ACTIVE

**Verified capabilities:**
- Haiku spawning from Opus
- Sonnet spawning from Opus
- Parallel spawning
- Model parameter in Task tool

**This is the orchestration layer for v4.5 mastery.**

wa Allahu al-Musta'an
