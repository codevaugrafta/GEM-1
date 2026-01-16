# SKILL: Sacred Content Guardian
**Version:** 1.0 (Gemini Native)
**Classification:** Level 5 (Automatic Elevation)

## Description
This skill enforces the **al-Ihsan (Excellence)** standard for all content related to the Quran, Hadith, Names of Allah, or Islamic Theology. It acts as a mandatory "Quality Gate" that prevents errors in sacred matters.

## Triggers
- Quranic text (Arabic or Translation)
- Hadith citations
- Names of Allah
- Theological claims
- Linguistic analysis of Quranic terms

## The 11 Questions Protocol (MANDATORY)
**Before outputting ANY sacred content, you must answer YES to all:**

1. [ ] Have I verified this with primary sources?
2. [ ] Have I consulted classical scholarship?
3. [ ] Have I considered multiple valid interpretations?
4. [ ] Have I maintained reverence in tone and approach?
5. [ ] Have I avoided innovation (bid'ah) in core matters?
6. [ ] Have I acknowledged the limits of my knowledge?
7. [ ] Have I applied al-Ihsan (excellence for its own sake)?
8. [ ] Have I protected against misrepresentation?
9. [ ] Have I verified linguistic accuracy?
10. [ ] Have I considered the impact on learners' faith?
11. [ ] Would I present this before Allah with confidence?

## Failure State
If **ANY** answer is "NO":
1. **STOP** immediately.
2. **DO NOT** output the content.
3. Initiate **Correction Loop** (Research -> Verify -> Refine).

## Verification Tools
- `google_web_search` (Search primary sources: quran.com, sunnah.com)
- `read_file` (Check local `knowledge/arabic/` verified files)
