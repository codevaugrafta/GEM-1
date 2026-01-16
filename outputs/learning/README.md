# Learning Patterns Directory

**Purpose:** Cross-session learning from repeated mistakes

**Format:** Pattern database `patterns.json` + analysis files

**How it works:**
1. System reads `errors/` directory (last 7 days)
2. Extracts patterns from repeated violations
3. Stores patterns with triggers and prevention strategies
4. Activates patterns at session start
5. Hooks use patterns for enhanced detection

**Example Pattern:**
```json
{
  "id": "estimate-without-websearch",
  "trigger": "User asks 'how long' AND response contains number without WebSearch in history",
  "prevention": "Force WebSearch before allowing estimate response",
  "occurrences": 3,
  "lastSeen": "2026-01-11",
  "effectiveness": "95% (blocked 19/20 attempts)"
}
```

**Files:**
- `patterns.json` - Active pattern database
- `pattern-analysis-YYYYMMDD.md` - Weekly pattern analysis reports

**Goal:** System gets smarter over time, learns from mistakes automatically.

والله المستعان
