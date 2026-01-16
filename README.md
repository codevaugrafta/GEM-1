# LisanGroup - Quranic Arabic Curriculum

بسم الله الرحمن الرحيم

## Quick Start

```bash
# Navigate to project
cd /Users/vonofgrafta/Documents/LisanGroup

# Start Claude Code session
claude

# Claude automatically reads CLAUDE.md and knows the project context
```

## Project Structure

```
LisanGroup/
├── CLAUDE.md                  # Project context (read this first)
├── knowledge/arabic/          # Source curriculum files
├── outputs/                   # All generated outputs
│   ├── analysis/             # Analysis files
│   ├── council/              # Multi-model outputs
│   └── revisions/            # Curriculum versions
├── workflows/                 # Automation scripts
└── .claude/                   # Claude Code configuration
    └── rules/                # Project-specific rules
```

## Key Files

- **CLAUDE.md** - Project overview and context (Claude reads this automatically)
- **knowledge/arabic/** - All curriculum source materials
- **outputs/** - All analysis and outputs go here (keeps repo clean)

## Workflows

### Council Mode (Multi-Model Validation)
```bash
./workflows/run-council.sh
```

Orchestrates multiple AI models to validate the curriculum.

## Working with Claude Code

Claude Code automatically:
- ✅ Reads CLAUDE.md at session start
- ✅ Writes large outputs to files (not chat)
- ✅ Uses background agents for heavy tasks
- ✅ Manages context to avoid limits
- ✅ Follows project-specific rules in `.claude/rules/`

You just focus on **decisions**, not data management.

## Current Work

See [CLAUDE.md](CLAUDE.md) for current status and next steps.

---

والله أعلم
# GEM-1
