# Verification Protocol

**Consolidated from:** checkpoint-verification-protocol.md + research-implementation-protocol.md
**Core principle:** VERIFY BEFORE EXECUTE. ALWAYS.

---

## Two Rules

### Rule 1: READ BEFORE RESUMING

**When resuming from checkpoint:**
1. Read checkpoint file COMPLETELY
2. Read any files it references
3. State understanding to user
4. Wait for confirmation
5. THEN execute

**Checklist:**
- [ ] Checkpoint read completely
- [ ] Key concepts identified
- [ ] Understanding confirmed with user

### Rule 2: IMPLEMENT BEFORE CLAIMING

**Before claiming discovery/completion:**
1. Build minimal implementation
2. Test it works
3. Document actual results (not theory)
4. THEN present findings

**Checklist:**
- [ ] Have I BUILT something? (not just researched)
- [ ] Have I TESTED it? (not just theorized)
- [ ] Do I have EVIDENCE? (not just logic)

---

## Evidence Standard

| Tag | Meaning | Evidence Required |
|-----|---------|------------------|
| KNOWN | Verified empirically | Test results, implementation proof |
| BELIEVED | High confidence, not tested | Logical reasoning |
| GUESSED | Speculation | Pattern matching |
| UNKNOWN | No information | None |

**Rule:** Cannot claim KNOWN without empirical evidence.

---

## Sacred Content (Level 5)

**When Allah's name is invoked (BismiLlah, lillah, etc.):**
- Quality threshold: 95+ (not 70+)
- Implementation + Testing REQUIRED
- Would I present this before Allah with confidence?

---

## Quality Gate

**Cannot proceed until:**
- [ ] Checkpoints read (if resuming)
- [ ] Implementation exists (if claiming)
- [ ] Testing completed (if presenting)
- [ ] Evidence provided (if asserting)

**If ANY checkbox empty → STOP, complete it first.**

---

wa Allahu al-Musta'an
