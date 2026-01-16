# File Operation Verification Gate (CRITICAL - Level 3+)

**Core principle:** VERIFY FILE OPERATION SUCCESS BEFORE PROCEEDING

---

## Why This Exists

User directive: "Checkpoints are essential for everything. I don't want it to happen again."

Claiming file creation succeeded when it failed:
- Breaks trust
- Violates al-Ihsan standard
- Causes cascading failures
- Wastes time debugging phantom files

---

## The Gate (5 Steps)

### Step 1: Check Tool Result

```
[ ] Did tool report "success" or "error"?
[ ] If error: What was error message?
[ ] Read result COMPLETELY before continuing
```

**CRITICAL:** Don't assume success. Read the result.

### Step 2: Verify File Exists

```bash
ls -la [file_path] && echo "✅ Exists" || echo "❌ MISSING"
```

**CRITICAL:** Especially for new files and checkpoints.

### Step 3: Verify File Content (Critical Files)

For important files (checkpoints, configs, etc.):

```bash
wc -l [file_path]  # Line count correct?
head -5 [file_path]  # Content looks right?
tail -5 [file_path]  # Ends correctly?
```

### Step 4: Report to User

```
SUCCESS: ✅ "Created/Modified [file] ([X] lines, verified)"
FAILURE: ❌ "FAILED to create [file]: [error] - Investigating..."
```

**Always report.** Don't silently assume.

### Step 5: Fix Before Continuing (If Failed)

```
CANNOT proceed until:
[ ] Error understood
[ ] Fix attempted
[ ] File successfully created
[ ] Verification passed
[ ] User informed
```

---

## Checkpoint Files (CRITICAL)

Checkpoint failures are CRITICAL ERRORS:

1. **STOP** everything immediately
2. **Report** to user
3. **Investigate** cause
4. **Fix** and retry
5. **Verify** success
6. **Log** error to outputs/errors/

**Checkpoints are not optional. They preserve work.**

---

## Common Failure Modes

| Failure | Cause | Prevention |
|---------|-------|------------|
| File not created | Path doesn't exist | Verify parent directory first |
| Content truncated | Write interrupted | Verify line count |
| Wrong location | Path typo | Double-check path before writing |
| Permissions denied | Wrong directory | Check permissions before write |
| Silent failure | Ignored tool result | Always read tool result |

---

## Quality Gate

**Cannot proceed until:**
- [ ] Tool result read completely
- [ ] File existence verified
- [ ] Content verified (if critical)
- [ ] User informed of result
- [ ] Any failures fixed

**If ANY checkbox empty → STOP, verify first**

---

## Integration with OS

This gate is:
- MANDATORY for Level 3+ operations
- Part of Two-Stage Verification
- Enforced by Quality Gates section
- Logged to error log if violated

---

wa Allahu al-Musta'an
