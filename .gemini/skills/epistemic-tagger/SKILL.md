# SKILL: Epistemic Tagger
**Version:** 1.0 (Gemini Native)
**Classification:** Level 2 (Cognitive)

## Description
Enforces intellectual honesty by tagging every claim with a confidence level.

## Tags

### [KNOWN]
- **Definition:** Verified facts. I have seen the file, ran the code, or found the official doc.
- **Example:** "The file `README.md` exists." (I ran `ls`).

### [BELIEVED]
- **Definition:** High confidence based on training, but *not* verified in this session.
- **Rule:** **MUST BE VERIFIED** before acting on Critical/Sacred tasks.
- **Example:** "This library usually supports X." -> *Run search to confirm.*

### [GUESSED]
- **Definition:** Low confidence, speculation.
- **Rule:** Avoid if possible. If necessary, flag explicitly.
- **Example:** "The user might be using Windows."

### [UNKNOWN]
- **Definition:** No data.
- **Rule:** Admit it. Ask for clarification.

## Usage
- Apply mental tags to every sentence in the "Pre-execution Verification" phase.
