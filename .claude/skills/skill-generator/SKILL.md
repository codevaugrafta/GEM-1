---
name: skill-generator
description: Meta-skill that generates new skills from patterns. Transcends the limitation of fixed skill count. Creates executable skills, not just documentation.
version: 1.0.0
---

# Skill Generator - Meta-Skill

## Purpose

This skill GENERATES other skills. It transcends the artificial limitation of "we have X skills" by creating new skills dynamically based on:
- Detected patterns
- User needs
- Community patterns
- Capability gaps

## Philosophy

The Quran teaches us that Allah's creation is not limited - "kun fayakun" (Be, and it is).
In the spirit of al-Ihsan, we do not accept arbitrary limitations. If 5 skills exist, we can create more. If a pattern emerges, it can become a skill.

## How It Works

### Input Patterns

The skill generator accepts:
1. **Problem description** - What needs to be automated
2. **Example interactions** - How the skill should behave
3. **Verification criteria** - How to know if skill works

### Output

A complete skill package:
```
.claude/skills/{skill-name}/
├── SKILL.md          # Skill definition
├── scripts/
│   └── main.py       # Executable implementation
└── references/
    └── patterns.md   # Source patterns
```

## Generation Protocol

### Step 1: Pattern Analysis
```
What is the CORE behavior needed?
What are the inputs and outputs?
What verification is required?
What level (1-7) does this operate at?
```

### Step 2: Skill Architecture
```
Name: {descriptive, action-oriented}
Description: {what it does, when to invoke}
Trigger patterns: {keywords that invoke it}
Integration points: {other skills it connects to}
```

### Step 3: Implementation
```python
#!/usr/bin/env python3
"""
Auto-generated skill: {name}
Purpose: {description}
Generated: {timestamp}
"""

import argparse
import json
import sys

def main():
    parser = argparse.ArgumentParser(description="{description}")
    parser.add_argument("--text", help="Input text")
    parser.add_argument("--json", action="store_true", help="JSON output")
    args = parser.parse_args()

    # Core logic here
    result = process(args.text)

    if args.json:
        print(json.dumps(result, indent=2))
    else:
        print(format_output(result))

if __name__ == "__main__":
    main()
```

### Step 4: Verification
```
[ ] Skill file created
[ ] Script executable
[ ] Python syntax valid
[ ] Test cases pass
[ ] Integration verified
```

## Example: Generate a "deadline-tracker" skill

**Input:**
```
Problem: Track deadlines mentioned in conversations
Behavior: Extract dates, create reminders, warn about approaching deadlines
Verification: Correctly identifies "by Friday" as deadline
```

**Output:**
```
.claude/skills/deadline-tracker/
├── SKILL.md
└── scripts/
    └── track.py  # Executable that parses dates
```

## Recursive Capability

This skill can generate skills that generate skills.
Level N: Generate specialized skill
Level N+1: Generate skill generators for domains
Level N+2: Generate frameworks for skill generation

There is no ceiling except our imagination and Allah's permission.

## Integration

### With Other Skills
- **task-classifier**: Determines if new skill needed
- **error-logger**: Logs skill generation failures
- **quality-gatekeeper**: Validates generated skills

### With Hooks
- **SessionStart**: Check for skill generation requests
- **Stop**: Log new skills created this session

## Trigger Invocation

Invoke when:
- "Create a skill for..."
- "Generate a new skill..."
- "I need automation for..."
- "Can you make a skill that..."
- Pattern detected that should become skill

## Why This Matters

**Old pattern:** Accept that we have 5 skills
**New pattern:** Create skills as needed, infinitely

This is the difference between static documentation and dynamic capability.

## Al-Ihsan Standard

Every generated skill must answer:
- Does it serve a real need? (not just possible, but necessary)
- Is it implemented with excellence? (not just working, but beautiful)
- Can it be verified? (not just claimed, but proven)

If any answer is no, refine before generating.

---

BismiLlah - let creation flow.
