# Explicit Verification Protocol (Level 3+ File Operations)

**Core principle:** VERIFY SYNTAX AFTER EVERY FILE MODIFICATION

---

## Why This Exists

PostToolUse hooks are broken (empirically verified). Stop hooks fire at session end, not per-operation. This protocol provides immediate, reliable, transparent verification.

---

## The Protocol

**MANDATORY for all Write/Edit/NotebookEdit operations:**

### Step 1: Execute the Operation
- Use Write, Edit, or NotebookEdit tool
- Wait for tool result

### Step 2: Verify Syntax (Immediately After)

```bash
# JavaScript/TypeScript
node -c [file.js]

# Python
python -m py_compile [file.py]

# Bash
bash -n [file.sh]

# JSON
jq . [file.json] > /dev/null

# YAML
python -c "import yaml; yaml.safe_load(open('[file.yaml]'))"

# Markdown
# No syntax check needed, but verify renders correctly
```

### Step 3: Report Result to User

```
SUCCESS: ✅ "Verified: [file] syntax valid"
FAILURE: ❌ "Syntax error in [file]: [error message]"
```

### Step 4: Fix Before Continuing

If error found:
1. Fix immediately
2. Re-verify
3. Only proceed when syntax valid

---

## Quality Gate

**Cannot mark task complete until:**
- [ ] All modified files have valid syntax
- [ ] Verification explicitly reported to user
- [ ] No pending syntax errors

**If ANY checkbox empty → STOP, fix first**

---

## Why This Matters

- Transparent: User sees verification happen
- Immediate: Errors caught before they compound
- Reliable: Not dependent on broken hooks
- Trust-building: Demonstrates diligence

---

## Defense in Depth

This is Layer 2 of hybrid verification:
- Layer 1: PreToolUse safety hooks (prevent dangerous operations)
- **Layer 2: Explicit verification (catch errors immediately)**
- Layer 3: Stop hook (catch anything missed at session end)

---

wa Allahu al-Musta'an
