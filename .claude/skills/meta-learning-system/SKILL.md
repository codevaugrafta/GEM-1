# Meta-Learning System Skill

BismiLlah ar-Rahman ar-Rahim

**Version:** 1.0.0
**Created:** 2026-01-13
**Purpose:** Hybrid meta-learning that goes BEYOND current state-of-art

## What This Skill Does

Implements a complete meta-learning pipeline:
1. **Automatic Capture** - Via existing hooks (self-learning-stop.sh)
2. **Confidence Scoring** - Scores captured patterns (regex + heuristics)
3. **Multi-Model Validation** - Pipeline for validating learnings
4. **A/B Testing** - Track before/after performance
5. **Auto-Apply** - Apply validated learnings with audit trail
6. **Second-Order Learning** - Track which learnings work best

## When to Invoke

This skill should be invoked:
- At session end (automatically via hooks)
- When user says "what did you learn?"
- When reviewing patterns for application
- When deciding whether to apply a learning

## Components

### 1. Capture (Already Active)
- Hook: `.claude/hooks/self-learning-stop.sh`
- Output: `outputs/learning/session-*.md`

### 2. Confidence Scoring
- Script: `scripts/score_confidence.py`
- Input: Captured patterns from session logs
- Output: Scored patterns with confidence levels

### 3. Multi-Model Validation
- Script: `scripts/validate_learning.py`
- Uses: Task tool with different models
- Pipeline: Haiku filter → Sonnet analyze → Opus decide

### 4. A/B Testing
- File: `outputs/learning/ab-tests.json`
- Tracks: Before/after metrics for applied learnings

### 5. Auto-Apply
- Script: `scripts/apply_learning.py`
- Target: CLAUDE.md Documented Mistakes section
- Requires: High confidence + validation

### 6. Second-Order
- File: `outputs/learning/rule-effectiveness.md`
- Tracks: Which rules are effective over time

## Gap Analysis (vs Existing Solutions)

| Feature | Magic Prompt | claude-reflect | DGM | This System |
|---------|--------------|----------------|-----|-------------|
| Auto-capture | Manual | Yes | Yes | Yes |
| Confidence scoring | No | Yes | No | Yes |
| Multi-model validation | No | No | No | Yes |
| A/B testing | No | No | Yes | Yes |
| Auto-apply | Yes | Manual | Yes | Yes (with audit) |
| Second-order learning | No | No | Partial | Yes |
| Cross-session | No | Yes | Yes | Yes |

**This system combines the best of all approaches.**

## Usage

```bash
# Score confidence of captured patterns
python scripts/score_confidence.py outputs/learning/session-*.md

# Validate a specific learning
python scripts/validate_learning.py "Pattern: Always verify before claiming"

# Apply a learning (with confirmation)
python scripts/apply_learning.py "New rule text here" --section documented-mistakes
```

## Safety Constraints

- Cannot auto-apply to Sacred Content Standards
- Cannot modify MCP Rule
- Cannot modify 11 Questions
- All changes logged to audit trail

## Integration

Works with:
- Self-learning hooks (capture)
- Rule effectiveness tracking (second-order)
- META self-writing rules (application)

---

wa Allahu al-Musta'an
