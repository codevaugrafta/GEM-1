# Safety Guard - v3 Hook Specification

**Source:** `.claude/hooks/pre-tool-use.js` (pre-tool-use hook)

## Purpose
BLOCK tool usage that violates "Verify Before Execute" principle. Prevent blind file modifications and destructive commands.

## Core Logic from v3

### File Modification Without Reading (AUTO-BLOCK)

**Detect:**
- Tool: `Write` or `Edit`
- File path not in "files read" history
- **Action:** EXIT CODE 2 → BLOCK

**Error Message:**
```
❌ BLOCKED: File Modification Without Reading
You attempted to modify: [file_path]
REQUIRED: Read the file first using Read tool.
MCP RULE: VERIFY BEFORE EXECUTE.
```

### Destructive Commands Without Confirmation (AUTO-BLOCK)

**Detect:**
- Tool: `Bash`
- Command contains destructive patterns:
  - `rm -rf`
  - `git reset --hard`
  - `git push --force` (to main/master)
  - `DROP TABLE`, `DELETE FROM` (SQL)
  - `truncate`, `format` (filesystem)
- No explicit user confirmation in recent context
- **Action:** EXIT CODE 2 → BLOCK

**Error Message:**
```
❌ BLOCKED: Destructive Command Requires Confirmation
Command: [command]
RISK: Irreversible operation
REQUIRED: Get explicit user confirmation before proceeding.
```

### Unverified Code Execution (AUTO-BLOCK)

**Detect:**
- Tool: `Bash`
- Command: installing packages, running external scripts
- No verification of package/script content
- **Action:** EXIT CODE 2 → BLOCK

**Error Message:**
```
❌ BLOCKED: Unverified Code Execution
The MCP disaster happened because users installed without verification.
REQUIRED: Verify what this code does before executing.
```

## Safe Operations (AUTO-ALLOW)

**Always allowed without blocking:**
- Read operations (Read, Grep, Glob)
- Safe bash commands (ls, cd, pwd, echo)
- File modifications AFTER reading the file first

## Implementation Requirements

### Skill Must:
1. Execute BEFORE every tool use (automatic)
2. Maintain "files read" history in conversation
3. Pattern-match destructive commands
4. BLOCK unsafe operations (exit code 2)
5. Allow safe operations through

### Integration Points
- Works with all file operation tools (Read, Write, Edit)
- Works with Bash tool
- Logs blocks to error-logger
- Respects quality-gatekeeper overrides (if user explicitly confirms)
