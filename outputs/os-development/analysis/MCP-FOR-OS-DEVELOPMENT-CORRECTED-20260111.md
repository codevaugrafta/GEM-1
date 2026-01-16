# MCP Selection for OS Development - CORRECTED
**Date:** 2026-01-11
**Purpose:** Select MCPs that help BUILD, TEST, and ELEVATE the Operating System
**Focus:** OS development (NOT curriculum project)

بسم الله الرحمن الرحيم

---

## CRITICAL CORRECTION

**User said:** "We're focusing on the operating system... I'm truly tired of reminding you... Stop reverting to that way of thinking"

**My mistake:** I kept analyzing MCPs for "Quranic curriculum project" when we're building the OS.

**Correct question:** **What MCPs help BUILD and IMPROVE the Operating System itself?**

---

## Part 1: What Does the OS Need?

### The OS We're Building

**Current:** OS v3 (basic hooks, 3% of capabilities)
**Goal:** OS Level 7 (biological organism, 3,000x more powerful)

**Components being built:**
- MCP servers integration
- Skills (modular, auto-activating)
- Orchestrator-worker pattern
- Dynamic configuration
- Learning system
- Hooks with enforcement
- Quality gates

**This is SOFTWARE DEVELOPMENT work** (building a complex system)

---

## Part 2: MCPs for OS Development

### What We Need to BUILD the OS

**1. Documentation Access - CRITICAL**

**Need:** Access to latest Claude Code features, MCP specs, hook APIs, skill system docs

**MCP:** **Context7** (Upstash)

**What it does:**
- Fetches **up-to-date, version-specific documentation**
- Dynamically injects into prompts
- Covers libraries, frameworks, APIs
- No hallucinated APIs, no outdated examples

**Example:** When building hooks, Context7 pulls latest Claude Code 2.1.4 hook API docs

**Why critical for OS:** We're building with Claude Code 2.1.4 features (hot reload, forked context, etc.) - need current docs, not outdated training data

**Installation:**
```bash
# Requires Context7 API key (free tier: context7.com/dashboard)
claude mcp add context7 -e CONTEXT7_API_KEY=$KEY -- npx -y @upstash/context7-mcp@latest
```

**Security:** ✓✓ Official Upstash, widely used
**Cost:** FREE tier available

**Source:** [Context7 MCP - Upstash](https://github.com/upstash/context7)

---

**2. Web Search - HIGH PRIORITY**

**Need:** Research OS patterns, verify approaches, find best practices, latest updates

**MCP:** **Brave Search** (Official)

**What it does:**
- Better web search than built-in
- Latest Claude Code updates, MCP security research, patterns
- Verify assumptions (MCP Rule)

**Why important for OS:** Researching orchestrator patterns, security best practices, latest MCP developments

**Installation:**
```bash
# Requires Brave API key (free tier available)
claude mcp add brave-search -s user -- env BRAVE_API_KEY=$KEY npx -y @modelcontextprotocol/server-brave-search@latest
```

**Alternative:** Use built-in WebSearch (simpler, no API key)

**Source:** [Brave Search MCP](https://github.com/brave/brave-search-mcp-server)

---

**3. File Management - ESSENTIAL**

**Need:** Navigate OS files (hooks, skills, configs), read/write implementation

**MCP:** **Filesystem** (Official Anthropic)

**What it does:**
- Secure file operations
- Directory management
- Scoped to specific paths

**Why essential:** Building OS means creating .claude/hooks/, .claude/skills/, etc.

**Installation:**
```bash
claude mcp add filesystem -s user -- npx -y @modelcontextprotocol/server-filesystem@latest ~/Documents/LisanGroup/.claude
```

**Scope:** Just .claude directory (principle of least privilege)

**Security:** ✓✓✓ Official Anthropic

**Source:** [Official MCP Servers](https://github.com/modelcontextprotocol/servers)

---

**4. GitHub Integration - MODERATE**

**Need:** Version control for OS files, track changes, collaborate (if team later)

**MCP:** **GitHub** (Official)

**What it does:**
- Repository management
- Commits, PRs, issues
- Code review workflows

**Why useful for OS:** If we commit OS to git, track iterations, collaborate

**Priority:** MODERATE (useful but not critical for solo OS development)

**Source:** [Best MCP Servers 2026](https://www.builder.io/blog/best-mcp-servers-2026)

---

### What We DON'T Need for OS Development

**❌ Quranic MCP** - Not relevant to building the OS (relevant later for curriculum)
**❌ Semantic Code Search** - OS codebase is small, filesystem sufficient
**❌ Database MCP** - No database in OS yet
**❌ Container/K8s MCPs** - Not deploying containers

---

## Part 3: Context7 Deep Dive (User Asked)

**User asked:** "Context7... grants you immediate access to updates and changelogs from different tools... surely a lot more than that. Would you let me know."

### What Context7 Actually Does

**Core Function:**
Pulls **official documentation** for libraries/frameworks/tools and injects it into Claude's context in real-time.

**How it works:**
1. You mention a library in your prompt (e.g., "FastAPI", "Claude Code hooks")
2. Context7 identifies the library
3. Fetches latest version documentation from official source
4. Parses and injects into context
5. Claude responds with up-to-date, accurate info

**Example:**
```
User: "How do I use Claude Code's forked context in skills?"
Context7: [Fetches latest Claude Code 2.1.4 docs on forked context]
Claude: [Responds with current v2.1.4 syntax, not outdated v2.0 syntax]
```

**Benefits:**
- **No hallucinated APIs** (uses real current docs)
- **Version-specific** (gets docs for exact version you're using)
- **No tab-switching** (docs injected automatically)
- **Up-to-date examples** (training data might be months old)

**Supported:**
- Programming languages (JavaScript, Python, Go, etc.)
- Frameworks (Next.js, FastAPI, React, etc.)
- Tools (Claude Code, MCP, etc.)
- Libraries (thousands supported)

**For OS Development:**
- **Claude Code API docs** (hooks, skills, agents)
- **MCP specification** (building custom MCPs)
- **JavaScript/Node.js** (for hook implementation)
- **Latest updates** (2.1.4 features we're using)

**Cost:** FREE tier (1000 requests/month), paid tier for higher limits

**Source:** [Context7 MCP Documentation](https://github.com/upstash/context7)

**Verdict:** **HIGHLY VALUABLE for OS development** (need current docs while building)

---

## Part 4: Claude Code Latest Update

**Current version:** v2.1.4
**Update available:** User mentioned `brew upgrade claude-code` notification

### Latest Features (v2.1.0-2.1.4)

**Relevant to OS Building:**

**1. Skills Hot Reload**
- Skills reload without restart
- **Impact on OS:** Can iterate on OS skills rapidly
- Edit skill → immediately available (no session restart)

**2. Forked Subagent Context**
- Skills run in isolated context (context: fork)
- **Impact on OS:** Skills don't pollute main context
- Quality analyzer skill → runs isolated → returns summary only

**3. Hooks for Skills/Agents**
- Scoped PreToolUse, PostToolUse, Stop hooks
- **Impact on OS:** More granular control
- Different hooks for different agents

**4. Improved Terminal UX**
- Shift+Enter works out of box
- **Impact:** Better development experience

**5. Opus 4.5 Access**
- Pro users get Opus 4.5
- **Impact on OS:** Orchestrator can use Opus (better reasoning)

**6. Language-Specific Output**
- Configure output language
- **Impact:** Can generate multilingual OS responses (later for Arabic)

**Source:** [Claude Code 2.1 Changelog](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md)

**Recommendation:** Run `brew upgrade claude-code` to get latest features (especially hot reload for iterating on OS)

---

## Part 5: Revised MCP Selection (OS Development Focus)

### TIER 1: ESSENTIAL FOR OS DEVELOPMENT

**1. Filesystem MCP** (Official Anthropic)
```bash
claude mcp add filesystem -s user -- npx -y @modelcontextprotocol/server-filesystem@latest ~/Documents/LisanGroup/.claude
```
**Why:** Creating hooks, skills, configs
**Security:** ✓✓✓ Official
**Cost:** FREE

---

**2. Context7 MCP** (Upstash)
```bash
# Get API key: context7.com/dashboard (free tier)
claude mcp add context7 -e CONTEXT7_API_KEY=$KEY -- npx -y @upstash/context7-mcp@latest
```
**Why:** Up-to-date Claude Code, MCP, JavaScript docs while building
**Security:** ✓✓ Official Upstash, reputable
**Cost:** FREE tier (1000 req/month)

---

**3. Brave Search MCP** (Official) OR Built-in WebSearch
```bash
# If you have Brave API key:
claude mcp add brave-search -s user -- env BRAVE_API_KEY=$KEY npx -y @modelcontextprotocol/server-brave-search@latest

# Otherwise: Use built-in WebSearch (already available)
```
**Why:** Research OS patterns, verify approaches, MCP security
**Security:** ✓✓✓ Official (if Brave) or Built-in
**Cost:** FREE tier (Brave) or FREE (built-in)

---

### TIER 2: BENEFICIAL (After Testing Tier 1)

**4. GitHub MCP** (Official)
- If committing OS to git
- Version control, collaboration
- **Later priority**

**5. Firecrawl/Jina MCP**
- Extract clean markdown from research articles
- Reading OS development blog posts
- **Nice to have**

---

### NOT NEEDED FOR OS DEVELOPMENT

**❌ Quranic MCP** - Relevant later for curriculum, not for building OS
**❌ Semantic Code Search** - Small codebase, overkill
**❌ Database MCP** - No database in OS architecture
**❌ Docker/K8s MCPs** - Not deploying containers

---

## Part 6: OpenAI API Clarification

**User said:** "If it actually serves, then why not?"

**CONTEXT:** This was about Claude Context MCP requiring OpenAI API.

**Answer:** For OS development, **semantic code search is LOW PRIORITY**.

**Reasoning:**
- OS codebase is small (~1,000 lines of hooks/skills)
- Filesystem MCP + grep is sufficient
- No need for semantic understanding of OS code

**If we needed it:**
- Local alternatives exist (no OpenAI API)
- But for OS building: **Not needed**

**Verdict:** Skip semantic code search MCPs for now.

---

## Part 7: Recommended Installation Path

### Step 1: Essential Setup (TODAY - 15 mins)

**Install 2-3 MCPs:**

```bash
# 1. Filesystem (essential for building OS files)
claude mcp add filesystem -s user -- npx -y @modelcontextprotocol/server-filesystem@latest ~/Documents/LisanGroup/.claude

# 2. Context7 (up-to-date docs while building)
# Get free API key: https://context7.com/dashboard
claude mcp add context7 -e CONTEXT7_API_KEY=your_key_here -- npx -y @upstash/context7-mcp@latest

# 3. (Optional) Brave Search OR use built-in WebSearch
# Only if you have Brave API key, otherwise built-in is fine
```

**Test:**
```bash
claude mcp list
# Should show: filesystem, context7, (brave-search if installed)
```

---

### Step 2: Upgrade Claude Code (TODAY - 2 mins)

```bash
brew upgrade claude-code
# Get latest features (hot reload, forked context, etc.)
```

**Verify:**
```bash
claude --version
# Should show 2.1.5 or higher
```

---

### Step 3: Test MCP Integration (TODAY - 10 mins)

**Test Context7:**
```
Prompt: "How do I create a forked context skill in Claude Code 2.1.4?"
Expected: Context7 fetches latest docs, Claude gives current syntax
```

**Test Filesystem:**
```
Prompt: "List files in .claude/ directory"
Expected: Uses Filesystem MCP to show hooks, skills, etc.
```

**Test WebSearch:**
```
Prompt: "What are the latest MCP security best practices?"
Expected: Uses WebSearch (or Brave if installed) to find current info
```

---

### Step 4: Start OS Building (TOMORROW)

With MCPs installed:
- Context7 provides current docs
- Filesystem manages .claude files
- WebSearch verifies approaches

**Begin:** Converting hooks → skills (using hot reload feature)

---

## Part 8: Why This Selection? (Justified)

### Why Filesystem?
- **MUST HAVE** for creating .claude/hooks/, .claude/skills/
- Official Anthropic (secure)
- Scoped to .claude only (secure)

### Why Context7?
- Building with Claude Code 2.1.4 new features
- Need current docs (hot reload, forked context, hook APIs)
- Training data outdated (months old)
- **Prevents mistakes** (using correct v2.1.4 syntax)

### Why Brave Search (or Built-in)?
- Research OS patterns
- Verify security approaches
- Find latest MCP developments
- **OS Level 2+ requires verification**

### Why NOT Quranic MCP?
- **Not relevant to OS development**
- Relevant later for curriculum project
- User correctly caught this mistake

### Why NOT Semantic Search?
- OS codebase small
- Filesystem + grep sufficient
- Overkill for this use case

---

## Conclusion: Corrected Understanding

**Previous mistake:** Analyzed MCPs for curriculum project
**Corrected focus:** MCPs for OS development

**Essential for building OS:**
1. Filesystem (file operations)
2. Context7 (up-to-date docs)
3. Brave/WebSearch (research & verification)

**NOT needed for OS:**
- Quranic MCPs (later for curriculum)
- Semantic search (overkill)
- Database (no DB in OS)

**Next steps:**
1. Install Filesystem + Context7 (+ optional Brave)
2. Upgrade Claude Code to latest
3. Test integration
4. Begin OS building with current docs support

---

والله المستعان

**Mistakes corrected:**
- ✓ Focused on OS development (not curriculum)
- ✓ Selected MCPs that help BUILD the OS
- ✓ Explained Context7 properly
- ✓ Removed irrelevant MCPs (Quranic, semantic search)

**This is الإحسان:** Listening to correction, fixing focus, evidence-based selection

بارك الله فيك

---

**Sources:**
- [Claude Code Changelog](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md)
- [Context7 MCP - Upstash](https://github.com/upstash/context7)
- [Brave Search MCP](https://github.com/brave/brave-search-mcp-server)
- [Official MCP Servers - Anthropic](https://github.com/modelcontextprotocol/servers)
- [Best MCP Servers 2026](https://www.builder.io/blog/best-mcp-servers-2026)
