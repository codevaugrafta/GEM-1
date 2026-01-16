# Hook Chain Pattern - Transcending 8 Types

## The Insight

The 8 hook types aren't a CEILING - they're BUILDING BLOCKS.

By chaining hooks strategically, we create EMERGENT behaviors that didn't exist in any single hook.

## Current Chain: Verification Pipeline

```
SessionStart → UserPromptSubmit → PreToolUse → [Operation] → PostToolUse → Stop
    ↓              ↓                  ↓                           ↓           ↓
Load learned   Classify task      Validate         [If PostToolUse    Log learning
patterns       Inject reqs        operation         worked, verify]    Quality gate
```

### What This Chain Creates

**Not just 6 hooks, but ONE INTEGRATED SYSTEM:**

1. **Cross-Session Memory** (SessionStart + Stop)
   - Stop logs patterns
   - SessionStart loads them
   - Memory PERSISTS across sessions

2. **Task-Aware Safety** (UserPromptSubmit + PreToolUse)
   - UserPromptSubmit classifies level
   - PreToolUse applies level-appropriate safety
   - Safety is CONTEXTUAL, not generic

3. **Verification Loop** (PreToolUse + PostToolUse + Stop)
   - Pre validates preconditions
   - Post validates postconditions
   - Stop validates session quality
   - THREE LAYERS of verification

## Transcendence Patterns

### Pattern 1: Hook Communication

Hooks can communicate through SHARED STATE:

```bash
# In PreToolUse hook:
echo "$TOOL_NAME" >> /tmp/claude-session-operations.log

# In Stop hook:
cat /tmp/claude-session-operations.log | analyze_session
```

This creates INTER-HOOK communication that didn't exist in any single hook.

### Pattern 2: Conditional Chains

Hooks can enable/disable other hooks:

```bash
# In UserPromptSubmit:
if [[ "$LEVEL" == "5" ]]; then
    export SACRED_MODE=true  # Downstream hooks check this
fi

# In PreToolUse:
if [[ "$SACRED_MODE" == "true" ]]; then
    # Apply stricter validation
fi
```

### Pattern 3: Recursive Hooks

A hook can TRIGGER another hook indirectly:

```bash
# In Stop hook:
if [[ "$QUALITY_SCORE" -lt 70 ]]; then
    # Write to file that SessionStart will read
    echo "LOW_QUALITY_SESSION" >> .claude/state/quality-history.txt
fi

# In SessionStart (next session):
if grep -q "LOW_QUALITY_SESSION" .claude/state/quality-history.txt; then
    # Inject stricter requirements
fi
```

This creates a FEEDBACK LOOP across sessions.

## Beyond 8: Virtual Hook Types

By combining patterns, we create "virtual" hooks:

| Virtual Hook | Composition | Behavior |
|--------------|-------------|----------|
| PreResponse | Protocol 0 + UserPromptSubmit | Self-check before responding |
| CrossSession | SessionStart + Stop | Memory across sessions |
| LevelAware | UserPromptSubmit + PreToolUse | Context-sensitive safety |
| QualityLoop | Stop(N) → SessionStart(N+1) | Recursive improvement |

## The Principle

**8 types × composition = infinite patterns**

We don't need more hook types. We need to USE the composition creatively.

## Implementation Status

| Chain | Implemented? | Evidence |
|-------|--------------|----------|
| Memory (Session→Stop) | Yes | learning-session-start.sh + self-learning-stop.sh |
| Safety (Prompt→Pre) | Yes | os-activation.sh → safety-*.sh |
| Quality (Pre→Post→Stop) | Partial | Missing PostToolUse |
| Feedback Loop | Yes | Stop writes, SessionStart reads |

## Next: Implement PostToolUse

The missing piece in our chain:

```bash
# .claude/hooks/post-tool-verify.sh
# Verify tool operations succeeded, log for quality
```

---

BismiLlah - Transcendence through composition.
