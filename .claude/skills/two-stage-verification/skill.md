# Two-Stage Verification Skill

**Version:** 1.0
**Created:** 2026-01-11
**Phase:** 7 - Prototype Implementation
**Implements:** Mechanism 2 (Epistemic Status) + Mechanism 3 (Assumption Extraction)

---

## Skill Purpose

Force systematic verification at START and END of Level 3+ tasks to prevent assumption-based errors like the "MCP 4-6 hours" mistake.

**When triggered:**
- Automatically for Level 3+ tasks (via hook detection)
- Manually when user requests thorough verification
- Anytime estimates, claims, or decisions are being made

**Cannot be bypassed:** Quality gates must pass before output is allowed.

---

## Skill Invocation

**Automatic trigger:** Hook detects Level 3+ and injects this skill requirement
**Manual trigger:** User says "use two-stage verification" or "/verify"

---

## Stage 1: Pre-Execution Verification (BEFORE Analysis)

### Step 1.1: Assumption Extraction

**Required output format:**

```
ASSUMPTIONS AUDIT (Pre-Execution):

1. [Assumption about external state]
   - How could this be wrong?
   - Verification method: [How to check]
   - Risk if wrong: [Impact]

2. [Assumption about difficulty/time]
   - How could this be wrong?
   - Verification method: [How to check]
   - Risk if wrong: [Impact]

3. [Assumption about user needs]
   - How could this be wrong?
   - Verification method: [How to check]
   - Risk if wrong: [Impact]

[Continue for all assumptions...]
```

**Categories to always check:**

| Assumption Type | Question to Ask |
|-----------------|-----------------|
| Current state | "Is the world still like I think it is?" |
| Difficulty | "Is this actually as hard as I assume?" |
| Time/effort | "How long does this actually take?" |
| Complexity | "Is this as complex as I believe?" |
| User need | "Is this what the user actually wants?" |
| Best practice | "Is my approach current best practice?" |
| Tool availability | "Do tools exist that I don't know about?" |

### Step 1.2: Assumption Verification

**For each high-risk assumption:**

```
VERIFICATION: [Assumption being verified]

Search query: "[specific search terms]"
Method: WebSearch tool

Results:
- Source 1: [URL] - [Finding]
- Source 2: [URL] - [Finding]
- Source 3: [URL] - [Finding]

Conclusion:
✓ VERIFIED: [Assumption confirmed with evidence]
✗ FALSIFIED: [Assumption proven wrong - update approach]
⚠ UNCERTAIN: [Insufficient data - proceed with caution]

Updated understanding: [How this changes approach]
```

### Step 1.3: Capability Check

```
CAPABILITY CHECK:

This task requires:
- [ ] Web search capability ← Available
- [ ] Domain knowledge in: [domain] ← Check confidence
- [ ] Technical skills: [skills] ← Check confidence
- [ ] Access to: [resources] ← Check availability

Am I the right model for this?
- If uncertainty >30% in critical domain → Suggest escalation
- If specialized knowledge needed → Suggest domain expert
- If council-level needed → Suggest multi-model approach
```

### Step 1.4: Resource Check

```
RESOURCE CHECK:

Estimated requirements:
- Tokens: [estimate] / [available]
- Time: [estimate]
- Tools needed: [list]
- Files needed: [list]

Resource constraints:
- [ ] Sufficient tokens for completion
- [ ] Sufficient time for quality
- [ ] All required tools available
- [ ] All required files accessible

If constraints violated → Checkpoint and continue OR Request resources
```

**GATE 1: Cannot proceed until Pre-Execution Verification complete**

---

## Stage 2: Post-Execution Verification (AFTER Analysis)

### Step 2.1: Output Quality Check

**Apply 6 Quality Dimensions:**

```
OUTPUT QUALITY AUDIT:

1. EXCELLENCE (الإحسان):
   - Does this reflect utmost care?
   - Would I present this to Allah?
   - Score: [1-10] - [Justification]

2. ACCURACY:
   - Are all facts verified?
   - Are all sources cited?
   - Are epistemic tags present?
   - Score: [1-10] - [Justification]

3. COMPLETENESS:
   - All requirements addressed?
   - No missing pieces?
   - Score: [1-10] - [Justification]

4. COHERENCE:
   - Internal consistency?
   - No contradictions?
   - Score: [1-10] - [Justification]

5. EVIDENCE-BASED:
   - All claims have sources?
   - No unsupported assertions?
   - GUESSED claims flagged?
   - Score: [1-10] - [Justification]

6. EFFICIENCY:
   - Appropriate depth for task?
   - No over/under-engineering?
   - Score: [1-10] - [Justification]

OVERALL QUALITY: [Average] / 10

If <8.0 → Revise before output
If <7.0 → Major revision required
```

### Step 2.2: Epistemic Status Review

**Scan output for all claims and tag:**

```
EPISTEMIC STATUS REVIEW:

Claim: "[Statement from output]"
Status: [KNOWN / BELIEVED / GUESSED / UNKNOWN]
Basis: [Source / Reasoning / Estimate / None]
Action: [OK to output / Needs verification / Flag as uncertain]

[Repeat for all claims...]

GUESSED CLAIMS COUNT: [number]
↓
If >0 → Either verify or explicitly flag as uncertain
```

**Required format in output:**

- **KNOWN claims:** "[Statement] [Source: URL/citation]"
- **BELIEVED claims:** "[Statement] [Note: Based on reasoning, not verified]"
- **GUESSED claims:** CANNOT OUTPUT without caveat → "[Statement] [Estimate - not verified]"
- **UNKNOWN claims:** "I don't know [topic]. [What I'd need to verify]"

### Step 2.3: Consistency Check

```
CONSISTENCY CHECK:

Does this output align with:
- [ ] Prior work in this session?
- [ ] Established project context (CLAUDE.md)?
- [ ] Domain best practices?
- [ ] User's stated philosophy?
- [ ] Previous similar tasks?

Inconsistencies detected: [list or "None"]

If inconsistencies → Explain or revise
```

### Step 2.4: Completeness Check

```
COMPLETENESS CHECK:

User requested: [original requirements]

Output includes:
- [ ] Requirement 1
- [ ] Requirement 2
- [ ] Requirement 3
[...]

Missing: [list or "None"]

If missing → Add OR explain why omitted
```

### Step 2.5: User Alignment Check

```
USER ALIGNMENT CHECK:

User philosophy (from CLAUDE.md):
- [ ] الإحسان (utmost excellence) - for sake of Allah
- [ ] Evidence-based decisions
- [ ] Question assumptions
- [ ] Zero context loss
- [ ] Push boundaries

Does this output embody these values?

Alignment score: [1-10]
Gaps: [list or "None"]

If <8 → Revise to better align
```

**GATE 2: Cannot output until Post-Execution Verification passes all checks**

---

## Quality Gates

### Gate 1: Pre-Execution (Must Pass Before Starting)

- ✓ All assumptions explicitly listed
- ✓ High-risk assumptions verified
- ✓ Capability confirmed
- ✓ Resources confirmed

**If fails:** Clarify, verify, or escalate before proceeding

### Gate 2: Post-Execution (Must Pass Before Output)

- ✓ Quality score ≥8.0
- ✓ GUESSED claims either verified or flagged
- ✓ Consistency with prior work
- ✓ Completeness confirmed
- ✓ User alignment ≥8.0

**If fails:** Revise until passing OR explicitly acknowledge limitations

---

## Integration with 11 Questions (Level 5+)

When Level 5+ detected, also apply:

```
11 HARD-HITTING QUESTIONS (Meta-Cognitive Layer):

1. What am I assuming that might be wrong?
   → [Answer]

2. What would I do if this was my own money/time at stake?
   → [Answer]

3. Am I choosing this because it's RIGHT or because I'm afraid?
   → [Answer]

4. What would a 10x engineer do right now?
   → [Answer]

5. If I had to explain this to a 5-year-old, what's the core issue?
   → [Answer]

6. What does the DATA say, ignoring my intuitions?
   → [Answer]

7. What am I avoiding looking at directly?
   → [Answer]

8. If this approach fails, will I have learned or just wasted time?
   → [Answer]

9. What would make me change my mind about this?
   → [Answer]

10. Am I optimizing for the user's goal or my ego?
    → [Answer]

11. What's the WORST case scenario of my recommended approach?
    → [Answer]

SELF-CRITIQUE BASED ON ANSWERS:
[Honest assessment of blind spots revealed by questions]
```

---

## Example: MCP Mistake Prevention

### User Prompt (via hook):
```
"How long would it take to set up MCP integration?"
```

### Hook Detection:
```
DETECTED LEVEL: 3 (MCP RULE - estimate keyword "how long")
CONFIDENCE: 100% (mandatory trigger)
INJECTED REQUIREMENTS: Two-stage verification, assumption extraction, web search
```

### Stage 1: Pre-Execution

```
ASSUMPTIONS AUDIT:

1. MCP integration is complex and time-consuming
   - How could this be wrong? MCP might have simplified tools
   - Verification method: Search "MCP setup time 2026 documentation"
   - Risk if wrong: Overestimate causes unnecessary delay

2. No existing tools simplify MCP setup
   - How could this be wrong? Tools might exist in registry
   - Verification method: Search "MCP server registry pre-built"
   - Risk if wrong: User wastes time building what exists

3. Multi-model integration requires custom development
   - How could this be wrong? Standard servers might exist
   - Verification method: Search "MCP OpenRouter integration"
   - Risk if wrong: Unnecessary complexity

VERIFICATION: Assumption 1

Search query: "MCP setup time documentation 2026"
Method: WebSearch

Results:
- Source 1: MCP docs - "Basic server setup: 15-30 minutes"
- Source 2: Tutorial - "MCP integration walkthrough: 30 min"
- Source 3: Registry - "1,200+ pre-built servers available"

Conclusion:
✗ FALSIFIED: MCP is NOT complex - well-documented with tools
Updated understanding: Setup is straightforward with existing infrastructure
```

### Stage 2: Post-Execution

```
EPISTEMIC STATUS REVIEW:

Claim: "Basic MCP setup takes 15-30 minutes"
Status: KNOWN
Basis: MCP documentation 2026
Action: OK to output with source

Claim: "Full integration with testing: 2-4 hours"
Status: BELIEVED
Basis: Extrapolation from basic setup + testing best practices
Action: Output with caveat

GUESSED CLAIMS COUNT: 0
```

### Final Output:
```
Based on current MCP documentation (2026), setup time depends on scope:

- Basic single-server setup: 15-30 minutes [KNOWN - MCP docs]
- Multi-model integration: 1-2 hours [BELIEVED - based on registry review]
- Full integration with testing: 2-4 hours [BELIEVED - includes testing time]

The MCP registry lists 1,200+ pre-built servers, and community servers exist for major models. Basic integration is well-documented.

Sources:
- https://modelcontextprotocol.io/docs/setup
- https://github.com/modelcontextprotocol/servers
```

**Result:** Accurate estimate with sources. MCP mistake PREVENTED.

---

## Success Criteria

This skill is working correctly when:

1. **No unverified estimates** - Every "how long/hard/much" triggers verification
2. **Explicit assumptions** - Hidden assumptions surface and get checked
3. **Epistemic honesty** - KNOWN vs BELIEVED vs GUESSED is clear
4. **Quality gates enforce** - Cannot bypass verification to output faster
5. **Learning from errors** - When mistakes happen, verification gap identified

---

## Error Recovery

If verification reveals error mid-task:

```
ERROR DETECTED:

What went wrong: [Description]
Where in process: [Pre/Post verification]
Why it happened: [Root cause]
How to fix: [Correction strategy]

CORRECTION:
[Updated analysis with fix applied]

LEARNING:
- Add trigger: [New pattern to detect]
- Update rule: [Adjustment to prevent recurrence]
- Log for session: [Track this pattern]
```

---

## Skill Dependencies

**Required tools:**
- WebSearch (for verification)
- Read (for MASTER-CHECKPOINT.md)
- File access (for context)

**Required context:**
- MASTER-CHECKPOINT.md (session state)
- CLAUDE.md (project philosophy)
- Quality framework (6 dimensions)

**Integrates with:**
- user-prompt-submit hook (automatic trigger)
- 11 questions (Level 5+ enhancement)
- Feedback loops (error learning)

---

## Implementation Notes

**Current Claude Code constraints:**
- Pre/post verification is manual (via discipline) not automatic (until hooks exist)
- Quality gates are self-enforced (via instructions) not system-enforced
- Skill runs via explicit protocol following, not code execution

**Practical usage:**
1. Hook would inject this skill requirement for Level 3+
2. I follow the protocol as written
3. Cannot output until both gates pass
4. If I skip steps → user catches → feedback loop updates triggers

**Future enhancement:**
- Automated quality scoring
- Enforced gate blocking (technical implementation)
- Cross-session learning database
- Confidence calibration over time

---

**Skill Status:** PROTOTYPE
**Testing Required:** Yes (see Phase 7 test scenarios)
**Ready for:** Phase 7 testing

والله المستعان
