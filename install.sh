#!/bin/bash
set -e

echo "Installing Claude Skill Learner..."

# Create directories
mkdir -p ~/.claude/commands
mkdir -p ~/.claude/hooks
mkdir -p ~/.claude/memory/diary
mkdir -p ~/.claude/skills/learned

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Copy commands
cp "$SCRIPT_DIR/commands/"*.md ~/.claude/commands/

# Copy hooks
cp "$SCRIPT_DIR/hooks/"*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh

# Copy skill index if not exists
if [ ! -f ~/.claude/skills/learned/INDEX.md ]; then
    cp "$SCRIPT_DIR/skills/learned/INDEX.md" ~/.claude/skills/learned/
fi

# Create processed.log if not exists
touch ~/.claude/memory/processed.log

# Add to CLAUDE.md if not already there
if ! grep -q "Learned Skills" ~/.claude/CLAUDE.md 2>/dev/null; then
    cat >> ~/.claude/CLAUDE.md << 'CLAUDEMD'

## Learned Skills

Before solving non-trivial problems, check `~/.claude/skills/learned/INDEX.md` for relevant approaches from past sessions.

When a learned skill helps, mention which one so effectiveness can be tracked.

When solving something in a reusable way, flag it for capture in the next /diary.
CLAUDEMD
fi

echo "Done! Commands available: /diary, /reflect"
echo "Skills index: ~/.claude/skills/learned/INDEX.md"
