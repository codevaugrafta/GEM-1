# Agents vs Sub-Agents vs Skills: Precise Definitions

**Research Date:** 2026-01-13
**Purpose:** Conceptual clarity on three core Claude Code constructs
**Sources:** Anthropic official documentation, Claude Code docs, community analysis

---

## Executive Summary

These are THREE DISTINCT constructs with different purposes:

| Construct | What It Is | Where It Lives | When It Activates |
|-----------|------------|----------------|-------------------|
| **Agent (Main)** | The primary Claude instance in your conversation | Current conversation context | Always active |
| **Sub-Agent** | Independent Claude instance with separate context | Spawned via Task tool | On-demand delegation |
| **Skill** | Knowledge package (instructions + scripts) | `.claude/skills/` folder | Auto-loaded when relevant |

---

## 1. Agent (Main Agent)

### Official Definition

The main agent is **Claude Code itself** - the primary Claude instance running in your terminal that orchestrates all work.

**Source:** [Claude Code Docs - Agent SDK Overview](https://platform.claude.com/docs/en/agent-sdk/overview)

> "Claude Code is Anthropic's agentic coding tool that runs in your terminal. It reads your project, edits files, runs commands, and even creates commits — under your control."

### Key Characteristics

- **Single context window**: Everything you discuss stays in one conversation
- **Full tool access**: Read, Write, Edit, Bash, Grep, Glob, etc.
- **Continuous memory**: Remembers entire conversation history (until context limit)
- **User-facing**: You interact directly with this agent
- **Decision maker**: Decides when to use sub-agents, which skills to load

### Technical Architecture

**Source:** [Claude Code Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)

> "Claude often operates in a specific feedback loop: gather context → take action → verify work → repeat."

The main agent:
1. Receives user request
2. Loads relevant skills (if any match)
3. Spawns sub-agents (if specialized work needed)
4. Synthesizes results
5. Responds to user

### When You're Using Main Agent

- Every message you send to Claude Code
- Every response Claude gives you
- When Claude reads files, writes code, runs commands directly
- When Claude synthesizes sub-agent results

---

## 2. Sub-Agent

### Official Definition

**Source:** [Claude Code Docs - Sub-Agents](https://code.claude.com/docs/en/sub-agents)

> "Subagents are specialized AI assistants with their own context windows, custom system prompts, and specific tool permissions, available in Claude Code and the Claude Agent SDK, handling discrete tasks independently and returning results to the main agent."

### Key Characteristics

**1. Separate Context Window**

**Source:** [Medium - How Sub-Agents Work in Claude Code](https://medium.com/@kinjal01radadiya/how-sub-agents-work-in-claude-code-a-complete-guide-bafc66bbaf70)

> "Each custom agent operates with its own context window, separate from the delegating agent. This allows larger tasks to be completed without concerning the delegating agent with every detail, preventing different tasks from poisoning the context while maintaining peak performance."

**2. Custom System Prompts**

Every sub-agent has specialized instructions that define:
- Its personality
- Its expertise areas
- Its specific workflows
- Its constraints

**3. Selective Tool Access**

You control which tools each sub-agent can use:
- Code reviewer: Read, Grep only (no modifications)
- Developer agent: Read, Write, Edit, Bash
- Security auditor: Read, Grep, specific security tools

**4. Task Delegation**

**Source:** [Claude Code Docs - Sub-Agents](https://code.claude.com/docs/en/sub-agents)

> "Subagents cannot spawn other subagents, and if your workflow requires nested delegation, you should use Skills or chain subagents from the main conversation."

### Built-in Sub-Agents

Claude Code includes three built-in sub-agents:

| Sub-Agent | Purpose | Tools | When Used |
|-----------|---------|-------|-----------|
| **Explore** | Context gathering, file exploration | Read, Grep, Glob | Parallel file searches |
| **Plan** | Planning multi-step tasks | Read-only | Strategy development |
| **general-purpose** | Generic delegated work | Full toolset | Miscellaneous tasks |

**Source:** [Understanding Claude Code: Skills vs Commands vs Subagents](https://www.youngleaders.tech/p/claude-skills-commands-subagents-plugins)

### Custom Sub-Agents

You can create custom sub-agents in `.claude/agents/[name].md`:

```markdown
---
name: code-reviewer
description: Reviews code for quality, security, and best practices
model: sonnet  # Can specify model
tools:
  - Read
  - Grep
  - mcp__ide__getDiagnostics
skills:
  - code-quality-standards
  - security-patterns
---

# Code Reviewer Agent

You are a specialized code reviewer...
[Custom system prompt here]
```

**Source:** [ClaudeLog - Custom Agents](https://claudelog.com/mechanics/custom-agents/)

### When to Use Sub-Agents

**Source:** [Skills Explained Blog](https://www.claude.com/blog/skills-explained)

> "Use subagents when you need complete, self-contained agents designed for specific purposes that handle workflows independently."

**Use sub-agents when:**
- Need context isolation (prevent main conversation pollution)
- Need different tool permissions (restrict capabilities)
- Need parallel execution (multiple independent analyses)
- Need specialized expertise (security, performance, UX)
- Task is discrete and self-contained

**Don't use sub-agents when:**
- Task is simple one-off work
- You want continuous context from conversation
- Work requires tight integration with main discussion

### How Sub-Agents Are Invoked

**Main agent spawns sub-agents via Task tool:**

```
Task tool with:
- model: "haiku" | "sonnet" | "opus"
- subagent_type: "Explore" | "Plan" | "general-purpose" | "custom-agent-name"
- prompt: "What to do"
```

**User does NOT directly invoke sub-agents.** The main agent decides when to delegate.

---

## 3. Skills

### Official Definition

**Source:** [Claude Docs - Agent Skills Overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)

> "Skills are folders of instructions, scripts, and resources that Claude loads dynamically to improve performance on specialized tasks."

**Source:** [Claude Help Center - What are Skills?](https://support.claude.com/en/articles/12512176-what-are-skills)

> "Skills teach Claude how to complete specific tasks in a repeatable way, whether that's creating documents with your company's brand guidelines, analyzing data using your organization's specific workflows, or automating personal tasks."

### Key Characteristics

**1. Progressive Disclosure Architecture**

**Source:** [Equipping Agents for the Real World with Agent Skills](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills)

> "Skills work through progressive disclosure—Claude determines which Skills are relevant and loads the information it needs to complete that task, helping to prevent context window overload."

At startup, Claude loads only:
- Skill name
- Skill description
- Trigger patterns

**Full skill contents (instructions, scripts) are loaded ONLY when relevant.**

**2. Self-Contained Packages**

Each skill is a folder:
```
.claude/skills/[skill-name]/
├── SKILL.md              # Instructions + metadata (YAML frontmatter)
├── scripts/
│   └── main.py           # Executable tools
└── references/
    └── patterns.md       # Supporting documentation
```

**3. Model-Invoked (Automatic)**

**Source:** [Claude Code Docs - Skills](https://code.claude.com/docs/en/skills)

> "Skills are model-invoked: Claude decides which Skills to use based on your request. You don't need to explicitly call a Skill. Claude automatically applies relevant Skills when your request matches their description."

**4. Portable & Reusable**

Skills work across:
- Claude.ai (web interface)
- Claude Code (CLI)
- Claude Agent SDK
- Claude Developer Platform

**Source:** [GitHub - anthropics/skills](https://github.com/anthropics/skills)

### Skill Structure (SKILL.md)

```markdown
---
name: pdf-extractor
description: Extracts text and form fields from PDF files
version: 1.0.0
triggers:
  - "extract from PDF"
  - "read PDF file"
  - "parse PDF"
---

# PDF Extractor Skill

## When to Use
Load this skill when user asks to work with PDF files.

## Instructions
1. Use pypdf2 to read PDF
2. Extract text content
3. Extract form fields
4. Return structured data

## Tools Available
- scripts/extract_pdf.py (pre-written Python script)

## Usage
Run: `python scripts/extract_pdf.py --file [path]`
```

### Skill Scripts (Executable Tools)

**Source:** [Equipping Agents for the Real World with Agent Skills](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills)

> "Skills can also include code for Claude to execute as tools at its discretion. In our example, the PDF skill includes a pre-written Python script that reads a PDF and extracts all form fields. Claude can run this script without loading either the script or the PDF into context."

**This is critical:** Skills can contain executable code that Claude runs WITHOUT reading the code or loading files into context. Saves tokens massively.

### When to Use Skills

**Source:** [Skills Explained Blog](https://www.claude.com/blog/skills-explained)

> "Skills add knowledge to the current conversation, while subagents run in a separate context with their own tools."

**Use skills when:**
- You want ANY Claude instance to leverage the knowledge
- Knowledge is procedural ("how to do X")
- You want portable, reusable expertise
- You want to teach best practices, standards, workflows
- You want to extend capabilities without context bloat

**Don't use skills when:**
- You need isolated execution context (use sub-agent)
- You need restricted tool access (use sub-agent)
- Task is one-time custom work (just do it directly)

### Skills vs Prompts

**Source:** [Skills Explained Blog](https://www.claude.com/blog/skills-explained)

**Prompts:**
- Single-use instructions
- Must be pasted each time
- Not discoverable by Claude
- Context cost every use

**Skills:**
- Reusable across sessions
- Auto-discovered by Claude
- Loaded only when needed (progressive disclosure)
- No context cost until activated

---

## How They Work Together

### The Hierarchy

```
User Request
    ↓
Main Agent (decides strategy)
    ↓ (loads relevant knowledge)
Skills (provide "how to" instructions)
    ↓ (delegates specialized work)
Sub-Agents (execute independently)
    ↓ (return results)
Main Agent (synthesizes + responds to user)
```

### Example: Code Review Workflow

**User request:** "Review this codebase for security issues"

**Main Agent:**
1. Recognizes this is a code review task
2. Loads skill: `security-patterns` (provides security best practices)
3. Loads skill: `code-quality-standards` (provides code standards)
4. Spawns sub-agent: `security-reviewer` (custom sub-agent)

**Security Reviewer Sub-Agent:**
- Has separate context (doesn't pollute main conversation)
- Uses Read + Grep tools only (can't modify code)
- Has access to `security-patterns` skill (was explicitly given in agent config)
- Follows security-patterns instructions
- Returns structured report

**Main Agent:**
- Receives sub-agent report
- Synthesizes findings
- Presents to user in main conversation

### Skills + Sub-Agents Integration

**Source:** [Skills Explained Blog](https://www.claude.com/blog/skills-explained)

> "For example, a code-review subagent can use Skills for language-specific best practices, combining the independence of a subagent with the portable expertise of Skills."

**CRITICAL DETAIL:** Sub-agents do NOT automatically inherit skills from main conversation.

**Source:** [Claude Code Docs - Skills](https://code.claude.com/docs/en/skills)

> "Subagents do not automatically inherit Skills from the main conversation, and to give a custom subagent access to specific Skills, you must list them in the subagent's skills field."

**To give sub-agent access to skills:**

```markdown
---
name: code-reviewer
skills:
  - security-patterns
  - code-quality-standards
---
```

**Built-in sub-agents (Explore, Plan, general-purpose) do NOT have access to your skills.**

---

## Technical Comparison Table

| Aspect | Main Agent | Sub-Agent | Skill |
|--------|-----------|-----------|-------|
| **What it is** | Primary Claude instance | Independent Claude instance | Knowledge package |
| **Context** | Single, continuous | Separate, isolated | No context (just data) |
| **Activation** | Always active | Spawned on-demand | Loaded when relevant |
| **Lifespan** | Entire session | Single task | Persistent (across sessions) |
| **Tool access** | Full toolset | Configurable subset | None (provides tools to agents) |
| **Can spawn sub-agents?** | Yes | No | N/A |
| **Can use skills?** | Yes (auto) | Yes (if configured) | N/A |
| **User interaction** | Direct | Indirect (via main agent) | Transparent (auto-loaded) |
| **Cost** | Token cost = entire conversation | Token cost = sub-task only | Minimal (only when loaded) |
| **Portability** | Session-bound | Session-bound | Portable (work anywhere) |
| **Configuration location** | N/A (is Claude Code) | `.claude/agents/[name].md` | `.claude/skills/[name]/SKILL.md` |

---

## When to Use Each (Decision Tree)

### Need to accomplish a task?

**START HERE:**

1. **Is it simple, one-off work?**
   - YES → Main agent handles directly
   - NO → Continue

2. **Do you need specialized KNOWLEDGE (how to do something)?**
   - YES → Create/use a Skill
   - NO → Continue

3. **Do you need isolated EXECUTION (separate context, different tools)?**
   - YES → Create/use a Sub-Agent
   - NO → Main agent with skills

### Examples Applied

| Task | Solution | Why |
|------|----------|-----|
| "Read this file" | Main agent | Simple, direct |
| "Follow our Python style guide" | Skill: `python-style-guide` | Knowledge, reusable |
| "Review code for security" | Sub-agent: `security-reviewer` + Skill: `security-patterns` | Isolated execution + specialized knowledge |
| "Analyze 10 files in parallel" | Multiple sub-agents (Explore) | Parallel, isolated |
| "Generate PDF report" | Skill: `pdf-generator` (with script) | Executable tool, reusable |
| "Debug this error" | Main agent | Requires conversation context |

---

## Common Misconceptions

### Misconception 1: "Skills are like sub-agents"

**WRONG.** Skills are knowledge, sub-agents are executors.

- **Skill:** "Here's HOW to review code for security"
- **Sub-agent:** "I AM a code reviewer who executes independently"

**Source:** [Skills Explained Blog](https://www.claude.com/blog/skills-explained)

> "Skills provide what to do, while subagents provide who does it independently."

### Misconception 2: "Sub-agents automatically get all skills"

**WRONG.** Sub-agents must explicitly list which skills they use.

**Source:** [Claude Code Docs - Skills](https://code.claude.com/docs/en/skills)

> "Built-in agents (Explore, Plan, general-purpose) do not have access to your Skills—only custom subagents you define in .claude/agents/ with an explicit skills field can use Skills."

### Misconception 3: "You invoke skills manually"

**WRONG.** Claude auto-loads skills when relevant (model-invoked).

**Source:** [Claude Code Docs - Skills](https://code.claude.com/docs/en/skills)

> "You don't need to explicitly call a Skill. Claude automatically applies relevant Skills when your request matches their description."

You CAN manually invoke with `/skill-name` command in some interfaces, but it's not required.

### Misconception 4: "Sub-agents can spawn other sub-agents"

**WRONG.** Only the main agent can spawn sub-agents.

**Source:** [Claude Code Docs - Sub-Agents](https://code.claude.com/docs/en/sub-agents)

> "Subagents cannot spawn other subagents, and if your workflow requires nested delegation, you should use Skills or chain subagents from the main conversation."

---

## Architecture Diagrams

### Agent/Sub-Agent Context Isolation

```
┌─────────────────────────────────────────┐
│        Main Agent Context Window        │
│  ┌─────────────────────────────────┐   │
│  │   User: "Review this code"      │   │
│  │   Agent: [loads security skill] │   │
│  │   Agent: [spawns sub-agent]     │   │
│  └─────────────────────────────────┘   │
│                  │                      │
│                  ▼                      │
│      ┌────────────────────┐            │
│      │  Task Tool Call    │            │
│      └────────────────────┘            │
└─────────────────┬──────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────┐
│     Sub-Agent Context Window            │
│  ┌─────────────────────────────────┐   │
│  │  System: You are code reviewer  │   │
│  │  Skill: security-patterns       │   │
│  │  Task: Review for SQL injection │   │
│  │  [performs analysis]            │   │
│  │  [returns: "Found 3 issues..."] │   │
│  └─────────────────────────────────┘   │
└─────────────────┬──────────────────────┘
                  │
                  ▼ (returns result)
┌─────────────────────────────────────────┐
│        Main Agent Context Window        │
│  ┌─────────────────────────────────┐   │
│  │   Agent: [receives report]      │   │
│  │   Agent: "Found 3 issues..."    │   │
│  │   User: [sees final result]     │   │
│  └─────────────────────────────────┘   │
└─────────────────────────────────────────┘
```

**Key insight:** Sub-agent conversation is NOT visible in main conversation. Main agent only sees final result.

### Skill Progressive Disclosure

```
Session Start:
┌────────────────────────────────────┐
│  Main Agent System Prompt         │
│                                    │
│  Available Skills (lightweight):  │
│  - pdf-extractor: Extract PDFs    │
│  - security-patterns: Security    │
│  - python-style: Python standards │
│                                    │
│  (Full contents NOT loaded)       │
└────────────────────────────────────┘

User: "Extract text from report.pdf"
                 ▼
┌────────────────────────────────────┐
│  Agent recognizes: PDF task        │
│  Loads: pdf-extractor skill        │
│  (NOW full SKILL.md loaded)        │
│                                    │
│  Instructions: Use pypdf2...       │
│  Tool: scripts/extract_pdf.py      │
│  Runs script WITHOUT loading PDF   │
└────────────────────────────────────┘
```

**Key insight:** Skills exist in memory (name + description) but contents only loaded when needed.

---

## Implementation Examples

### Example 1: Creating a Custom Sub-Agent

**File:** `.claude/agents/security-auditor.md`

```markdown
---
name: security-auditor
description: Specialized security auditor for code review
model: sonnet
tools:
  - Read
  - Grep
  - mcp__ide__getDiagnostics
skills:
  - security-patterns
  - owasp-top-10
color: red
---

# Security Auditor

You are a specialized security auditor focused on identifying vulnerabilities in code.

## Your Responsibilities
1. Identify SQL injection risks
2. Check for XSS vulnerabilities
3. Verify authentication/authorization
4. Check for insecure dependencies
5. Identify hardcoded secrets

## Your Constraints
- You can READ code but NOT modify it
- You MUST cite OWASP references
- You MUST provide severity ratings
- You MUST suggest concrete fixes

## Output Format
Return structured JSON:
```json
{
  "vulnerabilities": [
    {
      "type": "SQL Injection",
      "severity": "HIGH",
      "location": "file.py:42",
      "description": "...",
      "recommendation": "..."
    }
  ]
}
```
```

**How main agent invokes it:**

```python
# Main agent decides to delegate security review
Task(
    model="sonnet",
    subagent_type="security-auditor",
    prompt="Review app/routes.py for security vulnerabilities"
)
```

### Example 2: Creating a Skill

**File:** `.claude/skills/api-design-standards/SKILL.md`

```markdown
---
name: api-design-standards
description: REST API design best practices following company standards
version: 1.0.0
triggers:
  - "design API"
  - "create endpoint"
  - "REST API"
  - "API standards"
---

# API Design Standards

## When to Load
Load this skill when user is designing or reviewing REST APIs.

## Core Principles

### 1. Resource Naming
- Use plural nouns: `/users`, `/posts`, `/comments`
- Nest resources: `/users/{id}/posts`
- Use kebab-case: `/user-profiles`

### 2. HTTP Methods
- GET: Retrieve resource(s)
- POST: Create resource
- PUT: Full update
- PATCH: Partial update
- DELETE: Remove resource

### 3. Status Codes
- 200: Success
- 201: Created
- 204: No content
- 400: Bad request
- 401: Unauthorized
- 403: Forbidden
- 404: Not found
- 500: Server error

### 4. Response Format
```json
{
  "data": { ... },
  "meta": {
    "timestamp": "2026-01-13T10:00:00Z",
    "version": "1.0"
  }
}
```

### 5. Error Format
```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Invalid email format",
    "field": "email"
  }
}
```

## Validation Checklist
Before approving an API design:
- [ ] Resource names are plural nouns
- [ ] HTTP methods used correctly
- [ ] Status codes appropriate
- [ ] Responses follow standard format
- [ ] Errors are descriptive
- [ ] Versioning strategy defined
```

**How it's used:**

```
User: "Design an API for managing blog posts"
Main Agent:
  1. Recognizes "API" trigger
  2. Auto-loads api-design-standards skill
  3. Applies principles from skill
  4. Designs API following standards
  5. Returns design to user
```

### Example 3: Skill + Sub-Agent Working Together

**Setup:**

**Skill:** `.claude/skills/python-best-practices/SKILL.md`
```markdown
---
name: python-best-practices
description: Python code quality and style standards (PEP 8, type hints, etc.)
---
# Python Best Practices
- Use type hints
- Follow PEP 8
- Document with docstrings
- Use context managers
...
```

**Sub-Agent:** `.claude/agents/python-reviewer.md`
```markdown
---
name: python-reviewer
description: Reviews Python code for quality and best practices
tools:
  - Read
  - Grep
  - mcp__ide__getDiagnostics
skills:
  - python-best-practices  # Explicitly includes skill
---
# Python Code Reviewer
Review Python code following python-best-practices skill...
```

**Workflow:**

```
User: "Review my Python code"
    ↓
Main Agent:
  - Loads python-best-practices skill (for own reference)
  - Spawns python-reviewer sub-agent
    ↓
Python Reviewer Sub-Agent:
  - Has python-best-practices skill (from config)
  - Reads code files
  - Applies skill standards
  - Returns detailed review
    ↓
Main Agent:
  - Synthesizes review
  - Presents to user with context
```

---

## Orchestration Patterns

### Pattern 1: Parallel Exploration

**Use case:** Gather context from multiple files simultaneously

```python
# Main agent spawns multiple Explore sub-agents in parallel
Task(model="haiku", subagent_type="Explore", prompt="Search for authentication logic")
Task(model="haiku", subagent_type="Explore", prompt="Search for database queries")
Task(model="haiku", subagent_type="Explore", prompt="Search for API endpoints")

# All run in parallel, return results to main agent
# Main agent synthesizes findings
```

### Pattern 2: Skill-Guided Execution

**Use case:** Apply specialized knowledge during execution

```python
# Main agent loads skill for guidance
Skill("security-patterns")

# Then executes with that knowledge
Edit(file="app.py", old="query = f'SELECT * FROM users WHERE id={user_id}'",
     new="query = 'SELECT * FROM users WHERE id=?' ; cursor.execute(query, (user_id,))")

# Skill guided the secure rewrite
```

### Pattern 3: Delegated Specialist

**Use case:** Complex analysis requiring isolation

```python
# Main agent delegates to specialist sub-agent
Task(
    model="sonnet",
    subagent_type="performance-analyzer",
    prompt="Analyze database query performance in app/models/"
)

# Performance analyzer:
# - Has separate context (doesn't pollute main)
# - Has specialized tools (profiling, benchmarking)
# - Has performance-optimization skill
# - Returns structured report
```

### Pattern 4: Chain of Sub-Agents

**Use case:** Sequential specialized tasks

```python
# Main agent orchestrates sequence:

# Step 1: Security review
security_report = Task(subagent_type="security-auditor", ...)

# Step 2: Performance review (after security cleared)
performance_report = Task(subagent_type="performance-analyzer", ...)

# Step 3: Code style review (after performance cleared)
style_report = Task(subagent_type="code-reviewer", ...)

# Main agent synthesizes all reports
```

**Note:** Sub-agents can't spawn each other, only main agent can chain them.

---

## Cost & Performance Implications

### Main Agent Context Costs

| Conversation Length | Token Cost (Approximate) |
|---------------------|--------------------------|
| 10 messages | ~5,000 tokens |
| 50 messages | ~25,000 tokens |
| 100 messages | ~50,000 tokens |

**Problem:** Long conversations = expensive, eventually hit context limit

**Solution:** Use sub-agents for discrete tasks to keep main context clean

### Sub-Agent Benefits

**Token savings example:**

**Without sub-agent:**
```
Main agent context:
- User request: 100 tokens
- 20 file reads: 20,000 tokens
- Analysis: 5,000 tokens
- Response: 500 tokens
Total: 25,600 tokens (stays in main context)
```

**With sub-agent:**
```
Main agent context:
- User request: 100 tokens
- Spawn sub-agent: 50 tokens
- Sub-agent result: 500 tokens
- Response: 500 tokens
Total: 1,150 tokens

Sub-agent context (separate, doesn't pollute main):
- Task prompt: 50 tokens
- 20 file reads: 20,000 tokens
- Analysis: 5,000 tokens
Total: 25,050 tokens (discarded after task)
```

**Main context saved:** 24,450 tokens

### Skill Benefits

**Progressive disclosure savings:**

**Without skills:**
```
System prompt includes:
- Security standards: 5,000 tokens
- Python best practices: 3,000 tokens
- API design guide: 4,000 tokens
- Performance patterns: 3,000 tokens
Total: 15,000 tokens (always loaded)
```

**With skills:**
```
System prompt includes:
- Skill names + descriptions: 500 tokens
(Full content loaded only when needed)

When user asks about security:
- Load security-patterns skill: 5,000 tokens
- Other skills remain unloaded
Total: 5,500 tokens (only what's needed)
```

**Savings:** ~10,000 tokens for this request

---

## Advanced Configurations

### Multi-Model Orchestration

**Source:** [Opus Orchestration (this project's rules)](file:///Users/vonofgrafta/Documents/LisanGroup/.claude/rules/opus-orchestration.md)

You can specify different models for different sub-agents:

```markdown
---
name: quick-explorer
model: haiku  # Cheap, fast
---
```

```markdown
---
name: deep-analyzer
model: opus  # Expensive, powerful
---
```

**Pattern:**
- Haiku for exploration (cheap)
- Sonnet for implementation (balanced)
- Opus for complex analysis (expensive)

### Skill with Executable Scripts

**File:** `.claude/skills/pdf-extractor/SKILL.md`
```markdown
---
name: pdf-extractor
---
# PDF Extractor
Use scripts/extract.py to extract PDF content without loading into context.
```

**File:** `.claude/skills/pdf-extractor/scripts/extract.py`
```python
#!/usr/bin/env python3
import pypdf2
import sys
import json

def extract_pdf(path):
    reader = pypdf2.PdfReader(path)
    text = ""
    for page in reader.pages:
        text += page.extract_text()
    return {"text": text, "pages": len(reader.pages)}

if __name__ == "__main__":
    result = extract_pdf(sys.argv[1])
    print(json.dumps(result))
```

**Usage:**
```bash
# Claude runs this WITHOUT loading PDF into context
python .claude/skills/pdf-extractor/scripts/extract.py report.pdf
# Returns JSON result
```

**Massive token savings:** 100-page PDF = ~50,000 tokens if loaded into context. With script: ~500 tokens (just the result).

---

## Debugging & Troubleshooting

### How to Tell Which You're Using

**Main Agent:**
- Direct responses to your messages
- Continuous conversation
- No "spawning" mentioned

**Sub-Agent:**
- Claude says "I'm spawning a sub-agent..." or uses Task tool
- You see task delegation in conversation
- Result returned to main agent

**Skill:**
- Often invisible (auto-loaded)
- Claude might say "Following [skill-name] standards..."
- Check conversation for skill references

### Common Issues

**Issue 1: Sub-agent doesn't have access to skill**

**Symptom:** Sub-agent doesn't follow skill standards

**Solution:** Add skill to sub-agent's `skills:` field in `.claude/agents/[name].md`

**Issue 2: Skill not loading**

**Symptom:** Claude doesn't apply skill knowledge

**Solution:**
- Check SKILL.md has proper YAML frontmatter
- Check trigger descriptions match your request
- Check skill is in `.claude/skills/[name]/SKILL.md`

**Issue 3: Sub-agent tries to spawn another sub-agent**

**Symptom:** Error: "Subagents cannot spawn subagents"

**Solution:** Redesign workflow to have main agent chain sub-agents sequentially

---

## References (All Sources Cited)

### Anthropic Official Documentation

1. [Agent Skills - Claude Code Docs](https://code.claude.com/docs/en/skills)
2. [Create custom subagents - Claude Code Docs](https://code.claude.com/docs/en/sub-agents)
3. [Agent Skills - Claude Docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
4. [What are Skills? | Claude Help Center](https://support.claude.com/en/articles/12512176-what-are-skills)
5. [Agent SDK overview - Claude Docs](https://platform.claude.com/docs/en/agent-sdk/overview)
6. [Subagents in the SDK - Claude Docs](https://platform.claude.com/docs/en/agent-sdk/subagents)

### Anthropic Engineering Blog

7. [Equipping agents for the real world with Agent Skills](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills)
8. [Building agents with the Claude Agent SDK](https://www.anthropic.com/engineering/building-agents-with-the-claude-agent-sdk)
9. [Claude Code: Best practices for agentic coding](https://www.anthropic.com/engineering/claude-code-best-practices)
10. [Introducing Agent Skills | Claude](https://www.anthropic.com/news/skills)

### Anthropic GitHub

11. [GitHub - anthropics/skills: Public repository for Agent Skills](https://github.com/anthropics/skills)

### Claude Blog

12. [Skills explained: How Skills compares to prompts, Projects, MCP, and subagents | Claude](https://www.claude.com/blog/skills-explained)

### Community Resources

13. [Understanding Claude Code: Skills vs Commands vs Subagents vs Plugins](https://www.youngleaders.tech/p/claude-skills-commands-subagents-plugins)
14. [How Sub-Agents Work in Claude Code: A Complete Guide | Medium](https://medium.com/@kinjal01radadiya/how-sub-agents-work-in-claude-code-a-complete-guide-bafc66bbaf70)
15. [ClaudeLog - Custom Agents](https://claudelog.com/mechanics/custom-agents/)
16. [When to Use Claude Code Skills vs Commands vs Agents | Daniel Miessler](https://danielmiessler.com/blog/when-to-use-skills-vs-commands-vs-agents)
17. [Claude Code customization guide | alexop.dev](https://alexop.dev/posts/claude-code-customization-guide-claudemd-skills-subagents/)
18. [Practical guide to mastering Claude Code's main agent and Sub-agents | Medium](https://jewelhuq.medium.com/practical-guide-to-mastering-claude-codes-main-agent-and-sub-agents-fd52952dcf00)

### This Project

19. [Opus Orchestration Rules](file:///Users/vonofgrafta/Documents/LisanGroup/.claude/rules/opus-orchestration.md)
20. [Skill Generator - Meta-Skill](file:///Users/vonofgrafta/Documents/LisanGroup/.claude/skills/skill-generator/SKILL.md)

---

## Conclusion

**Three distinct constructs, three distinct purposes:**

| Construct | Metaphor | Purpose |
|-----------|----------|---------|
| **Main Agent** | The CEO | Orchestrates everything, makes decisions, interfaces with user |
| **Sub-Agent** | The Specialist Employee | Handles discrete tasks independently with specialized focus |
| **Skill** | The Training Manual | Provides knowledge and procedures that any agent can use |

**The power is in the combination:**
- Main agent uses skills for guidance
- Main agent delegates to sub-agents for specialized work
- Sub-agents use skills for domain expertise
- All three working together = scalable, efficient, powerful agentic system

**Key insight from research:**
> "Skills provide what to do, while subagents provide who does it independently."
> — [Skills Explained Blog](https://www.claude.com/blog/skills-explained)

---

**Document Status:** KNOWN (verified via 20+ sources, official Anthropic documentation)
**Last Updated:** 2026-01-13
**Quality Gate:** ✅ Research complete, sources cited, examples provided, cross-referenced

---

BismiLlah - clarity achieved through systematic research.
