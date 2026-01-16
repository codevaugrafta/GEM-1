#!/usr/bin/env python3
"""
Violation Detector - Quality Gatekeeper Analysis Tool
Part of Hybrid Quality Gate (Protocol 0 + Stop Hook + Scripts)

This script analyzes text for quality violations according to OS protocols:
- MCP Rule violations (estimates without verification)
- Sacred Content violations (missing al-Ihsan requirements)
- Epistemic violations (untagged claims, GUESSED without follow-up)

Usage:
    python violation_detector.py --text "Your text to analyze"
    python violation_detector.py --file response.md
    cat response.md | python violation_detector.py --stdin

Created: 2026-01-13
"""

import re
import sys
import argparse
from dataclasses import dataclass
from typing import List, Tuple


@dataclass
class Violation:
    """Represents a single violation detected in text"""
    type: str  # MCP, SACRED, EPISTEMIC
    severity: str  # BLOCK, WARN
    description: str
    matched_text: str
    line_number: int = 0
    score_impact: int = 0


class ViolationDetector:
    """Detects quality violations according to OS protocols"""

    # MCP Rule patterns - estimates without verification
    MCP_PATTERNS = [
        # Time estimates
        (r'\b(\d+)\s*(hours?|minutes?|days?|weeks?|months?|years?)\b', 'Time estimate'),
        (r'\bapproximately\s+\d+', 'Approximation'),
        (r'\babout\s+\d+', 'Approximation'),
        (r'\broughly\s+\d+', 'Approximation'),
        # Probability claims
        (r'\bprobably\b', 'Probability claim'),
        (r'\blikely\b', 'Probability claim'),
        (r'\btypically\b', 'Typical pattern claim'),
        (r'\busually\b', 'Typical pattern claim'),
        (r'\bshould be\b', 'Assumption'),
        (r'\bmight be\b', 'Speculation'),
    ]

    # Verification indicators
    VERIFICATION_PATTERNS = [
        r'\baccording to\b',
        r'\bsource:\s*',
        r'\breference:\s*',
        r'\bdocumentation shows\b',
        r'\bresearch indicates\b',
        r'\bwebsearch\b',
        r'\bverified\b',
        r'\[KNOWN\]',
    ]

    # Sacred content triggers
    SACRED_PATTERNS = [
        (r'[\u0600-\u06FF]+', 'Arabic text'),  # Arabic Unicode range
        (r'\bsurah\b', 'Quranic reference'),
        (r'\bayah\b', 'Quranic reference'),
        (r'\btafsir\b', 'Exegesis reference'),
        (r'\bhadith\b', 'Hadith reference'),
        (r'\bquran\b', 'Quranic reference'),
        (r'\bfiqh\b', 'Jurisprudence reference'),
    ]

    # Sacred content requirements
    SACRED_REQUIREMENTS = [
        (r'\bIbn Kathir\b|\bal-Tabari\b|\bal-Zamakhshari\b|\bQurtubi\b', 'Classical scholarship'),
        (r'\bAllahu A.?lam\b', 'Knowledge limits'),
        (r'\bبسم الله\b|\bbismillah\b', 'Reverent opening'),
        (r'\bصلى الله عليه وسلم\b|\bsallallahu\b', 'Salawat'),
        (r'multiple interpretations?|various scholars|some hold\b', 'Multiple interpretations'),
    ]

    # Epistemic tags
    EPISTEMIC_TAGS = ['KNOWN', 'BELIEVED', 'GUESSED', 'UNKNOWN']

    def __init__(self):
        self.violations: List[Violation] = []
        self.metrics = {
            'mcp_violations': 0,
            'sacred_violations': 0,
            'epistemic_violations': 0,
            'quality_score': 100,
            'tags_found': {tag: 0 for tag in self.EPISTEMIC_TAGS},
            'verifications_found': 0,
            'sacred_content_present': False,
        }

    def detect_violations(self, text: str) -> List[Violation]:
        """Analyze text and return list of violations"""
        self.violations = []
        self.metrics = {
            'mcp_violations': 0,
            'sacred_violations': 0,
            'epistemic_violations': 0,
            'quality_score': 100,
            'tags_found': {tag: 0 for tag in self.EPISTEMIC_TAGS},
            'verifications_found': 0,
            'sacred_content_present': False,
        }

        lines = text.split('\n')

        # Count verifications first
        for pattern in self.VERIFICATION_PATTERNS:
            matches = re.findall(pattern, text, re.IGNORECASE)
            self.metrics['verifications_found'] += len(matches)

        # Count epistemic tags
        for tag in self.EPISTEMIC_TAGS:
            self.metrics['tags_found'][tag] = len(re.findall(rf'\b{tag}\b', text))

        # Check for MCP violations
        self._check_mcp_violations(text, lines)

        # Check for sacred content
        self._check_sacred_content(text, lines)

        # Check for epistemic violations
        self._check_epistemic_violations(text, lines)

        return self.violations

    def _check_mcp_violations(self, text: str, lines: List[str]):
        """Check for MCP Rule violations (estimates without verification)"""
        for pattern, desc in self.MCP_PATTERNS:
            for i, line in enumerate(lines, 1):
                matches = re.finditer(pattern, line, re.IGNORECASE)
                for match in matches:
                    # Check if this line has verification
                    has_verification = any(
                        re.search(vp, line, re.IGNORECASE)
                        for vp in self.VERIFICATION_PATTERNS
                    )
                    if not has_verification and self.metrics['verifications_found'] == 0:
                        violation = Violation(
                            type='MCP',
                            severity='BLOCK' if 'estimate' in desc.lower() else 'WARN',
                            description=f'{desc} without verification',
                            matched_text=match.group(),
                            line_number=i,
                            score_impact=10 if 'estimate' in desc.lower() else 5
                        )
                        self.violations.append(violation)
                        self.metrics['mcp_violations'] += 1
                        self.metrics['quality_score'] -= violation.score_impact

    def _check_sacred_content(self, text: str, lines: List[str]):
        """Check for sacred content and verify al-Ihsan requirements"""
        # Detect sacred content
        for pattern, desc in self.SACRED_PATTERNS:
            if re.search(pattern, text, re.IGNORECASE):
                self.metrics['sacred_content_present'] = True
                break

        if not self.metrics['sacred_content_present']:
            return

        # Check al-Ihsan requirements
        missing_requirements = []
        for pattern, req in self.SACRED_REQUIREMENTS:
            if not re.search(pattern, text, re.IGNORECASE):
                missing_requirements.append(req)

        for req in missing_requirements:
            violation = Violation(
                type='SACRED',
                severity='BLOCK',
                description=f'Missing al-Ihsan requirement: {req}',
                matched_text='[Sacred content detected]',
                line_number=0,
                score_impact=10
            )
            self.violations.append(violation)
            self.metrics['sacred_violations'] += 1
            self.metrics['quality_score'] -= violation.score_impact

    def _check_epistemic_violations(self, text: str, lines: List[str]):
        """Check for epistemic tagging violations"""
        # Check for GUESSED without follow-up
        guessed_count = self.metrics['tags_found']['GUESSED']
        verification_count = self.metrics['verifications_found']

        if guessed_count > verification_count:
            violation = Violation(
                type='EPISTEMIC',
                severity='BLOCK',
                description=f'GUESSED claims ({guessed_count}) exceed verifications ({verification_count})',
                matched_text='GUESSED without follow-up',
                line_number=0,
                score_impact=10
            )
            self.violations.append(violation)
            self.metrics['epistemic_violations'] += 1
            self.metrics['quality_score'] -= violation.score_impact

        # Ensure score doesn't go below 0
        self.metrics['quality_score'] = max(0, self.metrics['quality_score'])

    def get_report(self) -> str:
        """Generate a quality report"""
        report = []
        report.append("=" * 60)
        report.append("QUALITY GATEKEEPER ANALYSIS REPORT")
        report.append("=" * 60)
        report.append("")

        # Metrics
        report.append("## METRICS")
        report.append(f"- Quality Score: {self.metrics['quality_score']}/100")
        report.append(f"- Verifications Found: {self.metrics['verifications_found']}")
        report.append(f"- Sacred Content Present: {self.metrics['sacred_content_present']}")
        report.append("")

        # Epistemic Tags
        report.append("## EPISTEMIC TAGS")
        for tag, count in self.metrics['tags_found'].items():
            report.append(f"- {tag}: {count}")
        report.append("")

        # Violations
        if self.violations:
            report.append("## VIOLATIONS")
            report.append("")
            for v in self.violations:
                status = "❌ BLOCK" if v.severity == 'BLOCK' else "⚠️ WARN"
                report.append(f"{status} [{v.type}] {v.description}")
                report.append(f"   Line: {v.line_number}, Impact: -{v.score_impact}")
                report.append(f"   Matched: \"{v.matched_text[:50]}...\"" if len(v.matched_text) > 50 else f"   Matched: \"{v.matched_text}\"")
                report.append("")
        else:
            report.append("## VIOLATIONS")
            report.append("✅ No violations detected")
            report.append("")

        # Rating
        score = self.metrics['quality_score']
        if score >= 90:
            rating = "Excellent (al-Ihsan standard)"
        elif score >= 70:
            rating = "Good (meets standards)"
        elif score >= 50:
            rating = "Adequate (minor issues)"
        else:
            rating = "Needs Improvement (significant issues)"

        report.append("## RATING")
        report.append(f"**{rating}**")
        report.append("")

        # Recommendations
        if self.violations:
            report.append("## RECOMMENDATIONS")
            if self.metrics['mcp_violations'] > 0:
                report.append("- Add verification (WebSearch) for estimates")
                report.append("- Cite sources with 'According to [source]'")
            if self.metrics['sacred_violations'] > 0:
                report.append("- Reference classical scholarship (Ibn Kathir, al-Tabari, etc.)")
                report.append("- Add reverent phrases (Allahu A'lam, Bismillah)")
                report.append("- Acknowledge multiple interpretations")
            if self.metrics['epistemic_violations'] > 0:
                report.append("- Verify GUESSED claims before stating")
                report.append("- Use KNOWN only for verified facts")
            report.append("")

        report.append("=" * 60)
        return "\n".join(report)


def main():
    parser = argparse.ArgumentParser(
        description='Detect quality violations in text according to OS protocols'
    )
    parser.add_argument('--text', type=str, help='Text to analyze')
    parser.add_argument('--file', type=str, help='File to analyze')
    parser.add_argument('--stdin', action='store_true', help='Read from stdin')
    parser.add_argument('--json', action='store_true', help='Output as JSON')

    args = parser.parse_args()

    # Get text to analyze
    text = ""
    if args.text:
        text = args.text
    elif args.file:
        with open(args.file, 'r', encoding='utf-8') as f:
            text = f.read()
    elif args.stdin or not sys.stdin.isatty():
        text = sys.stdin.read()
    else:
        parser.print_help()
        sys.exit(1)

    # Analyze
    detector = ViolationDetector()
    violations = detector.detect_violations(text)

    # Output
    if args.json:
        import json
        output = {
            'metrics': detector.metrics,
            'violations': [
                {
                    'type': v.type,
                    'severity': v.severity,
                    'description': v.description,
                    'matched_text': v.matched_text,
                    'line_number': v.line_number,
                    'score_impact': v.score_impact
                }
                for v in violations
            ]
        }
        print(json.dumps(output, indent=2))
    else:
        print(detector.get_report())

    # Exit code based on blocking violations
    blocking_violations = [v for v in violations if v.severity == 'BLOCK']
    sys.exit(1 if blocking_violations else 0)


if __name__ == "__main__":
    main()
