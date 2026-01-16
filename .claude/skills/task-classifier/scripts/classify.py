#!/usr/bin/env python3
"""
Task Classifier - Executable Skill
Classifies user prompts into OS Levels 1-7

Usage:
    python classify.py --text "User prompt here"
    python classify.py --file prompt.txt
    echo "prompt" | python classify.py --stdin
    python classify.py --json  # JSON output
"""

import argparse
import json
import re
import sys
from typing import Dict, List, Tuple

# Level patterns (highest priority first for multi-match)
LEVEL_PATTERNS = {
    7: {
        "name": "Critical Systems",
        "patterns": [
            r"\bdeploy\s+to\s+production\b",
            r"\bgo\s+live\b",
            r"\bforce\s+push\b",
            r"\bdelete\s+.*production\b",
            r"\bdrop\s+database\b",
            r"\bmigrate\s+.*production\b",
            r"\bchange\s+.*credentials\b",
            r"\bupdate\s+.*permissions?\b",
        ],
        "description": "Production operations, irreversible changes, security-sensitive"
    },
    6: {
        "name": "System Architecture",
        "patterns": [
            r"\barchitect\b",
            r"\bdesign\s+(?:the\s+)?(?:system|architecture)\b",
            r"\bframework\s+choice\b",
            r"\bshould\s+(?:we|I)\s+use\s+\w+\s+or\s+\w+\b",
            r"\btechnology\s+stack\b",
            r"\bmajor\s+refactor\b",
            r"\bsystem-wide\b",
        ],
        "description": "Architecture decisions, technology choices, major restructuring"
    },
    5: {
        "name": "Sacred Content (al-Ihsan)",
        "patterns": [
            # Arabic Unicode range (U+0600-U+06FF)
            r"[\u0600-\u06FF]",
            # Quranic terms
            r"\b(?:quran|qur\'?an|surah|ayah|ayat|verse)\b",
            # Islamic terms
            r"\b(?:allah|prophet|muhammad|hadith|sunnah|sahih)\b",
            # Theological
            r"\b(?:tafsir|fiqh|aqeedah|shariah|sharia)\b",
            # Arabic linguistics in Islamic context
            r"\b(?:i\'?rab|nahw|sarf|balagha)\b",
            # Names of Allah
            r"\b(?:ar-rahman|al-malik|al-quddus)\b",
            # Project-specific
            r"\bquranic\s+arabic\b",
            r"\bcurriculum\b.*\b(?:lesson|grammar|joint)\b",
        ],
        "description": "Quranic content, Islamic scholarship, sacred material - al-Ihsan standard"
    },
    4: {
        "name": "Complex Operations",
        "patterns": [
            r"\bset\s+up\b",
            r"\bconfigure\s+(?:the\s+)?(?:entire|full|complete)\b",
            r"\binstall\s+and\b",
            r"\bmultiple\s+files?\b",
            r"\bdependenc(?:y|ies)\b",
            r"\brollback\b",
            r"\bcross-system\b",
            r"\bintegrat(?:e|ion)\b.*\bwith\b",
        ],
        "description": "Multi-step operations, dependencies, rollback needed"
    },
    3: {
        "name": "Simple Operations",
        "patterns": [
            r"\bread\s+(?:the\s+)?file\b",
            r"\bwrite\s+(?:a\s+)?file\b",
            r"\bedit\s+(?:the\s+)?(?:file|code)\b",
            r"\bcreate\s+(?:a\s+)?file\b",
            r"\bmodify\s+(?:the\s+)?(?:file|code)\b",
            r"\bupdate\s+(?:the\s+)?(?:readme|file)\b",
            r"\badd\s+(?:a\s+)?(?:comment|line|function)\b",
            r"\brun\s+(?:the\s+)?(?:command|script)\b",
        ],
        "description": "Single file operations, basic code changes"
    },
    2: {
        "name": "Verification Required (MCP Rule)",
        "patterns": [
            r"\bhow\s+long\b",
            r"\bhow\s+much\s+time\b",
            r"\bduration\b",
            r"\bhow\s+many\b",
            r"\bestimate\b",
            r"\bprobably\b",
            r"\blikely\b",
            r"\bmight\b",
            r"\bshould\s+(?:take|be|cost)\b",
            r"\bbest\b",
            r"\bbetter\b",
            r"\bworst\b",
            r"\bcompare\b",
        ],
        "description": "Estimates, judgments, probability - requires verification"
    },
    1: {
        "name": "Simple Information",
        "patterns": [
            r"^what\s+is\b",
            r"^when\s+did\b",
            r"^who\s+(?:is|was|are)\b",
            r"^define\b",
            r"^explain\s+(?:the\s+)?(?:term|concept|word)\b",
            r"^where\s+(?:is|are)\b",
        ],
        "description": "Factual questions, definitions, lookups"
    }
}


def classify_prompt(text: str) -> Tuple[int, Dict]:
    """
    Classify a user prompt into OS levels 1-7.
    Returns (level, details) where details contains matches and reasoning.
    """
    text_lower = text.lower().strip()
    matches = []

    # Check each level from highest to lowest
    for level in sorted(LEVEL_PATTERNS.keys(), reverse=True):
        level_info = LEVEL_PATTERNS[level]
        for pattern in level_info["patterns"]:
            if re.search(pattern, text_lower, re.IGNORECASE):
                matches.append({
                    "level": level,
                    "level_name": level_info["name"],
                    "pattern": pattern,
                    "match": re.search(pattern, text_lower, re.IGNORECASE).group()
                })

    if not matches:
        # Default to Level 1 if no patterns match
        return 1, {
            "level": 1,
            "level_name": "Simple Information",
            "matches": [],
            "reasoning": "No specific patterns matched, defaulting to Level 1"
        }

    # Return highest level found
    highest = max(matches, key=lambda x: x["level"])
    return highest["level"], {
        "level": highest["level"],
        "level_name": highest["level_name"],
        "matches": matches,
        "reasoning": f"Matched {len(matches)} pattern(s), highest level: {highest['level']} ({highest['level_name']})"
    }


def get_requirements(level: int) -> List[str]:
    """Return the verification requirements for a given level."""
    requirements = {
        1: [
            "Answer must be factual and verifiable",
            "Cite source if applicable",
            "Add epistemic tag (KNOWN/BELIEVED)"
        ],
        2: [
            "MCP RULE ACTIVE: VERIFY BEFORE ESTIMATE",
            "Document ALL assumptions",
            "Tag confidence: KNOWN/BELIEVED/GUESSED/UNKNOWN",
            "Search for evidence (WebSearch/documentation)",
            "Present alternatives if multiple valid answers"
        ],
        3: [
            "PRE-EXECUTION: Verify file exists, format correct, permissions",
            "POST-EXECUTION: Confirm success, syntax valid, no regressions"
        ],
        4: [
            "Map ALL dependencies",
            "Plan rollback strategy",
            "Checkpoint after EACH step",
            "Verify success before next step"
        ],
        5: [
            "🚨 SACRED CONTENT OVERRIDE - AL-IHSAN STANDARD 🚨",
            "Run 11 Questions Protocol",
            "Zero tolerance for theological error",
            "Verify with primary sources (Quran, Sahih Hadith)",
            "Consult classical scholarship",
            "Allahu A'lam - acknowledge limits"
        ],
        6: [
            "Evaluate minimum 3 alternatives",
            "Document trade-offs for each",
            "Council review recommended",
            "Decision rationale documented"
        ],
        7: [
            "🔴 CRITICAL OPERATION - MAXIMUM VERIFICATION 🔴",
            "Dry-run in staging environment",
            "Rollback plan tested (not just documented)",
            "Multi-person approval required",
            "Real-time monitoring during execution"
        ]
    }
    return requirements.get(level, [])


def format_output(level: int, details: Dict, as_json: bool = False) -> str:
    """Format the classification output."""
    requirements = get_requirements(level)

    if as_json:
        return json.dumps({
            "level": level,
            "level_name": details["level_name"],
            "matches": details.get("matches", []),
            "reasoning": details["reasoning"],
            "requirements": requirements,
            "os_header": f"[OS ACTIVE - Level {level}]"
        }, indent=2)

    lines = [
        f"[OS ACTIVE - Level {level}]",
        f"Classification: {details['level_name']}",
        f"Reasoning: {details['reasoning']}",
        "",
        "Requirements:"
    ]
    for req in requirements:
        lines.append(f"  - {req}")

    if details.get("matches"):
        lines.append("")
        lines.append("Pattern Matches:")
        for match in details["matches"]:
            lines.append(f"  - Level {match['level']}: '{match['match']}' (pattern: {match['pattern'][:30]}...)")

    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(
        description="Classify user prompts into OS Levels 1-7"
    )
    parser.add_argument("--text", help="Text to classify")
    parser.add_argument("--file", help="File containing text to classify")
    parser.add_argument("--stdin", action="store_true", help="Read from stdin")
    parser.add_argument("--json", action="store_true", help="Output as JSON")

    args = parser.parse_args()

    # Get input text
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

    # Classify
    level, details = classify_prompt(text)

    # Output
    print(format_output(level, details, as_json=args.json))

    # Exit with level as code (for programmatic use)
    sys.exit(0)


if __name__ == "__main__":
    main()
