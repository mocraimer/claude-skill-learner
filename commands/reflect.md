---
description: Analyze diary entries to update CLAUDE.md and extract reusable skills
---

# Reflect with Skill Extraction

Analyze diary entries to update CLAUDE.md AND extract reusable skills.

## Instructions

### Phase 1: Read Inputs

1. Read unprocessed entries from `~/.claude/memory/diary/` (check `~/.claude/memory/processed.log` to skip already-processed)
2. Read current `~/.claude/CLAUDE.md`
3. Read `~/.claude/skills/learned/INDEX.md`

### Phase 2: Standard Reflection

1. Identify patterns across diary entries (2+ occurrences = pattern)
2. Look for existing CLAUDE.md rule violations to strengthen
3. Update `~/.claude/CLAUDE.md` with new one-line bullet rules for preferences and patterns

### Phase 3: Skill Extraction

Analyze diary entries for **reusable problem-solving approaches**.

**Skill criteria (must meet ALL):**
- Solved a non-trivial problem
- Technique could apply to similar future problems
- More concrete than a preference (not "use short names" but "for retry logic, use exponential backoff starting at 100ms, max 5 retries")

**NOT a skill:**
- Style preferences → go in CLAUDE.md instead
- One-off bug fixes for specific code
- Project-specific config

For each new skill, create `~/.claude/skills/learned/[domain]-[short-name].md`:

```markdown
---
name: [short-name]
domain: [coding|testing|debugging|architecture|devops]
learned: [YYYY-MM-DD]
source: [diary-filename]
---

## When to Use
[What problem pattern triggers this skill]

## Approach
[The specific technique - be concrete]

## Example
[Brief example from the session]
```

### Phase 4: Update Index

Add new skills to `~/.claude/skills/learned/INDEX.md` under the appropriate domain and in "Recently Added".

### Phase 5: Mark Processed

Append processed filenames to `~/.claude/memory/processed.log`

### Phase 6: Report

Output a summary:
- CLAUDE.md rules added/updated
- Skills extracted (with names)
- Patterns noticed but not yet skills (watching for recurrence)
