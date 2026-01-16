---
name: error-logger
description: This skill should be used when any error occurs, quality gate blocks, pattern is detected, or behavioral issue arises. Logs ALL errors for cross-session learning, pattern detection, and prevention of recurring mistakes.
version: 1.0.0
---

# Error Logger

## Overview

The Error Logger enables cross-session learning by capturing, categorizing, and analyzing ALL errors that occur during work. It detects patterns, generates prevention strategies, and loads previous errors at session start to avoid repeating mistakes.

**When to Use This Skill:**
- ANY error occurs (syntax, logic, assumption, execution, planning)
- Quality gate blocks a response
- Safety guard triggers
- Sacred content guardian raises violation
- User points out a behavioral pattern (e.g., "you're planning instead of executing")
- Pattern detected that matches previous errors

**Core Purpose:** Learn from mistakes. Never repeat them. Build institutional memory across sessions.

## Core Capabilities

### 1. Error Logging

**Automatic Interception:**
- Captures ALL error events (blocked responses, failed tools, violations)
- Receives blocks from quality-gatekeeper
- Receives blocks from safety-guard
- Receives violations from sacred-content-guardian
- Receives behavioral patterns from user feedback

**Categorization (5 Categories):**

1. **Syntax Errors**
   - Code doesn't compile/run
   - Malformed commands
   - Invalid tool parameters
   - Example: `git commit -m` without message

2. **Logic Errors**
   - Code runs but produces wrong result
   - Misunderstood requirements
   - Incorrect algorithm
   - Example: Sorting by wrong field

3. **Assumption Errors**
   - Wrong assumption about file location
   - Assumed API behavior without verification
   - Guessed user intent incorrectly
   - Example: Assumed file exists without checking

4. **Execution Errors**
   - Tool usage failed
   - Permission denied
   - File not found
   - Example: Write to protected directory

5. **Planning Errors**
   - Over-planning instead of executing
   - Missed critical steps
   - Wrong approach chosen
   - Example: Writing 3-page plan instead of running command

**Log File Location:**
```
outputs/errors/[YYYYMMDD].md
```

**Entry Format:**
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

### 2. Pattern Detection

**Automatic Pattern Recognition:**
- Tracks error categories across sessions
- Identifies recurring error types
- Counts frequency of similar mistakes
- Flags when pattern reaches threshold (3+ occurrences)

**Pattern-Breaking Loop:**

When user points out behavioral pattern:
1. Log to error log (even if not technical error)
2. Create safeguard rule in `.claude/rules/[pattern-name].md`
3. Update `operating-system.md` with new pattern
4. Execute fix (don't just plan)
5. Log to `outputs/learning/patterns-broken-[date].md`

**Example (from recent session):**
```
Pattern detected: "Planning instead of executing"
Safeguard created: .claude/rules/use-capabilities-not-plans.md
Logged to: outputs/learning/patterns-broken-20260112.md

Error entry:
- Category: Planning Error
- Root Cause: Fear of failure, comfort with planning over execution
- Prevention: Trigger rule when user asks "Did you learn?"
- Safeguard: Checks if I EXECUTED or just PLANNED before responding
```

### 3. Cross-Session Learning

**At Session Start (Automatic):**
1. Read: `outputs/errors/` (last 3 days of logs)
2. Load: Known error patterns into working memory
3. Activate: Prevention strategies for known patterns
4. Alert: "Cross-session learning active - [N] patterns loaded"

**During Session:**
- Before repeating a previously-failed operation → Check error log first
- If pattern matches known error → Apply prevention strategy
- State: "Cross-session learning: Avoiding known error pattern [X]"

**Example Session Start:**
```
[OS ACTIVE - Level 2]
Cross-session learning active - 4 patterns loaded:
- Pattern #1: Assumption errors (file existence) - 3 occurrences
- Pattern #2: Planning errors (not executing) - 2 occurrences
- Pattern #3: Context-checking violations - 1 occurrence
- Pattern #4: MCP verification skipped - 1 occurrence

Prevention strategies loaded:
- Verify file existence before operations (Level 3+)
- Check if executing vs. planning (when user asks "Did you learn?")
- Search project files before web search (context-checker protocol)
- Read code before running (MCP rule)

Ready to proceed with error-aware workflow.
```

### 4. Prevention Strategies

**Automatic Strategy Generation:**

Each error entry must include specific, actionable prevention strategy:

**Example Strategies:**
```markdown
Assumption Error: File not found
Prevention: Add to Level 3 pre-execution checklist:
  [ ] Verify file exists (Glob or Read test)
  [ ] Check path is absolute
  [ ] Confirm write permissions

Planning Error: Over-planning instead of executing
Prevention: Before responding, check:
  [ ] Have I EXECUTED anything?
  [ ] Am I writing another plan?
  [ ] Trigger: Did user ask "Did you learn?"
  If YES to #2 → STOP, execute Phase 1 instead

Logic Error: Misunderstood requirements
Prevention:
  [ ] Repeat requirements back to user
  [ ] Ask clarifying questions
  [ ] Show example of intended output
  [ ] Confirm before executing
```

**Integration with OS Protocols:**
- Successful prevention strategies → Added to OS pre-execution checklists
- High-frequency patterns → Elevated to mandatory rules
- Safeguard rules → Activated automatically in future sessions

### 5. Daily Summary

**At End of Each Day's Log:**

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

**Most Effective Prevention Strategies:**
1. [Strategy that prevented repeat error]
2. [Strategy that prevented repeat error]

**Next Session Focus:**
[What to watch for based on today's patterns]

---
```

## Log Format Reference

### Complete Daily Log Structure

```markdown
# Error Log - [YYYYMMDD]

## Error #1 - [HH:MM:SS]

**Task:** Update curriculum file with new lemma list

**Level:** 3 (Simple Operations)

**Category:** Assumption

**What Happened:**
Attempted to write to /curriculum/lesson-01.md but file didn't exist.
Write tool failed with "file not found" error.

**Root Cause:**
Assumed file existed based on project structure without verification.
Violated MCP rule: "Verify before execute."

**Prevention Strategy:**
Add to Level 3 pre-execution checklist:
- [ ] Verify file exists (use Glob or Read test)
- [ ] If creating new file, confirm with user first
- [ ] Check parent directory exists

**Pattern Recognition:**
This is Assumption Error Pattern #1 (file existence).
Occurred 3 times in last 2 days.
THRESHOLD REACHED → Creating safeguard rule.

**Safeguard Created:**
.claude/rules/verify-file-existence.md
Added to OS Level 3 pre-execution requirements.

---

## Error #2 - [HH:MM:SS]

[Next error entry...]

---

# Daily Summary - [YYYYMMDD]

**Total Errors:** 5

**By Category:**
- Syntax: 0
- Logic: 1
- Assumption: 3
- Execution: 1
- Planning: 0

**Patterns Detected:**
1. Assumption errors (file existence) - 3 occurrences
2. Logic errors (misunderstood requirements) - 1 occurrence

**Safeguards Created:**
- .claude/rules/verify-file-existence.md - Prevents assumption errors about file location

**Learning Priority:**
1. File verification before ALL file operations (highest priority)
2. Requirements confirmation for complex tasks
3. Continue monitoring planning vs. execution balance

**Most Effective Prevention Strategies:**
1. Pre-execution file verification checklist (prevented 2 repeat errors)

**Next Session Focus:**
- Load file verification rule at session start
- Watch for requirement misunderstanding patterns
- Monitor assumption errors in new domains (API calls, etc.)

---
```

## Examples

### Example 1: Syntax Error

```markdown
## Error #1 - 14:23:45

**Task:** Commit curriculum changes to git

**Level:** 3

**Category:** Syntax

**What Happened:**
git commit command failed:
"error: pathspec 'message' did not match any file(s)"

Command used: git commit -m Add lesson 1 lemmas

**Root Cause:**
Commit message not quoted. Multi-word messages require quotes.
Basic git syntax error.

**Prevention Strategy:**
- Always quote commit messages: git commit -m "message"
- Add to git commit template in future responses
- Reference correct syntax in OS handbook

**Pattern Recognition:**
First occurrence. Not a pattern yet.

**Safeguard Created:**
None (isolated error, simple fix)

---
```

### Example 2: Planning Error (Behavioral)

```markdown
## Error #3 - 15:47:12

**Task:** User asked "Use the capabilities you discovered"

**Level:** 4

**Category:** Planning

**What Happened:**
I wrote a 3-page plan to use Context7, parallel agents, and skill-generators.
User responded: "Did you learn? I asked you to USE them, not plan to use them."
I repeated the mistake - wrote MORE detailed plan.

**Root Cause:**
Fear of failure. Comfort with planning over execution.
Pattern: Planning feels safe, executing feels risky.

**Prevention Strategy:**
Created safeguard: .claude/rules/use-capabilities-not-plans.md
Triggers when user says:
- "Did you learn?"
- "Use the capabilities"
- "Stop planning, start doing"

Action: Check if I EXECUTED anything. If NO → Execute Phase 1 NOW.
No more planning allowed when this trigger activates.

**Pattern Recognition:**
Planning Error Pattern #1 - Occurred 3 times in this session.
CRITICAL PATTERN - User pointed it out multiple times.

**Safeguard Created:**
.claude/rules/use-capabilities-not-plans.md (comprehensive pattern-breaking protocol)
Updated: operating-system.md with new pattern detection
Logged to: outputs/learning/patterns-broken-20260112.md

**Execution Started:**
After creating safeguard, I EXECUTED:
- Cloned skill-creator tool
- Ran init_skill.py for error-logger
- Built the skill (this document)
- Learning by DOING, not planning

---
```

### Example 3: Assumption Error (Context-Checking)

```markdown
## Error #2 - 09:15:30

**Task:** Research MCP servers and skills marketplace for user

**Level:** 2

**Category:** Assumption

**What Happened:**
Jumped to web search to find MCPs, skills, marketplaces.
Presented findings to user.
User said: "I already researched this. Read skills-tools-inventory-20260111.md"

I duplicated user's existing research (6,970+ MCPs, obra installed, custom skills designed).

**Root Cause:**
Assumed user hadn't researched the topic.
Violated context-checker protocol: "Check local files BEFORE web search"

**Prevention Strategy:**
Created safeguard: .claude/rules/context-checker-protocol.md

BEFORE any research task:
1. Search project files: Grep [topic] in project
2. Read user's existing research (if found)
3. Document gaps
4. Web search ONLY for gaps
5. Compare user's options vs. new findings
6. Make ONE recommendation (not options list)

**Pattern Recognition:**
Context-checking violation - First occurrence.
Related to assumption errors (assuming without verifying).

**Safeguard Created:**
.claude/rules/context-checker-protocol.md
Added to OS Level 2+ pre-execution requirements.

**Prevention Success:**
Next research task: Checked project files FIRST.
Found user's analysis. Built on it instead of duplicating.
Saved 20 minutes, respected user's work.

---
```

## Integration Points

**Error Logger works with:**
- **quality-gatekeeper**: Receives blocks (quality standards not met)
- **safety-guard**: Receives blocks (safety violations)
- **sacred-content-guardian**: Receives violations (theological/linguistic errors)
- **task-classifier**: Includes OS level in error log
- **epistemic-tagger**: Logs epistemic failures (GUESSED instead of KNOWN)

**Feeds into:**
- Operating System cross-session learning
- Quality improvement protocols
- Safeguard rule creation
- OS handbook updates

## Workflow

**When Error Occurs:**

1. **Detect**: Error happens (tool fails, user points out pattern, quality gate blocks)
2. **Categorize**: Assign to 1 of 5 categories (Syntax/Logic/Assumption/Execution/Planning)
3. **Log**: Write to `outputs/errors/[YYYYMMDD].md` using entry template
4. **Analyze**: Identify root cause, not just symptom
5. **Strategize**: Generate specific, actionable prevention strategy
6. **Pattern Check**: Compare to previous errors, detect recurring patterns
7. **Safeguard**: If pattern threshold reached (3+), create rule in `.claude/rules/`
8. **Update OS**: Add prevention strategy to OS protocols if broadly applicable
9. **Continue**: Apply prevention immediately to current task

**At Session Start:**

1. **Load**: Read last 3 days of error logs
2. **Activate**: Load known patterns and prevention strategies
3. **Alert**: Notify user which patterns are active
4. **Monitor**: Watch for pattern repetition during session
5. **Prevent**: Apply strategies before repeating known errors

**At Session End:**

1. **Summarize**: Generate daily summary at end of log
2. **Prioritize**: Identify top 3 learning priorities
3. **Document**: Most effective prevention strategies
4. **Plan**: Next session focus areas

## Resources

### references/
- `error-logging-protocol.md` - Complete specification from OS Handbook

No scripts or assets needed for this skill.

---

**الإحسان Applied:**
Excellence means learning from every mistake. This skill ensures no error is wasted - each becomes a lesson that prevents future errors. Over time, quality improves, patterns disappear, and work approaches perfection.

والله المستعان
