# /checkpoint - Create Session Checkpoint

Create a comprehensive checkpoint for seamless resume.

## Usage
`/checkpoint` - Create checkpoint with current session state
`/checkpoint [name]` - Create named checkpoint

## What it does
1. Gather current session state
2. List files modified
3. Summarize decisions made
4. Create resume prompt

## Checkpoint Structure

```markdown
# Checkpoint - [DATE]

## Session Summary
[Brief description of what was accomplished]

## Files Modified
[List of all files changed this session]

## Decisions Made
[Key decisions and their rationale]

## Next Steps
[What should happen next]

## Resume Prompt
[Exact prompt to continue seamlessly]
```

## Location
`checkpoints/[name]-YYYYMMDD.md`
