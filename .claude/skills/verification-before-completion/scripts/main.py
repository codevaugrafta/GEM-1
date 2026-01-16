#!/usr/bin/env python3
"""
verification-before-completion - Auto-generated skill script
Purpose: Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - requires running verification commands and confirming output before making any success claims; evidence before assertions always
Generated: 2026-01-13T04:15:26.574520
Generator: skill-generator/v1.0.0
"""

import argparse
import json
import re
import sys
from typing import Dict, List, Any

# Trigger patterns for this skill
TRIGGERS = ['complete', 'done', 'fixed', 'passing', 'works', 'success', 'finished']


def detect_triggers(text: str) -> List[Dict]:
    """Detect trigger patterns in input text."""
    matches = []
    text_lower = text.lower()

    for trigger in TRIGGERS:
        if re.search(trigger, text_lower, re.IGNORECASE):
            matches.append({
                "trigger": trigger,
                "match": re.search(trigger, text_lower, re.IGNORECASE).group()
            })

    return matches


def process(text: str) -> Dict[str, Any]:
    """
    Main processing logic for verification-before-completion.

    Override this function with skill-specific logic.
    """
    triggers = detect_triggers(text)

    return {
        "skill": "verification-before-completion",
        "input": text,
        "triggers_detected": len(triggers),
        "matches": triggers,
        "result": "Skill activated" if triggers else "No triggers detected",
        "timestamp": "2026-01-13T04:15:26.574520"
    }


def format_output(result: Dict) -> str:
    """Format result for human-readable output."""
    lines = [
        f"[SKILL: verification-before-completion]",
        f"Triggers detected: {result['triggers_detected']}",
    ]

    if result["matches"]:
        lines.append("Matches:")
        for m in result["matches"]:
            lines.append(f"  - {m['match']} (pattern: {m['trigger']})")

    lines.append(f"Result: {result['result']}")

    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(
        description="Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - requires running verification commands and confirming output before making any success claims; evidence before assertions always"
    )
    parser.add_argument("--text", help="Text to process")
    parser.add_argument("--file", help="File to process")
    parser.add_argument("--stdin", action="store_true", help="Read from stdin")
    parser.add_argument("--json", action="store_true", help="Output as JSON")

    args = parser.parse_args()

    # Get input
    if args.text:
        text = args.text
    elif args.file:
        with open(args.file, 'r') as f:
            text = f.read()
    elif args.stdin:
        text = sys.stdin.read()
    else:
        parser.print_help()
        sys.exit(1)

    # Process
    result = process(text)

    # Output
    if args.json:
        print(json.dumps(result, indent=2))
    else:
        print(format_output(result))


if __name__ == "__main__":
    main()
