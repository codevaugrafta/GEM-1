# Context Protocol

**Consolidated from:** context-checker-protocol.md + context-management.md
**Core principle:** CHECK LOCAL FIRST. MANAGE OUTPUT WISELY.

---

## Rule 1: Check Local Before Web Search

**Before any research task:**
1. Search project files first (outputs/, checkpoints/, CLAUDE.md)
2. Read user's existing research
3. Web search ONLY for gaps
4. Build on what exists, don't duplicate

**Key locations:**
- `outputs/analysis/` - Previous research
- `checkpoints/` - Session context
- `CLAUDE.md` - Project instructions
- `.claude/rules/` - Project rules

---

## Rule 2: Output Management

### Large Outputs → Files
- Analysis >500 lines → `outputs/analysis/[name]-[date].md`
- Keep conversation clean

### Heavy Tasks → Background Agents
- Multiple large files
- Deep analysis (>5 min)
- Multi-step processing

### File Naming
```
[type]-[description]-YYYYMMDD.md

Examples:
- analysis-curriculum-20260113.md
- council-synthesis-20260113.md
```

### When NOT to Use Files
- Quick answers (<100 words)
- Clarifications
- Decision points

**Rule:** Files for DATA, conversation for DECISIONS.

---

## Quality Gate

**Before research/recommendation:**
- [ ] Searched project files first
- [ ] Read existing research (if found)
- [ ] Web searched only for gaps
- [ ] Built on existing, not duplicated

---

wa Allahu al-Musta'an
