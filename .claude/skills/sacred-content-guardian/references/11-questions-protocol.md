# Sacred Content Guardian - 11 Questions Protocol

**Source:** Operating System Handbook - Level 5 (الإحسان Standard)

## Purpose
Enforce الإحسان (utmost excellence) standard for all Quranic/Islamic content. Apply 11 Questions Protocol to ensure zero tolerance for error.

## The 11 Questions (ALL must be YES)

Before proceeding with sacred content work, ALL 11 questions must be answered affirmatively:

1. **Have I verified this with primary sources?**
   - Quran text from authenticated sources
   - Hadith from Sahih collections
   - Classical tafsir (Ibn Kathir, Tabari, etc.)

2. **Have I consulted classical scholarship?**
   - Not relying on modern interpretations alone
   - Referenced traditional scholars
   - Acknowledged scholarly consensus (ijma')

3. **Have I considered multiple valid interpretations?**
   - Not presenting single interpretation as absolute (except clear-cut matters)
   - Acknowledged legitimate differences (ikhtilaf)
   - Respected madhahib perspectives

4. **Have I maintained reverence in tone and approach?**
   - Appropriate adab (etiquette) in language
   - No casual or flippant tone
   - Respect for sacredness of content

5. **Have I avoided innovation (bid'ah) in core matters?**
   - Stayed within bounds of traditional understanding
   - Not introduced novel theological claims
   - Distinguished between established and speculative

6. **Have I acknowledged the limits of my knowledge?**
   - Used "Allahu A'lam" (Allah knows best) where appropriate
   - Did not overstep expertise
   - Referred to human scholars when needed

7. **Have I applied الإحسان (excellence for its own sake)?**
   - Done this with utmost care
   - Not rushed or cut corners
   - Excellence as worship, not just task completion

8. **Have I protected against misrepresentation?**
   - Verified translations accurate
   - Context preserved
   - No misleading simplifications

9. **Have I verified linguistic accuracy?**
   - Arabic terms used correctly
   - Grammatical analysis sound (for Quranic Arabic)
   - Morphological precision maintained

10. **Have I considered the impact on learners' faith?**
    - Will this strengthen or potentially harm iman?
    - Is this pedagogically sound for faith formation?
    - Have I been sensitive to spiritual impact?

11. **Would I present this before Allah with confidence?**
    - Final integrity check
    - Am I content to meet Allah having authored this?
    - Zero tolerance for "probably correct"

**If ANY answer is "no" → STOP. Fix before proceeding.**

## Automatic Triggers

This skill MUST activate when content includes:
- Quranic text (Arabic or translation)
- Surah names, verse references (e.g., "Surah Al-Fatiha", "2:255")
- Hadith content or narrations
- Names of Allah (اسماء الله الحسنى)
- Islamic scholarship or theological claims
- Arabic linguistics in Quranic context
- Curriculum design for Quranic comprehension

**User preference CANNOT override this. Safety protocol.**

## Implementation Requirements

### Skill Must:
1. Detect sacred content automatically (keywords, patterns)
2. Apply ALL 11 Questions before allowing response
3. BLOCK response if any question = NO
4. Require evidence of الإحسان standard
5. Log sacred content instances to outputs/quality/

### Output Format

**When triggered:**
```
SACRED CONTENT OVERRIDE - Automatic Level 5 elevation

11 Questions Protocol Applied:
1. Primary sources verified: [YES/NO + evidence]
2. Classical scholarship consulted: [YES/NO + sources]
...
11. Content meets الإحسان standard: [YES/NO]

[If all YES: Proceed with response]
[If any NO: BLOCKED until fixed]
```

## Integration Points
- Triggered by task-classifier (Level 5 flag)
- Validated by quality-gatekeeper (post-response check)
- Works with epistemic-tagger (KNOWN sources required, no GUESSED)
- Logs to error-logger if standards violated
