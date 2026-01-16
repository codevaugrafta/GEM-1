# Research-Before-Conclude Protocol (Extension of MCP Rule)

**Core principle:** RESEARCH BEFORE CONCLUDE. ALWAYS.

---

## Why This Exists

The pattern this prevents:
```
Test → Unexpected result → Immediate conclusion → User catches it
```

What should happen:
```
Test → Research (multiple sources) → Cross-reference → Evidence-based conclusion
```

Real example from this project:
- Claimed: "External mechanisms cannot change internal processing defaults"
- Reality: External mechanisms CAN change behavior (trigger words, hooks, system prompts)
- Root cause: Stated with BELIEVED confidence without research
- Lesson: BELIEVED is NOT KNOWN. Research required.

---

## The Protocol

### When It Applies

This protocol applies when making conclusions about:
- Tool capabilities or limitations
- System behavior
- Error causes
- Best practices
- "What's possible" statements

**Level 2+ conclusions require this protocol.**

### Mandatory Research Steps

Before ANY conclusion about tools/capabilities:

1. **Search Context7** for official documentation
   ```
   mcp__context7__resolve-library-id → mcp__context7__query-docs
   ```

2. **Web search** for real-world usage
   - Blog posts
   - Medium articles
   - Forum discussions
   - YouTube tutorials

3. **Check GitHub** for working implementations
   - Search for the specific feature/capability
   - Look at how others solved similar problems

4. **Review changelogs** for recent changes
   - Features added/removed
   - Breaking changes
   - Known issues

5. **Search forums** for known issues
   - Stack Overflow
   - Reddit
   - Discord communities

### Quality Gate

```
Before concluding:
[ ] Did I research documentation?
[ ] Did I find real-world examples?
[ ] Did I check for known issues?
[ ] Do I have evidence for my conclusion?
[ ] Am I using KNOWN vs BELIEVED correctly?
```

**If ANY checkbox empty → STOP, complete research first**

---

## The Epistemic Connection

This protocol enforces epistemic honesty:

| Tag | Research Required? | Can State As Fact? |
|-----|-------------------|-------------------|
| KNOWN | No (already verified) | Yes |
| BELIEVED | YES (confidence ≠ verification) | No |
| GUESSED | YES | No |
| UNKNOWN | YES | No |

**Critical insight:** BELIEVED requires research.
- High confidence is NOT verification
- Feeling sure is NOT the same as knowing
- Only KNOWN claims can be stated without research

---

## Examples

### WRONG (What I did)

```
Conclusion: "External mechanisms cannot change internal processing defaults"
Evidence: None (just believed it)
Tag used: None stated, but was BELIEVED
Result: User had to ask "Did you actually research it?"
```

### RIGHT (What I should have done)

```
Question: Can external mechanisms change internal processing defaults?
Research:
  - Context7: Claude Code documentation
  - WebSearch: "claude code trigger words thinking"
  - GitHub: Claude Code implementation examples
Evidence found:
  - Trigger words exist (think/megathink/ultrathink)
  - --append-system-prompt flag exists
  - Hooks can inject context
Conclusion: KNOWN - External mechanisms CAN change behavior
```

---

## Integration with Protocol 0

Protocol 0 Layer 3 (Epistemic Verification) triggers this protocol:

> "For ANY claim that is NOT KNOWN (including BELIEVED): RESEARCH BEFORE STATING"

This protocol defines HOW to do that research.

---

## The Test

If user asks "Did you research that?" → This protocol failed.

Research should be done BEFORE stating conclusions, not after being challenged.

---

wa Allahu al-Musta'an
