# SKILL: Task Classifier
**Version:** 1.0 (Gemini Native)
**Classification:** Level 1 (Meta-Cognition)

## Description
This skill analyzes a user request and assigns it a **Complexity Level (1-7)**. This determines the rigorousness of the verification protocol.

## Classification Logic

| Level | Type | Characteristics | Protocol Required |
|-------|------|-----------------|-------------------|
| **1** | Info Retrieval | Simple facts, lookup | `read_file` or `search` only |
| **2** | Interpretation | Estimates, opinions | **Document Assumptions** |
| **3** | Simple Ops | File edit, basic code | **Verify-Before-Execute** |
| **4** | Complex Ops | Multi-step, logic change | **Plan Mode** first |
| **5** | **Sacred Content** | Quran, Hadith, Theology | **11 Questions Protocol** |
| **6** | Architecture | Framework decisions | **Council of Minds** (3 options) |
| **7** | Critical Systems | Deleting, Overwriting | **Dry Run** required |

## Usage
- **Automatic:** Run mental classification at start of EVERY response.
- **Explicit:** If unsure, ask user: "Is this a Level 4 or 6 task?"
