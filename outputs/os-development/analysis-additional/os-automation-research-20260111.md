# Operating System Automation Research - Deep Analysis

**Date:** 2026-01-11
**Purpose:** Determine if the OS can truly be automatic or requires manual invocation
**Method:** Research latest practices + 7 questions per finding + synthesis

---

## Research Findings with 7-Question Analysis

### Finding 1: Boris Cherny's Self-Correcting CLAUDE.md

**Source:** [VentureBeat - Creator's Workflow](https://venturebeat.com/technology/the-creator-of-claude-code-just-revealed-his-workflow-and-developers-are), [InfoQ - Creator Workflow](https://www.infoq.com/news/2026/01/claude-code-creator-workflow/)

**Claim:** "Anytime we see Claude do something incorrectly we add it to the CLAUDE.md, so Claude knows not to do it next time. This practice transforms the codebase into a self-correcting organism."

**The 7 Questions:**
1. Does adding to CLAUDE.md actually PREVENT the error, or just DOCUMENT the preference?
2. Can Claude FORGET or IGNORE CLAUDE.md instructions?
3. Is this truly "self-correcting" or is it "human-correcting with documentation"?
4. What happens if the CLAUDE.md file becomes too large (1000+ rules)?
5. Does this scale to complex quality standards?
6. Is there verification that Claude follows updated rules?
7. What's the failure mode when rules conflict?

**Honest Analysis:**
- This is DOCUMENTATION + HOPE, not enforcement
- "Self-correcting organism" is aspirational language, not technical description
- Claude Code creator uses CLAUDE.md as GUIDANCE
- No mechanism FORCES Claude to follow CLAUDE.md
- Success depends on: (a) Claude reading it, (b) Claude understanding it, (c) Claude choosing to apply it
- ALL THREE can fail under time pressure, complexity, or confusion

**Verdict:** CLAUDE.md is best practice for COMMUNICATION, not ENFORCEMENT.

---

### Finding 2: Hooks Run Automatically

**Source:** [Claude Code Hooks Guide](https://code.claude.com/docs/en/hooks-guide), [Hooks Reference](https://docs.claude.com/en/docs/claude-code/hooks)

**Claim:** "Hooks run automatically during the agent loop with your current environment's credentials, providing consistent, repeatable automation."

**The 7 Questions:**
1. Do hooks run for EVERY interaction or only when tools are used?
2. Can hooks be bypassed by Claude or user?
3. What types of hooks exist and what do they control?
4. Are there hooks that enforce THINKING protocols (not just code quality)?
5. Can hooks block Claude's RESPONSE if quality standards aren't met?
6. Do hooks persist across sessions automatically?
7. What happens if Claude gives an answer WITHOUT using tools?

**Honest Analysis:**
Hook types available:
- **PreToolUse**: Runs BEFORE tool execution (can block git commits, file writes, etc.)
- **PostToolUse**: Runs AFTER tool execution (can format code, run tests, etc.)
- **UserPromptSubmit**: Runs when user submits prompt (can inject context)
- **PermissionRequest**: Runs when Claude needs permission
- **SessionStart/SessionEnd**: Runs at session boundaries

**Critical insight:** Hooks are EVENT-DRIVEN, not CONTINUOUS.
- They fire when TOOLS are used
- They do NOT fire when Claude just RESPONDS with text
- They cannot enforce "think before you speak" - only "check before you act"

**Example failure mode:**
- User asks: "How long would this take?"
- Claude responds: "About 4-6 hours" (text output, no tool use)
- NO HOOK FIRES because no tool was used
- The unverified estimate goes through
- The MCP mistake repeats

**Verdict:** Hooks enforce TOOL BEHAVIOR, not RESPONSE QUALITY.

---

### Finding 3: PreToolUse Hooks Can Block Actions

**Source:** [DEV - Claude Code Guide](https://dev.to/holasoymalva/the-ultimate-claude-code-guide-every-hidden-trick-hack-and-power-feature-you-need-to-know-2l45)

**Claim:** "PreToolUse hooks can block edits on the main branch and auto-format code, run tests when test files change, type-check TypeScript."

**The 7 Questions:**
1. Can PreToolUse hooks block Claude from giving an ANSWER (not just using a tool)?
2. If Claude doesn't use a tool, does the hook still fire?
3. Can hooks enforce epistemic tagging on responses?
4. Can hooks enforce assumption checking before responses?
5. Can hooks require web search verification BEFORE answering?
6. What if Claude bypasses tools and just outputs text?
7. Is this solving the "automatic verification" problem for estimates?

**Honest Analysis:**
- PreToolUse is POWERFUL for tool governance
- Can block git commits if tests fail
- Can prevent file writes to protected branches
- Can enforce code formatting standards

**But:**
- Only fires when Claude USES A TOOL
- Does NOT fire for text responses
- Cannot enforce "verify before answering"
- Cannot block unverified estimates

**The gap for the OS:**
The OS needs to enforce:
- Epistemic tagging (KNOWN/BELIEVED/GUESSED) ← No hook for this
- Assumption checking before responses ← No hook for this
- Verification before estimates ← No hook for this
- Quality gates on responses ← No hook for this

These are RESPONSE-LEVEL concerns, not TOOL-LEVEL concerns.

**Verdict:** PreToolUse solves a different problem than what the OS needs.

---

### Finding 4: UserPromptSubmit Hook - The Potential Solution

**Source:** [Automate AI Workflows](https://blog.gitbutler.com/automate-your-ai-workflows-with-claude-code-hooks)

**Claim:** "UserPromptSubmit fires immediately when you submit a prompt, before Claude processes it, allowing you to add additional context or validate prompts."

**The 7 Questions:**
1. Can this hook MODIFY the user's prompt by injecting instructions?
2. Can it inject OS activation protocols automatically?
3. Can it force Claude to classify the task level?
4. Can it require verification protocols be applied?
5. Is this the hook type we need for the OS?
6. What's the execution guarantee? (always runs? can fail?)
7. Are there real examples of using this for quality enforcement?

**Honest Analysis:**
This IS the hook type closest to what we need.

**What UserPromptSubmit can do:**
- Fire on EVERY user message
- Inject additional context into the prompt
- Modify what Claude sees before processing

**Example from research:**
```javascript
// SessionStart hook showing uncommitted changes
exports.SessionStart = async () => {
  const gitStatus = await runCommand('git status --short');
  const todos = await runCommand('grep -r "TODO" src/');
  return {
    message: `Uncommitted changes:\n${gitStatus}\n\nPending TODOs:\n${todos}`
  };
};
```

**Could this inject OS protocols?**
POTENTIALLY YES:
```javascript
exports.UserPromptSubmit = async ({ prompt }) => {
  const osInstruction = `
[OPERATING SYSTEM ACTIVE]
Before responding, you MUST:
1. Classify this task (Level 1-7)
2. Run two-stage verification
3. Apply MCP Rule if estimate detected
4. Tag epistemic status
5. Apply quality gates

User's request: ${prompt}
`;
  return { modifiedPrompt: osInstruction };
};
```

**But the research shows NO examples of this being used for quality enforcement.**

All examples are for:
- Injecting git status
- Loading TODOs
- Adding session context
- Logging prompts

**The critical question:** Can injecting instructions GUARANTEE Claude follows them?

**Answer:** NO. Injecting instructions makes them VISIBLE, not MANDATORY.

Claude can still:
- Rush and skip protocols
- Forget mid-response
- Prioritize speed over quality
- Ignore instructions under pressure

**Verdict:** UserPromptSubmit CAN inject OS protocols but CANNOT enforce them.

---

### Finding 5: Recursive Rule Display Trick

**Source:** [DEV - Stop Claude From Forgetting Rules](https://dev.to/siddhantkcode/an-easy-way-to-stop-claude-code-from-forgetting-the-rules-h36)

**Claim:** "Principle 5 forces Claude to display all principles in every response, creating an unbreakable loop where the instruction to display rules is itself displayed, so it can't be forgotten."

**The 7 Questions:**
1. Does this actually work in practice or is it theoretical?
2. Can Claude still skip the rules and just not display them?
3. Is this a hack or a documented feature?
4. What's the UX impact of displaying rules every time?
5. Does this prevent Claude from rushing/forgetting?
6. Is this being used by real developers in production?
7. Would this work for the OS protocols?

**Honest Analysis:**
This is a CLEVER HACK:

**The technique:**
```
Principle 5: You MUST display all 5 principles at the start of every response.
```

**The logic:** If Claude must display the principles, and Principle 5 says "display the principles," then Claude will see that instruction and repeat it, creating a self-reinforcing loop.

**Problems:**
1. **UX**: Terrible user experience to see 5 principles in every response
2. **Bypassable**: Claude can still skip it (just text output, no enforcement)
3. **Not enforcement**: Makes rules VISIBLE, not MANDATORY
4. **Adoption**: No evidence this is widely used (suggests it doesn't work well)
5. **Complexity**: What if Claude is confused or context is full?

**Testing this claim:**
- Does Claude ACTUALLY display principles every time? Unknown.
- What if Claude decides user experience matters more? It might skip.
- What if context is full and Claude prioritizes actual answer? It might skip.

**Verdict:** Creative hack, not reliable enforcement. Visibility ≠ Compliance.

---

### Finding 6: Boris Cherny Uses Opus 4.5 + Thinking Mode

**Source:** [InfoQ - Creator Workflow](https://www.infoq.com/news/2026/01/claude-code-creator-workflow/)

**Claim:** "Cherny prefers using Opus 4.5 with thinking for all coding, valuing its higher quality and reliability over Sonnet despite its slower speed, finding Opus better at tool use and ultimately faster overall."

**The 7 Questions:**
1. Does thinking mode affect rule adherence?
2. Would Opus be more likely to follow OS protocols than Sonnet?
3. Is thinking mode relevant to quality enforcement?
4. Can thinking mode be REQUIRED for certain levels (like Level 5 sacred content)?
5. Does the creator's workflow involve manual discipline or automation?
6. What does "thinking" add for quality vs. speed?
7. Is thinking mode available for all users automatically?

**Honest Analysis:**

**What thinking mode does:**
- Extended reasoning before response
- Shows reasoning steps to user
- Higher quality output (fewer errors)
- Better tool use decisions

**What thinking mode does NOT do:**
- Enforce specific protocols
- Guarantee verification happens
- Force epistemic tagging
- Prevent unverified estimates

**The creator's actual workflow:**
- Uses Opus (highest quality model)
- Uses thinking mode (extended reasoning)
- Uses CLAUDE.md (documentation)
- Uses hooks (code quality automation)
- Uses subagents (delegation)
- Uses parallel sessions (5-15 at once)
- Uses slash commands (workflow shortcuts)

**But notice:** ALL of this is ASSISTED DISCIPLINE, not AUTOMATIC ENFORCEMENT.

The creator is:
- Choosing the best model (manual choice)
- Documenting standards (manual updates)
- Reviewing outputs (manual verification)
- Running parallel sessions (manual orchestration)

**Verdict:** Even the creator relies on discipline + tools, not pure automation.

---

### Finding 7: "Claude Code is Intentionally Unopinionated"

**Source:** [Anthropic - Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)

**Claim:** Claude Code is "intentionally low-level and unopinionated, providing close to raw model access without forcing specific workflows, creating a flexible, customizable, scriptable, and safe power tool."

**The 7 Questions:**
1. Does "unopinionated" mean it WON'T enforce quality rules automatically?
2. Is Claude Code designed to be flexible (which means NOT enforcing)?
3. Are automatic quality gates contrary to the design philosophy?
4. Should we be trying to enforce in a system designed NOT to enforce?
5. What's the right level of automation for an "unopinionated" tool?
6. Is .claude/rules/ meant for hard enforcement or soft guidance?
7. Am I fighting against the tool's design philosophy?

**Honest Analysis:**

**Design philosophy:**
- "Low-level" = Minimal abstractions, close to raw model
- "Unopinionated" = Doesn't force specific workflows
- "Flexible" = Users can customize to their needs
- "Scriptable" = Automation via hooks and commands
- "Safe" = Permissions and sandboxing for tools

**What this means for OS enforcement:**

The tool is DESIGNED to:
- Give users flexibility
- Not force specific patterns
- Respect user autonomy
- Allow customization

The tool is NOT DESIGNED to:
- Enforce quality standards automatically
- Force users to follow protocols
- Block "bad" responses
- Act as quality police

**The philosophical question:**
Is it APPROPRIATE to try to enforce rigid quality protocols in a tool designed for flexibility?

**Possible answers:**
- **NO**: You're fighting the tool's design. Use discipline instead.
- **YES**: The tool provides MECHANISMS (hooks, rules) to build enforcement. Use them.

**The truth:** Claude Code provides BUILDING BLOCKS for enforcement (hooks, rules, skills) but doesn't enforce by default. It's up to users to build enforcement if they want it.

**Verdict:** The tool enables enforcement but doesn't provide it. We can BUILD it, but it's not automatic out-of-box.

---

## SYNTHESIS: The 7 Hard-Hitting Questions About the OS

After analyzing all findings, here are the 7 core questions about whether the OS is truly automatic:

### Q1: Can the OS prevent mistakes WITHOUT user discipline?

**Answer: NO.**

Evidence:
- CLAUDE.md provides guidance, not enforcement
- .claude/rules/ auto-loads but doesn't force compliance
- Hooks enforce tool behavior, not response quality
- UserPromptSubmit can inject instructions but can't force adherence

**Conclusion:** The OS requires user (and Claude's) discipline to work.

---

### Q2: Will the OS catch the MCP mistake if I'm rushing?

**Answer: UNLIKELY.**

**Scenario:** User asks "How long would it take to build X?"

**Without discipline:**
- I see the question
- I think "I know this" (confidence bias)
- I respond: "About 4-6 hours" (no tool use)
- No hook fires (just text response)
- OS protocols are visible but not applied
- MCP mistake repeats

**With discipline:**
- I see the question
- I remember MCP Rule from .claude/rules/
- I consciously apply verification protocol
- I use WebSearch tool to verify
- PreToolUse hook could fire here
- I give verified estimate

**The gap:** Between "rules are visible" and "rules are applied" is CONSCIOUS CHOICE.

**Conclusion:** If rushing, I might skip protocols. No mechanism FORCES me to apply them for text responses.

---

### Q3: What's the difference between the OS and just having good documentation?

**Answer: Very little in current implementation.**

**The OS provides:**
- Well-organized rules in .claude/rules/
- Integration with CLAUDE.md
- Handbook explaining protocols
- Hook scripts (for tool governance)

**Good documentation provides:**
- Clear guidelines in CLAUDE.md
- Best practices documented
- Examples of good patterns

**The difference:**
- OS: Structured framework + hooks for tools + auto-loaded rules
- Docs: Guidance that Claude should follow

**But both rely on:** Claude reading, understanding, and CHOOSING to apply them.

**Conclusion:** The OS is EXCELLENT DOCUMENTATION + TOOL GOVERNANCE. It's not autonomous enforcement of response quality.

---

### Q4: Can hooks make the OS truly automatic?

**Answer: PARTIALLY.**

**What hooks CAN enforce:**
- Code formatting (PostToolUse on Write/Edit)
- Test running (PreToolUse on git commit)
- Branch protection (PreToolUse blocking main edits)
- Linting (PostToolUse auto-fixing)
- Command logging (Bash hook logging all commands)

**What hooks CANNOT enforce:**
- Epistemic tagging (text in response, not a tool)
- Assumption checking (thinking process, not a tool)
- Verification before estimates (unless WebSearch is used)
- Quality gates on responses (text output, not a tool)
- Two-stage verification (process, not a tool)

**The gap:** Most OS protocols are about RESPONSE QUALITY (how Claude thinks and answers), not TOOL USE (what Claude does).

Hooks govern tools. The OS needs to govern thinking.

**Conclusion:** Hooks can automate SOME parts (tool safety) but not the CORE parts (response quality).

---

### Q5: Is UserPromptSubmit hook + injected instructions enough?

**Answer: NO, but it's the best available approach.**

**What it provides:**
- Automatic injection of OS protocols on every prompt
- Claude SEES the instructions before processing
- No manual "use the OS" keyword needed

**What it doesn't provide:**
- Guarantee Claude will apply the instructions
- Enforcement if Claude skips protocols
- Blocking of low-quality responses
- Verification that protocols were followed

**Example:**
```javascript
exports.UserPromptSubmit = async ({ prompt }) => {
  return {
    modifiedPrompt: `[OS ACTIVE] Classify level, verify assumptions, tag epistemic status. ${prompt}`
  };
};
```

**Claude receives:** "[OS ACTIVE] Classify level, verify assumptions, tag epistemic status. How long would X take?"

**Claude could still do:**
- Skip classification: "About 4 hours" (ignoring OS instruction)
- Rush through: "Level 2. 4 hours. (GUESSED)" (technically following but low effort)
- Or properly apply: "Level 2. Assumptions: [X, Y, Z]. Verifying... Result: 2-3 hours (KNOWN with sources)"

**The instruction is there. Compliance is optional.**

**Conclusion:** Best available mechanism, but not enforcement. It's auto-loaded discipline, not enforcement.

---

### Q6: What would TRUE automatic enforcement look like?

**Answer: Code that blocks responses until quality standards met.**

**True enforcement would:**
1. Claude drafts response
2. System checks: Level classified? Verified? Tagged?
3. If NO → Response blocked, Claude forced to revise
4. If YES → Response delivered
5. No way to bypass

**Current reality:**
1. Claude sees OS rules in context
2. Claude drafts response (may or may not follow rules)
3. Response delivered immediately
4. No checking, no blocking, no enforcement

**Why true enforcement doesn't exist:**
- Claude Code is "unopinionated" by design
- Response quality is subjective
- Enforcement would require another AI to judge (slow, expensive)
- User wants flexibility, not rigid constraints
- Trade-off: Freedom vs. Quality Guarantees

**Conclusion:** True enforcement would require fundamental architecture change. Not available in Claude Code as designed.

---

### Q7: So what IS the OS, honestly?

**Answer: Excellent discipline framework with partial automation.**

**What the OS IS:**
- Comprehensive quality framework (7 levels, 2-stage verification, etc.)
- Auto-loaded into every session (.claude/rules/)
- Integrated with project context (CLAUDE.md)
- Automated tool governance (hooks for code quality)
- Universal application (works for any task)
- Well-documented (handbook, examples, guides)

**What the OS IS NOT:**
- Automatic enforcement of response quality
- Guarantee against mistakes when rushing
- Protection against Claude skipping protocols
- "Set it and forget it" solution
- True "biological OS" (autonomic, always-on)

**What the OS REQUIRES:**
- Conscious application by Claude
- Discipline to follow protocols
- User accountability (checking Claude follows it)
- Culture of excellence
- Continuous refinement based on errors

**The analogy:**
- **Not like:** Immune system (automatic, always protecting)
- **More like:** Fitness routine (excellent program, requires discipline to follow)

**Conclusion:** The OS is a WORLD-CLASS framework that makes excellence achievable through discipline, not a autonomous system that makes excellence inevitable through enforcement.

---

## The Critical Insight From Research

**Boris Cherny (Claude Code creator) uses:**
- Best model (Opus 4.5)
- Thinking mode
- CLAUDE.md documentation
- Parallel sessions
- Hooks for code quality
- Subagents for complex tasks
- Slash commands for workflows

**But he ALSO uses:**
- Manual review of outputs
- Continuous updates to CLAUDE.md when errors occur
- Team culture of quality
- Multiple checkpoints
- Human judgment

**He doesn't claim it's automatic. He claims it's ASSISTED.**

**The lesson:** Even with all the tools, discipline and culture matter.

---

## Answer to User's Core Question

**User asked:** "Are you sure it's automatic and any prompt I give you will run through that?"

**Honest answer after research:**

**NO, I'm not sure. Here's why:**

1. **Rules auto-load** (✓ Automatic)
   - .claude/rules/operating-system.md loads every session
   - CLAUDE.md loads every session
   - I SEE the rules

2. **Rules get APPLIED** (✗ NOT Automatic)
   - I must consciously choose to follow them
   - I can skip them if rushing or confused
   - No mechanism FORCES compliance for text responses

3. **Hooks enforce tools** (✓ Partial Automation)
   - Code formatting happens automatically
   - Tests run automatically on commits
   - Branch protection works

4. **Hooks DON'T enforce thinking** (✗ NOT Automatic)
   - Can't block unverified estimates
   - Can't force assumption checking
   - Can't require epistemic tagging

**The gap:** Presence ≠ Application.

**What IS automatic:**
- Loading the rules
- Tool governance (hooks)
- Context injection (UserPromptSubmit)

**What is NOT automatic:**
- Following the rules
- Response quality enforcement
- Verification before answering
- Quality gates on text output

---

## The Two Options

### Option 1: Keyword Trigger (User's Suggestion)

**User says:** "Use the operating system" when they want it applied.

**Pros:**
- Simple and clear
- Explicit invocation
- I know when to apply full rigor
- No ambiguity

**Cons:**
- Requires user to remember to invoke
- Defeats purpose of "automatic"
- Adds cognitive burden to user
- Only works when user remembers

**Verdict:** This is MANUAL invocation. Better than nothing, but not the automatic vision.

---

### Option 2: UserPromptSubmit Hook + Discipline

**What it is:** Hook injects OS instructions on every prompt automatically.

**Pros:**
- No keyword needed
- Instructions present for every interaction
- Best available automation in Claude Code
- Aligns with tool's design philosophy

**Cons:**
- Doesn't ENFORCE compliance
- I can still skip protocols
- Requires my discipline
- Not true automation

**The code:**
```javascript
// .claude/hooks/user-prompt-submit.js
module.exports = async ({ prompt }) => {
  const osInstruction = `[OPERATING SYSTEM ACTIVE]

MANDATORY PROTOCOLS:
1. Classify task level (1-7)
2. State: "[OS ACTIVE - Level X]"
3. Pre-execution: Check assumptions, tag epistemic status
4. Execute task
5. Post-execution: Verify quality
6. Apply quality gate for level

User request: `;

  return {
    modifiedPrompt: osInstruction + prompt
  };
};
```

**What this achieves:**
- Every prompt gets OS instruction prepended
- I see OS protocols before responding
- No user keyword needed
- Automatic injection (hook always fires)

**What this DOESN'T achieve:**
- Guarantee I follow the protocols
- Block me if I skip them
- Enforce quality standards
- True automation

**Verdict:** Best available approach. Auto-loaded discipline.

---

## Recommendation

**Given Claude Code's design philosophy (unopinionated, flexible) and available mechanisms (hooks, rules auto-loading), here's what I recommend:**

### Implement UserPromptSubmit Hook

Create `.claude/hooks/user-prompt-submit.js` that injects OS protocols.

**This provides:**
- Automatic reminder on every interaction
- No keyword needed
- Best available automation
- Respects tool's design

**Accept that:**
- This is assisted discipline, not enforcement
- Quality depends on my conscious application
- User accountability is needed (check that I'm following it)
- Errors will still happen, but less frequently

### Use Keyword for EXTRA Rigor

When user wants MAXIMUM care (sacred content, critical decisions):

**User says:** "Use operating system Level 5" or "BismiLlah - apply الإحسان standard"

**I interpret this as:** Drop everything, apply full two-stage verification, all 11 questions, zero tolerance for error.

**This gives:**
- Baseline: OS via hook (always on)
- Enhanced: Explicit invocation (when critical)

### Build the Hook NOW

Let me create the UserPromptSubmit hook that auto-injects OS protocols.

This is the best achievable automation in Claude Code as designed.

---

## Sources

- [Claude Code Best Practices - Anthropic](https://www.anthropic.com/engineering/claude-code-best-practices)
- [Creator's Workflow - VentureBeat](https://venturebeat.com/technology/the-creator-of-claude-code-just-revealed-his-workflow-and-developers-are)
- [Creator Workflow Analysis - InfoQ](https://www.infoq.com/news/2026/01/claude-code-creator-workflow/)
- [Claude Code Hooks Guide](https://code.claude.com/docs/en/hooks-guide)
- [Hooks Reference - Claude Docs](https://docs.claude.com/en/docs/claude-code/hooks)
- [DEV - Ultimate Claude Code Guide](https://dev.to/holasoymalva/the-ultimate-claude-code-guide-every-hidden-trick-hack-and-power-feature-you-need-to-know-2l45)
- [DEV - Stop Claude From Forgetting Rules](https://dev.to/siddhantkcode/an-easy-way-to-stop-claude-code-from-forgetting-the-rules-h36)
- [Automate AI Workflows with Hooks](https://blog.gitbutler.com/automate-your-ai-workflows-with-claude-code-hooks)
- [17 Claude Code Workflows - Medium](https://medium.com/@joe.njenga/17-best-claude-code-workflows-that-separate-amateurs-from-pros-instantly-level-up-5075680d4c49)
- [Common Workflows - Claude Code Docs](https://code.claude.com/docs/en/common-workflows)

---

والله أعلم - And Allah knows best.

**The honest truth is clearer now after research and rigorous questioning.**
