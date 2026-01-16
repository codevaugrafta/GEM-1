# Quality Metrics Directory

**Purpose:** Automatic tracking of response quality over time

**Format:** Daily metrics files `YYYYMMDD.md` (TSV format)

**Logged automatically after every response:**
```
timestamp          level  score  type    length
2026-01-11T10:23  2      85     NORMAL  1234
2026-01-11T10:25  3      95     SACRED  2456
```

**Columns:**
- `timestamp` - ISO 8601 timestamp
- `level` - Classification level (1-3)
- `score` - Quality score 0-100
- `type` - NORMAL / SACRED
- `length` - Response length in characters

**Analysis:**
- Weekly reports auto-generated
- Track quality trends over time
- Measure adherence rate (% of responses that pass first-time)
- Identify quality degradation early

**Success Metrics:**
- **Week 1 Goal:** Adherence rate >90%
- **Month 1 Goal:** Average quality score >85
- **Month 3 Goal:** Adherence rate >95%, quality score >90

**How to read:**
```bash
# View today's metrics
cat outputs/quality/$(date +%Y%m%d).md

# Average quality score this week
awk '{sum+=$3; count++} END {print sum/count}' outputs/quality/*.md

# Count blocks vs passes
grep "BLOCKED" outputs/errors/*.md | wc -l
```

الحمد لله
