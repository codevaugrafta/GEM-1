#!/usr/bin/env python3
"""
Apply Learning Script for Meta-Learning System
Applies validated learnings to CLAUDE.md with audit trail.

Part of the Hybrid Meta-Learning System
Created: 2026-01-13

Safety: This script generates the change but does NOT auto-apply.
Application requires confirmation via Claude Code Edit tool.
"""

import sys
import json
from pathlib import Path
from datetime import datetime


# Sections in CLAUDE.md where rules can be added
VALID_SECTIONS = {
    "documented-mistakes": "## Documented Mistakes (Cross-Session Learning)",
    "predicted-mistakes": "### Predicted Future Mistakes (Proactive Prevention)",
    "operating-system": "## Operating System",
    "standards": "## Standards",
}

# Protected sections (cannot be auto-modified)
PROTECTED_SECTIONS = [
    "Sacred Content Standards",
    "The 11 Questions",
    "MCP Rule (The Iron Law)",
]

# Audit trail file
AUDIT_FILE = "outputs/learning/application-audit.json"


def validate_target_section(section: str) -> bool:
    """Check if section is valid and not protected."""
    if section not in VALID_SECTIONS:
        return False

    section_header = VALID_SECTIONS[section]
    for protected in PROTECTED_SECTIONS:
        if protected.lower() in section_header.lower():
            return False

    return True


def generate_rule_entry(
    rule_text: str,
    pattern_source: str,
    category: str = "behavioral",
    confidence: float = 0.0
) -> str:
    """Generate a properly formatted rule entry."""
    date = datetime.now().strftime("%Y-%m-%d")

    return f"""
### Pattern: {pattern_source}

- **First occurred:** {date} (auto-detected)
- **What happened:** {pattern_source}
- **Root cause:** To be determined through observation
- **Prevention:** {rule_text}
- **Status:** NEW (monitoring)
- **Confidence:** {confidence:.0%} (meta-learning system)
"""


def create_application_request(
    rule_text: str,
    target_section: str,
    pattern_source: str,
    confidence: float,
    validation_result: dict = None
) -> dict:
    """Create application request with full audit trail."""

    if not validate_target_section(target_section):
        return {
            "success": False,
            "error": f"Invalid or protected section: {target_section}",
            "valid_sections": list(VALID_SECTIONS.keys())
        }

    rule_entry = generate_rule_entry(
        rule_text=rule_text,
        pattern_source=pattern_source,
        confidence=confidence
    )

    request = {
        "timestamp": datetime.now().isoformat(),
        "action": "ADD_RULE",
        "target_file": "CLAUDE.md",
        "target_section": target_section,
        "section_header": VALID_SECTIONS[target_section],
        "rule_text": rule_text,
        "formatted_entry": rule_entry,
        "metadata": {
            "pattern_source": pattern_source,
            "confidence": confidence,
            "validation_result": validation_result,
            "auto_apply_eligible": confidence >= 0.85
        },
        "instructions": f"""
To apply this learning:

1. Open CLAUDE.md
2. Find section: "{VALID_SECTIONS[target_section]}"
3. Add the following entry:

{rule_entry}

4. Update "Last updated" line at end of file

Audit this change in: {AUDIT_FILE}
"""
    }

    return {"success": True, "request": request}


def log_to_audit(request: dict, applied: bool = False) -> None:
    """Log application request to audit trail."""
    audit_path = Path(AUDIT_FILE)
    audit_path.parent.mkdir(parents=True, exist_ok=True)

    audit_entry = {
        "timestamp": datetime.now().isoformat(),
        "request": request,
        "applied": applied,
        "status": "APPLIED" if applied else "PENDING"
    }

    # Append to audit file
    try:
        if audit_path.exists():
            with open(audit_path, "r") as f:
                audit_log = json.load(f)
        else:
            audit_log = {"entries": []}

        audit_log["entries"].append(audit_entry)
        audit_log["last_updated"] = datetime.now().isoformat()

        with open(audit_path, "w") as f:
            json.dump(audit_log, f, indent=2)

    except Exception as e:
        print(f"Warning: Could not update audit log: {e}", file=sys.stderr)


def main():
    """Main entry point."""
    import argparse

    parser = argparse.ArgumentParser(description="Apply learning to CLAUDE.md")
    parser.add_argument("rule_text", help="The rule text to apply")
    parser.add_argument("--section", default="documented-mistakes",
                        choices=list(VALID_SECTIONS.keys()),
                        help="Target section in CLAUDE.md")
    parser.add_argument("--pattern", default="Auto-detected pattern",
                        help="Source pattern description")
    parser.add_argument("--confidence", type=float, default=0.5,
                        help="Confidence score (0.0-1.0)")
    parser.add_argument("--dry-run", action="store_true",
                        help="Generate request without logging")

    args = parser.parse_args()

    result = create_application_request(
        rule_text=args.rule_text,
        target_section=args.section,
        pattern_source=args.pattern,
        confidence=args.confidence
    )

    if result["success"]:
        print(json.dumps(result["request"], indent=2))
        if not args.dry_run:
            log_to_audit(result["request"])
            print("\nLogged to audit trail.", file=sys.stderr)
    else:
        print(json.dumps(result, indent=2))
        sys.exit(1)


if __name__ == "__main__":
    main()
