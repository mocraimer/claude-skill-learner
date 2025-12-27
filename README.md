# Claude Skill Learner

Learn from your Claude Code sessions. Captures successful approaches, extracts reusable skills, indexes them by domain.

## Installation

### Option 1: Claude Code Plugin (recommended)

```bash
claude plugins add github:SmartCaptions/claude-skill-learner
```

### Option 2: Manual Install

```bash
git clone https://github.com/SmartCaptions/claude-skill-learner /tmp/skill-learner
cd /tmp/skill-learner && ./install.sh
```

## Usage

### Capture a session
```
/diary
```
Records what happened: solutions applied, techniques used, challenges encountered.

### Extract skills
```
/reflect
```
Analyzes diary entries, updates `~/.claude/CLAUDE.md` with patterns, extracts reusable skills to `~/.claude/skills/learned/`.

### Check skills before complex tasks
Look at `~/.claude/skills/learned/INDEX.md` for relevant approaches.

## How It Works

1. **Diary entries** capture session context, solutions, and techniques
2. **Reflection** identifies patterns (2+ occurrences) and extracts skills
3. **Skills** are indexed by domain: coding, testing, debugging, architecture, devops
4. **CLAUDE.md** gets updated with preferences and rules
5. **Pre-compact hook** auto-runs `/diary` before context compaction

## Skill Format

```markdown
---
name: exponential-backoff
domain: coding
learned: 2025-01-15
source: 2025-01-15-session-1.md
---

## When to Use
Retry logic for flaky operations (API calls, DB connections)

## Approach
Start at 100ms, double each retry, max 5 attempts, add jitter

## Example
await retry(fetchData, { initial: 100, max: 5, jitter: true })
```

## Directory Structure

```
~/.claude/
├── commands/
│   ├── diary.md      # /diary command
│   └── reflect.md    # /reflect command
├── hooks/
│   └── pre-compact.sh
├── memory/
│   ├── diary/        # Session entries
│   └── processed.log
├── skills/
│   └── learned/
│       ├── INDEX.md
│       └── [domain]-[skill].md
└── CLAUDE.md         # Updated with patterns
```

## License

MIT
