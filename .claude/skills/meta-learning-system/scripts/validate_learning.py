#!/usr/bin/env python3
"""
Multi-Model Validation for Meta-Learning System
Validates learnings using a multi-model pipeline.

Pipeline: Haiku filter -> Sonnet analyze -> Opus decide

Part of the Hybrid Meta-Learning System
Created: 2026-01-13

Note: This script generates prompts for the validation pipeline.
Actual model invocation happens via Claude Code Task tool.
"""

import sys
import json
from datetime import datetime


def generate_haiku_filter_prompt(learning: str) -> str:
    """Generate prompt for Haiku to filter obvious non-learnings."""
    return f"""Quick validation check for this potential learning:

"{learning}"

Answer ONLY with JSON:
{{
    "is_valid_learning": true/false,
    "reason": "one line explanation"
}}

Criteria for valid learning:
- Actionable (can be followed)
- Specific (not vague)
- Relevant to AI assistant behavior
"""


def generate_sonnet_analysis_prompt(learning: str) -> str:
    """Generate prompt for Sonnet to analyze the learning."""
    return f"""Analyze this potential learning pattern:

"{learning}"

Provide analysis in JSON format:
{{
    "category": "execution|verification|epistemic|communication|other",
    "is_generalizable": true/false,
    "potential_conflicts": ["list of rules this might conflict with"],
    "suggested_rule": "Concrete rule text if generalizable",
    "confidence": 0.0-1.0,
    "rationale": "explanation"
}}

Consider:
1. Does this apply broadly or just to specific situations?
2. Could following this rule cause problems?
3. How would this be tested/verified?
"""


def generate_opus_decision_prompt(learning: str, haiku_result: dict, sonnet_result: dict) -> str:
    """Generate prompt for Opus to make final decision."""
    return f"""Final decision on applying this learning to CLAUDE.md:

Learning: "{learning}"

Haiku filter result: {json.dumps(haiku_result)}
Sonnet analysis: {json.dumps(sonnet_result)}

Make final decision in JSON format:
{{
    "decision": "APPLY|REJECT|DEFER",
    "confidence": 0.0-1.0,
    "final_rule_text": "Rule to add (if APPLY)",
    "target_section": "documented-mistakes|operating-system|standards|other",
    "rationale": "Complete reasoning",
    "caveats": ["Any important notes"]
}}

Apply al-Ihsan standard: Would this rule improve quality?
"""


def generate_validation_pipeline(learning: str) -> dict:
    """Generate complete validation pipeline prompts."""
    return {
        "timestamp": datetime.now().isoformat(),
        "learning": learning,
        "pipeline": {
            "step_1_haiku_filter": {
                "model": "haiku",
                "purpose": "Quick filter for obvious non-learnings",
                "prompt": generate_haiku_filter_prompt(learning)
            },
            "step_2_sonnet_analysis": {
                "model": "sonnet",
                "purpose": "Deep analysis of the learning",
                "prompt": generate_sonnet_analysis_prompt(learning),
                "depends_on": "step_1 must return is_valid_learning=true"
            },
            "step_3_opus_decision": {
                "model": "opus",
                "purpose": "Final decision on application",
                "prompt_template": "Uses results from steps 1 and 2",
                "note": "Only runs if Sonnet confidence >= 0.7"
            }
        },
        "execution_instructions": """
To execute this pipeline:
1. Run step_1 with Haiku (Task tool, model="haiku")
2. If is_valid_learning=true, run step_2 with Sonnet
3. If Sonnet confidence >= 0.7, run step_3 with Opus
4. Apply or reject based on Opus decision
"""
    }


def main():
    """Main entry point."""
    if len(sys.argv) < 2:
        print("Usage: validate_learning.py <learning_text>")
        print('Example: validate_learning.py "Always verify before claiming success"')
        sys.exit(1)

    learning = " ".join(sys.argv[1:])
    pipeline = generate_validation_pipeline(learning)

    print(json.dumps(pipeline, indent=2))


if __name__ == "__main__":
    main()
