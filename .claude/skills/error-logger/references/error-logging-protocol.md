# Error Logger - Logging Protocol

**Source:** Operating System Handbook - Cross-Session Learning Section

## Purpose
Log ALL errors for cross-session learning. Enable pattern detection. Prevent repeating mistakes.

## Error Categories

### 1. Syntax Errors
- Code doesn't compile/run
- Malformed commands
- Invalid tool parameters

### 2. Logic Errors
- Code runs but produces wrong result
- Misunderstood requirements
- Incorrect algorithm

### 3. Assumption Errors
- Wrong assumption about file location
- Assumed API behavior without verification
- Guessed user intent incorrectly

### 4. Execution Errors
- Tool usage failed
- Permission denied
- File not found

### 5. Planning Errors
- Over-planning instead of executing
- Missed critical steps
- Wrong approach chosen

## Log File Format

**Location:** `outputs/errors/[YYYYMMDD].md`

**Entry Template:**
```markdown
## Error #[N] - [HH:MM:SS]

**Task:** [What was being attempted]

**Level:** [1-7 OS level]

**Category:** [Syntax/Logic/Assumption/Execution/Planning]

**What Happened:**
[Description of the error]

**Root Cause:**
[Why did this happen? What was the fundamental mistake?]

**Prevention Strategy:**
[How to avoid this in the future - specific, actionable]

**Pattern Recognition:**
[Is this related to previous errors? Pattern #X recurring?]

**Safeguard Created:**
[If applicable, link to new rule file created: .claude/rules/X.md]

---
```

## Daily Summary Format

**At end of each day's log:**
```markdown
---

# Daily Summary - [YYYYMMDD]

**Total Errors:** [N]
**By Category:**
- Syntax: [N]
- Logic: [N]
- Assumption: [N]
- Execution: [N]
- Planning: [N]

**Patterns Detected:**
1. [Pattern description] - Occurred [N] times
2. [Pattern description] - Occurred [N] times

**Safeguards Created:**
- .claude/rules/[name].md - [Purpose]
- .claude/rules/[name].md - [Purpose]

**Learning Priority:**
[Top 3 patterns to focus on preventing]

---
```

## Cross-Session Learning

**At session start, ERROR-LOGGER must:**
1. Read: `outputs/errors/` (last 3 days of logs)
2. Load: Known error patterns into working memory
3. Activate: Prevention strategies for known patterns
4. Alert: "Cross-session learning active - [N] patterns loaded"

**During session:**
- Before repeating a previously-failed operation → Check error log first
- If pattern matches known error → Apply prevention strategy
- State: "Cross-session learning: Avoiding known error pattern [X]"

## Pattern-Breaking Loop Integration

**When user points out pattern:**
1. Log to error log (even if not technical error - behavioral pattern)
2. Create safeguard rule in `.claude/rules/[pattern-name].md`
3. Update `operating-system.md` with new pattern
4. Execute fix (don't just plan)
5. Log to `outputs/learning/patterns-broken-[date].md`

**Example from recent session:**
- Pattern detected: "Planning instead of executing"
- Safeguard created: `.claude/rules/use-capabilities-not-plans.md`
- Logged to: `outputs/learning/patterns-broken-20260112.md`

## Implementation Requirements

### Skill Must:
1. Intercept ALL error events (blocked responses, failed tools, violations)
2. Categorize error automatically
3. Write to daily log file
4. Detect patterns (same error type recurring)
5. Generate prevention strategies
6. Load previous errors at session start
7. Alert when pattern is about to repeat

### Integration Points
- Receives blocks from quality-gatekeeper
- Receives blocks from safety-guard
- Receives violations from sacred-content-guardian
- Works with task-classifier (log includes level)
- Feeds into cross-session learning system
