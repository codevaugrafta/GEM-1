# Installation Notes

## Installed Tools & Skills

### ✅ Safety Net (Installed)
**Location:** Global npm package
**Status:** Installed via npm
**Configuration:** `.claude/safety-net-config.json`

**Protected:**
- Cannot delete `knowledge/arabic/` (curriculum files)
- Cannot delete `outputs/` (analysis outputs)
- Force push blocked (use --force-with-lease if needed)
- Hard reset shows warning

**To enable in Claude Code:**
Add to your Claude Code settings (if not auto-detected):
```json
{
  "hooks": {
    "preToolUse": ["claude-code-safety-net"]
  }
}
```

### ✅ Superpowers Skills (Installed)
**Location:** `~/.claude/skills/`
**Skills Installed:**
1. **test-driven-development** - Enforces RED-GREEN-REFACTOR cycle
2. **systematic-debugging** - Four-phase debugging process
3. **verification-before-completion** - Validation gates before completion

**Usage:**
These skills activate automatically when relevant. For example:
- Writing code → test-driven-development activates
- Investigating bugs → systematic-debugging activates
- Completing tasks → verification-before-completion activates

**Manual Activation:**
You can also explicitly invoke with `/skill test-driven-development` if needed.

### 📋 Configuration Files Created
- `.claude/safety-net-config.json` - Safety Net rules
- `.claude/rules/context-management.md` - Auto file-based outputs
- `.claude/rules/islamic-framing.md` - Islamic terminology guidelines
- `CLAUDE.md` - Project context (auto-read at session start)

### 🚀 Next Steps
1. Restart Claude Code session to load new skills
2. Test that skills activate: Try fixing a bug (should trigger systematic-debugging)
3. Test Safety Net: Try `rm knowledge/arabic/test.md` (should block)

### 🔨 To Build Next (Not Installed Yet)
- `arabic-accuracy-checker` skill
- `assessment-alignment-verifier` skill
- Specialized agents (linguistics, exegesis, curriculum)
- Curriculum-aware git workflow

---

**Installation completed:** 2026-01-11
**Installed by:** Claude Sonnet 4.5
