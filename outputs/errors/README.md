# Error Logs Directory

**Purpose:** Automatic logging of blocked responses and tool uses

**Format:** Daily log files `YYYYMMDD.md`

**Created by:**
- `post-response.js` hook (blocked responses)
- `pre-tool-use.js` hook (blocked tools)

**What gets logged:**
- Timestamp of block
- Violation type (MCP_RULE_VIOLATION, GUESSED_WITHOUT_VERIFICATION, etc.)
- User prompt that triggered it
- Response/command that was blocked
- Reason for blocking

**Usage:**
- Review weekly to identify patterns
- Feed into learning patterns system
- Track adherence rate improvements
- Identify false positives for tuning

**Cross-session learning:**
System reads last 7 days of errors at session start to activate learned prevention patterns.

بسم الله الرحمن الرحيم
