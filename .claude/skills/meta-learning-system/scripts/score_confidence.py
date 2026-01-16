#!/usr/bin/env python3
"""
Confidence Scoring for Meta-Learning System
Scores captured patterns from session logs using regex + heuristics.

Part of the Hybrid Meta-Learning System
Created: 2026-01-13
"""

import re
import sys
import json
from pathlib import Path
from datetime import datetime


# Confidence scoring rules
CONFIDENCE_PATTERNS = {
    # High confidence patterns (0.8-1.0)
    "high": [
        (r"user correction:", 0.9, "Direct user feedback"),
        (r"implementation check:", 0.85, "User asked for verification"),
        (r"did you actually", 0.9, "Explicit verification request"),
        (r"that's wrong", 0.95, "Direct error correction"),
        (r"not what I meant", 0.9, "Misunderstanding correction"),
    ],
    # Medium confidence patterns (0.5-0.8)
    "medium": [
        (r"execution prompt:", 0.7, "Execution vs planning pattern"),
        (r"os reminder:", 0.6, "Protocol reminder"),
        (r"stop planning", 0.75, "Planning overuse"),
        (r"just do it", 0.7, "Execution prompt"),
    ],
    # Low confidence patterns (0.2-0.5)
    "low": [
        (r"no correction patterns", 0.3, "No clear pattern"),
        (r"possible misunderstanding", 0.4, "Ambiguous feedback"),
    ]
}

# Factors that increase/decrease confidence
CONFIDENCE_MODIFIERS = {
    "recurrence": 0.1,      # Add per occurrence across sessions
    "explicit_feedback": 0.15,  # User explicitly said "remember this"
    "multiple_sources": 0.1,    # Same pattern from multiple sessions
    "age_decay": -0.02,     # Subtract per day old
}


def score_pattern(pattern_text: str, session_count: int = 1, age_days: int = 0) -> dict:
    """Score a single pattern's confidence."""
    pattern_lower = pattern_text.lower()

    base_score = 0.5  # Default
    reason = "Default pattern"
    category = "medium"

    # Check against patterns
    for level, patterns in CONFIDENCE_PATTERNS.items():
        for regex, score, desc in patterns:
            if re.search(regex, pattern_lower):
                base_score = score
                reason = desc
                category = level
                break

    # Apply modifiers
    final_score = base_score
    modifiers_applied = []

    # Recurrence bonus
    if session_count > 1:
        recurrence_bonus = min(CONFIDENCE_MODIFIERS["recurrence"] * (session_count - 1), 0.2)
        final_score += recurrence_bonus
        modifiers_applied.append(f"+{recurrence_bonus:.2f} recurrence ({session_count} sessions)")

    # Age decay
    if age_days > 0:
        age_penalty = CONFIDENCE_MODIFIERS["age_decay"] * age_days
        final_score += age_penalty
        modifiers_applied.append(f"{age_penalty:.2f} age decay ({age_days} days)")

    # Clamp to [0, 1]
    final_score = max(0.0, min(1.0, final_score))

    return {
        "pattern": pattern_text,
        "base_score": base_score,
        "final_score": round(final_score, 2),
        "category": category,
        "reason": reason,
        "modifiers": modifiers_applied,
        "recommendation": get_recommendation(final_score)
    }


def get_recommendation(score: float) -> str:
    """Get action recommendation based on confidence score."""
    if score >= 0.85:
        return "AUTO_APPLY: High confidence - apply to CLAUDE.md"
    elif score >= 0.7:
        return "VALIDATE: Good confidence - run multi-model validation"
    elif score >= 0.5:
        return "MONITOR: Medium confidence - track for recurrence"
    else:
        return "OBSERVE: Low confidence - needs more data"


def parse_session_log(filepath: Path) -> list:
    """Parse a session log file for patterns."""
    patterns = []

    try:
        content = filepath.read_text()

        # Find patterns section
        if "## Patterns Detected" in content:
            patterns_section = content.split("## Patterns Detected")[1]
            if "##" in patterns_section:
                patterns_section = patterns_section.split("##")[0]

            # Extract bullet points
            for line in patterns_section.strip().split("\n"):
                line = line.strip()
                if line.startswith("-") and "no correction" not in line.lower():
                    pattern = line.lstrip("- ").strip()
                    if pattern:
                        patterns.append(pattern)

    except Exception as e:
        print(f"Error parsing {filepath}: {e}", file=sys.stderr)

    return patterns


def analyze_session_logs(log_paths: list) -> dict:
    """Analyze multiple session logs and score patterns."""
    # Collect all patterns with occurrence counts
    pattern_counts = {}

    for log_path in log_paths:
        path = Path(log_path)
        if path.exists():
            patterns = parse_session_log(path)
            for pattern in patterns:
                if pattern not in pattern_counts:
                    pattern_counts[pattern] = 0
                pattern_counts[pattern] += 1

    # Score each unique pattern
    scored_patterns = []
    for pattern, count in pattern_counts.items():
        scored = score_pattern(pattern, session_count=count)
        scored_patterns.append(scored)

    # Sort by score (highest first)
    scored_patterns.sort(key=lambda x: x["final_score"], reverse=True)

    return {
        "timestamp": datetime.now().isoformat(),
        "logs_analyzed": len(log_paths),
        "unique_patterns": len(scored_patterns),
        "patterns": scored_patterns,
        "high_confidence": [p for p in scored_patterns if p["final_score"] >= 0.85],
        "actionable": [p for p in scored_patterns if p["final_score"] >= 0.7]
    }


def main():
    """Main entry point."""
    if len(sys.argv) < 2:
        print("Usage: score_confidence.py <session_log_path> [additional_paths...]")
        print("Example: score_confidence.py outputs/learning/session-*.md")
        sys.exit(1)

    log_paths = sys.argv[1:]
    results = analyze_session_logs(log_paths)

    # Output as JSON
    print(json.dumps(results, indent=2))

    # Summary to stderr
    print(f"\n--- Summary ---", file=sys.stderr)
    print(f"Logs analyzed: {results['logs_analyzed']}", file=sys.stderr)
    print(f"Unique patterns: {results['unique_patterns']}", file=sys.stderr)
    print(f"High confidence (auto-apply): {len(results['high_confidence'])}", file=sys.stderr)
    print(f"Actionable (validate): {len(results['actionable'])}", file=sys.stderr)


if __name__ == "__main__":
    main()
