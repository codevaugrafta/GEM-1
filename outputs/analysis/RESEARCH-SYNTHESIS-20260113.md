# Research Synthesis: v2.1.6 + Boris Cherny + Extended Thinking + Subagents

BismiLlah ar-Rahman ar-Rahim

**Date:** 2026-01-13
**Version Confirmed:** Claude Code 2.1.6

---

## PART 1: Key Discoveries

### From Boris Cherny (Creator of Claude Code)

**Source:** [paddo.dev](https://paddo.dev/blog/how-boris-uses-claude-code/), [VentureBeat](https://venturebeat.com/technology/the-creator-of-claude-code-just-revealed-his-workflow-and-developers-are)

| Technique | Description | Impact |
|-----------|-------------|--------|
| **5 Parallel Sessions** | Run 5 Claude instances in numbered tabs | Parallelization |
| **Plan Mode First** | Iterate on plan before executing | Quality |
| **CLAUDE.md as Memory** | Document every mistake for prevention | Learning |
| **Verification Loops** | Give Claude ways to verify its work | 2-3x quality |
| **PostToolUse Hooks** | Auto-format after code writes | Consistency |
| **Slash Commands** | Pre-built commands for repeated workflows | Speed |
| **Opus 4.5 + Thinking** | Best coding model, less steering needed | Efficiency |

**Critical Insight:**
> "Give Claude a way to verify its work... if Claude has that feedback loop, it will 2-3x the quality of the final result."

### From Extended Thinking Research

**Source:** [FindSkill.ai](https://findskill.ai/blog/claude-ultrathink-extended-thinking/)

| Level | Trigger | Budget | Use Case |
|-------|---------|--------|----------|
| Basic | "think" | ~4,000 tokens | Routine debugging, simple refactoring |
| Enhanced | "think hard" / "megathink" | ~10,000 tokens | API design, optimization |
| Maximum | "ultrathink" | ~32,000 tokens | Architecture, critical bugs |

**Critical Insight:**
> Extended thinking can HURT performance by 36% on intuitive tasks.
> "If a human would do worse by 'thinking too hard,' so will Claude."

### From v2.1.x Changelog

**Source:** [GitHub Releases](https://github.com/anthropics/claude-code/releases)

| Feature | Description | Benefit |
|---------|-------------|---------|
| **Tool hook timeout: 10 min** | Was 60 seconds | Long-running hooks work |
| **Agents continue after denial** | Try alternative approaches | Resilience |
| **--tools flag** | Restrict which tools available | Safety |
| **CLAUDE_CODE_FILE_READ_MAX_OUTPUT_TOKENS** | Override file read limit | Large files |
| **PermissionRequest hook** | Auto approve/deny requests | Automation |
| **Interleaved thinking** | Think between tool calls | Better reasoning |
| **Skills hot-reload** | No restart needed | Iteration |

### From Subagent Research

**Source:** [zachwills.net](https://zachwills.net/how-to-use-claude-code-subagents-to-parallelize-development/)

| Pattern | Description | Use Case |
|---------|-------------|----------|
| **Context Isolation** | Each specialist gets own 200k | Quality preservation |
| **Parallel Execution** | Independent tasks run concurrently | Speed |
| **Hub-and-Spoke** | Central routing prevents chaos | Orchestration |
| **Sequential Handoffs** | Output feeds next agent | Automation |

---

## PART 2: Gaps in Our Current OS

| Gap | Current State | Research Says |
|-----|---------------|---------------|
| **No verification hooks** | Stop hook only | PostToolUse for immediate feedback |
| **No slash commands** | Skills exist but verbose | Slash commands for speed |
| **Thinking budget not matched** | Always ultrathink | Match to task complexity |
| **No PermissionRequest hook** | Manual permissions | Auto-approve safe patterns |
| **CLAUDE.md not team-scale** | 597 lines static | Should grow with corrections |
| **No parallel sessions** | Single thread | 5 parallel for speed |

---

## PART 3: Immediate Actions

### Action 1: Add PermissionRequest Hook

Pre-approve safe patterns:
```json
"PermissionRequest": [{
  "hooks": [{
    "type": "command",
    "command": ".claude/hooks/permission-auto.sh"
  }]
}]
```

### Action 2: Enhance PostToolUse Hook

Add verification feedback:
```bash
# After Write/Edit, run syntax check AND report to Claude
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" ]]; then
    # Existing syntax check...
    # ADD: Inject verification result into context
fi
```

### Action 3: Create Slash Commands

| Command | Purpose |
|---------|---------|
| `/verify` | Run verification on current file |
| `/checkpoint` | Create checkpoint with context |
| `/commit-push` | Commit, push, create PR |
| `/audit` | Run 8-layer audit on file |

### Action 4: Add Thinking Budget Matching

Update os-activation.sh to:
- Level 1-2: No extended thinking
- Level 3-4: "think" budget
- Level 5-6: "think hard" budget
- Level 7: "ultrathink" budget

### Action 5: Document Boris's Patterns

Add to CLAUDE.md:
- Verification loops = 2-3x quality
- Plan mode before execution
- Multiple simple sessions > one overloaded

---

## PART 4: Principles Extracted

### Principle 1: Verification > Execution

Don't optimize for executing fast. Optimize for VERIFYING that execution was correct.
Boris's data: 2-3x quality improvement from verification loops.

### Principle 2: Match Thinking to Complexity

Extended thinking is NOT always better. 36% worse on intuitive tasks.
Use the right tool for the task.

### Principle 3: Context Isolation = Quality

Single overloaded session degrades. Multiple focused sessions preserve quality.
Each specialist gets fresh 200k context.

### Principle 4: Accumulated Corrections Compound

CLAUDE.md should GROW with every mistake. This is living memory.
Boris's team: 2.5k tokens and growing.

### Principle 5: Plan First, Execute Second

"A good plan is really important!" - Boris Cherny
Iterate on plan until satisfied, THEN auto-accept mode.

---

## PART 5: Application to Our OS

| Current OS Feature | Enhancement Based on Research |
|--------------------|-------------------------------|
| Protocol 0 (multi-loop) | Add: Match thinking to complexity |
| Trigger words | DONE: Now working in v4.1-bash |
| Error logging | Add: Automatic CLAUDE.md updates |
| Quality gates | Add: PostToolUse verification |
| Skills | Convert to slash commands |
| Hooks | Add: PermissionRequest, enhance PostToolUse |

---

## Sources

- [Boris Cherny Workflow - paddo.dev](https://paddo.dev/blog/how-boris-uses-claude-code/)
- [Claude Code Creator Workflow - VentureBeat](https://venturebeat.com/technology/the-creator-of-claude-code-just-revealed-his-workflow-and-developers-are)
- [Extended Thinking Levels - FindSkill.ai](https://findskill.ai/blog/claude-ultrathink-extended-thinking/)
- [Subagent Parallelization - zachwills.net](https://zachwills.net/how-to-use-claude-code-subagents-to-parallelize-development/)
- [GitHub CHANGELOG](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md)
- [GitHub Releases](https://github.com/anthropics/claude-code/releases)

---

wa Allahu al-Musta'an.
