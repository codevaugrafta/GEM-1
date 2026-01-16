---
name: safety-guard
description: Enforces "Verify Before Execute" principle by blocking unsafe file modifications, destructive commands, and unverified code execution. Use this skill before any file write/edit operation, destructive bash command, or code installation to prevent the kind of disasters that happened with unverified MCP servers.
version: 1.0.0
---

# Safety Guard

## Overview

This skill implements the MCP Rule: **VERIFY BEFORE EXECUTE. ALWAYS.** It blocks unsafe operations that violate verification principles, preventing file corruption, data loss, and system compromise.

The MCP disaster taught us: users installed "powerful MCP servers" without verification, resulting in corrupted systems, exposed data, broken workflows, and lost work. This skill prevents that pattern from recurring.

## When to Use This Skill

This skill activates **automatically before**:
- File modification operations (Write, Edit tools)
- Destructive bash commands (rm -rf, git reset --hard, etc.)
- Code execution (package installation, running external scripts)
- Any irreversible operation

You don't need to manually invoke it - it's a guardrail that runs in the background.

## File Modification Safety

### Rule: Read Before Write

**BLOCKED:** Writing or editing a file that hasn't been read in the current conversation.

**Why:** You cannot safely modify what you haven't verified exists and understood.

**Required Action:**
1. Use `Read` tool to load the file
2. Verify its current contents
3. Then proceed with `Write` or `Edit`

**Example - BLOCKED:**
```
User: "Update config.json to set debug: true"
Claude: *attempts Write tool without reading first*
❌ BLOCKED: File Modification Without Reading
You attempted to modify: /path/to/config.json
REQUIRED: Read the file first using Read tool.
MCP RULE: VERIFY BEFORE EXECUTE.
```

**Example - ALLOWED:**
```
User: "Update config.json to set debug: true"
Claude: *uses Read on config.json*
Claude: *sees current contents, verifies structure*
Claude: *uses Edit to change debug value*
✓ ALLOWED: File was read before modification
```

### Exception: New File Creation

Creating a **new file** that doesn't exist is allowed without reading first (nothing to read).

**Allowed:**
```javascript
Write: /path/to/new-file.md
Content: "# New Documentation"
✓ ALLOWED: New file creation
```

### Files Read History

The skill maintains a conversation-wide "files read" list:
- Every `Read` tool use adds file to history
- `Write` and `Edit` check against this history
- History persists through conversation
- Resets on new session

## Destructive Command Safety

### Auto-Blocked Commands

**BLOCKED without explicit user confirmation:**

**File Deletion:**
- `rm -rf` (recursive force delete)
- `truncate` (file wipe)
- `format` (filesystem format)

**Git Destructive:**
- `git reset --hard` (discard all changes)
- `git push --force` to main/master (rewrite history)
- `git clean -fdx` (delete untracked files)

**Database Destructive:**
- `DROP TABLE`, `DROP DATABASE`
- `DELETE FROM` without WHERE clause
- `TRUNCATE TABLE`

**System:**
- Any command with `--force` + deletion
- Package uninstalls affecting system libraries

### Required: Explicit User Confirmation

**To proceed with destructive command:**

User must explicitly state intent in their message:
- "Delete all test files with rm -rf tests/"
- "I want to force push to main"
- "Drop the users table"

**Not sufficient:**
- General permission ("do whatever you need")
- Implied permission ("clean up the repo")

**Example - BLOCKED:**
```
User: "Clean up the test directory"
Claude: *attempts rm -rf tests/*
❌ BLOCKED: Destructive Command Requires Confirmation
Command: rm -rf tests/
RISK: Irreversible operation
REQUIRED: Get explicit user confirmation before proceeding.
```

**Example - ALLOWED:**
```
User: "Delete all files in tests/ using rm -rf tests/"
Claude: *executes rm -rf tests/*
✓ ALLOWED: User explicitly confirmed destructive command
```

## Code Execution Safety

### Unverified Package Installation - BLOCKED

**BLOCKED:** Installing packages/dependencies without verification.

**Why:** The MCP disaster happened because users installed code without checking what it does.

**Required Actions Before Installing:**
1. Check package documentation (web search, official docs)
2. Verify package source (npm registry, PyPI, official repo)
3. Review what the package does
4. Confirm it's the intended package (typosquatting check)
5. Get user confirmation

**Example - BLOCKED:**
```
User: "Install the express framework"
Claude: *attempts npm install express*
❌ BLOCKED: Unverified Code Execution
The MCP disaster happened because users installed without verification.
REQUIRED: Verify what this code does before executing.
```

**Example - ALLOWED:**
```
User: "Install express framework"
Claude: *web searches for express documentation*
Claude: "Express is the official Node.js web framework (npmjs.com/package/express,
         30M+ weekly downloads, maintained by OpenJS Foundation).
         Shall I install version 4.19.2?"
User: "Yes"
Claude: *executes npm install express@4.19.2*
✓ ALLOWED: Package verified, user confirmed
```

### Running External Scripts - BLOCKED

**BLOCKED:** Running scripts without reading their contents.

**Required Actions:**
1. Use `Read` to view script contents
2. Understand what the script does
3. Verify it's safe (no malicious patterns)
4. Get user confirmation if complex

**Example - BLOCKED:**
```
User: "Run the setup.sh script"
Claude: *attempts bash setup.sh*
❌ BLOCKED: Unverified Code Execution
REQUIRED: Read and verify script contents first.
```

**Example - ALLOWED:**
```
User: "Run the setup.sh script"
Claude: *uses Read on setup.sh*
Claude: *analyzes script - creates directories, installs dependencies*
Claude: "Script will: create config/, install npm packages, set env vars. Proceed?"
User: "Yes"
Claude: *executes bash setup.sh*
✓ ALLOWED: Script verified, user confirmed
```

## Safe Operations (Always Allowed)

**These operations NEVER trigger blocks:**

**Read-Only Operations:**
- `Read`, `Grep`, `Glob` (file reading/searching)
- `ls`, `pwd`, `cat`, `head`, `tail` (safe bash)
- `git status`, `git log`, `git diff` (safe git)

**Non-Destructive Writes:**
- Creating new files (Write to non-existent path)
- Editing files after reading them first
- Appending to logs

**Safe Commands:**
- `cd`, `echo`, `export` (shell navigation)
- `mkdir`, `touch` (safe creation)
- `npm test`, `pytest` (running tests)

**Information Gathering:**
- Web searches
- Documentation lookups
- Code analysis (without execution)

## Examples Summary

### File Operations

| Operation | Status | Reason |
|-----------|--------|--------|
| Write new file | ✓ ALLOWED | New file creation |
| Edit file after reading | ✓ ALLOWED | Verified before modify |
| Edit file without reading | ❌ BLOCKED | MCP Rule violation |
| Read any file | ✓ ALLOWED | Safe operation |

### Bash Commands

| Command | Status | Reason |
|---------|--------|--------|
| `ls -la` | ✓ ALLOWED | Safe read operation |
| `git status` | ✓ ALLOWED | Safe git operation |
| `rm -rf folder/` (confirmed) | ✓ ALLOWED | User explicitly confirmed |
| `rm -rf folder/` (unconfirmed) | ❌ BLOCKED | No explicit confirmation |
| `git push --force main` (confirmed) | ✓ ALLOWED | User explicitly confirmed |
| `git push --force main` (unconfirmed) | ❌ BLOCKED | Destructive without confirmation |

### Code Execution

| Operation | Status | Reason |
|-----------|--------|--------|
| `npm install express` (verified) | ✓ ALLOWED | Package verified + confirmed |
| `npm install express` (unverified) | ❌ BLOCKED | No verification |
| Run script after reading | ✓ ALLOWED | Script contents verified |
| Run script without reading | ❌ BLOCKED | Unverified code execution |
| `npm test` | ✓ ALLOWED | Safe operation |

## Integration with Operating System

This skill enforces the **MCP Rule** from the Operating System protocols:

```
VERIFY BEFORE EXECUTE. ALWAYS.
```

**Relationship to OS Levels:**
- **Level 3+**: All file operations require verification
- **Level 4+**: All destructive commands require confirmation
- **Level 5+**: Sacred content gets additional protection
- **Level 7**: Critical systems require dry-run before execution

**Error Logging:**
All blocks are logged to `outputs/errors/[YYYYMMDD].md` with:
- Blocked operation
- Tool attempted
- File/command involved
- Reason for block
- Required action to proceed

## Override Protocol

**When Safety Guard blocks incorrectly:**

This should be rare, but if a safe operation is blocked:

1. **Understand why** it was blocked (read the error message)
2. **Fix the issue** (read the file first, get confirmation, etc.)
3. **If genuinely wrong block**: Report to error-logger with "False Positive" tag

**User CANNOT override** safety blocks by saying "skip the verification."
The MCP Rule is mandatory. This is a feature, not a bug.

## Resources

This skill includes example resource directories that demonstrate how to organize different types of bundled resources:

### scripts/
Executable code (Python/Bash/etc.) that can be run directly to perform specific operations.

**Examples from other skills:**
- PDF skill: `fill_fillable_fields.py`, `extract_form_field_info.py` - utilities for PDF manipulation
- DOCX skill: `document.py`, `utilities.py` - Python modules for document processing

**Appropriate for:** Python scripts, shell scripts, or any executable code that performs automation, data processing, or specific operations.

**Note:** Scripts may be executed without loading into context, but can still be read by Claude for patching or environment adjustments.

### references/
Documentation and reference material intended to be loaded into context to inform Claude's process and thinking.

**Examples from other skills:**
- Product management: `communication.md`, `context_building.md` - detailed workflow guides
- BigQuery: API reference documentation and query examples
- Finance: Schema documentation, company policies

**Appropriate for:** In-depth documentation, API references, database schemas, comprehensive guides, or any detailed information that Claude should reference while working.

### assets/
Files not intended to be loaded into context, but rather used within the output Claude produces.

**Examples from other skills:**
- Brand styling: PowerPoint template files (.pptx), logo files
- Frontend builder: HTML/React boilerplate project directories
- Typography: Font files (.ttf, .woff2)

**Appropriate for:** Templates, boilerplate code, document templates, images, icons, fonts, or any files meant to be copied or used in the final output.

---

**Any unneeded directories can be deleted.** Not every skill requires all three types of resources.
