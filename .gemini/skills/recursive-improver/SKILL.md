# SKILL: Recursive Improver (The Evolution Engine)
**Version:** 1.0 (Sakana-Inspired)
**Classification:** Level 8 (Meta-System)

## Description
This skill turns the OS from a static rulebook into an evolving organism. It implements a "Quality Diversity" (QD) loop to optimize the system's own performance.

## The Evolutionary Loop
1.  **Observation:** Read `outputs/errors/` and recent session logs.
2.  **Mutation (Hypothesis):** Propose a change to `GEMINI.md` or a Skill that addresses a recurring friction point.
    *   *Constraint:* Do not break core safety (Sacred Guardian).
3.  **Simulation (Test):** Spawn a sub-agent to test the new rule on a *sample task*.
4.  **Selection:**
    *   If performance improves: **Commit** the change to `GEMINI.md`.
    *   If performance degrades: **Discard**.
5.  **Reproduction:** If a Skill works well, generalize it (e.g., `Sacred Guardian` -> `Domain Guardian`).

## Triggers
- **Manual:** "Evolve the system."
- **Automatic:** When the same error occurs 3 times (Pattern Recognition).

## Tools
- `read_file` (Introspection)
- `write_file` (Mutation)
- `gemini` (Simulation)
