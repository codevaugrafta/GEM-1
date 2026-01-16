#!/bin/bash

# Resume Session Helper
# Starts a fresh Claude Code session with full context preserved

cd /Users/vonofgrafta/Documents/LisanGroup

# Get the most recent checkpoint
LATEST_CHECKPOINT=$(ls -t CONVERSATION-CHECKPOINT-*.md checkpoints/checkpoint-*.md 2>/dev/null | head -1)

if [ -z "$LATEST_CHECKPOINT" ]; then
    echo "❌ No checkpoint found. Starting fresh session."
    echo "   Creating initial checkpoint..."
    echo "# Initial Checkpoint" > CONVERSATION-CHECKPOINT-$(date +%Y%m%d).md
    LATEST_CHECKPOINT="CONVERSATION-CHECKPOINT-$(date +%Y%m%d).md"
fi

echo "✅ Found checkpoint: $LATEST_CHECKPOINT"
echo ""
echo "🚀 Starting fresh Claude Code session..."
echo "   I will automatically read:"
echo "   - CLAUDE.md (project context)"
echo "   - $LATEST_CHECKPOINT (conversation state)"
echo ""
echo "📋 First message to send:"
echo "   \"Read CLAUDE.md and $LATEST_CHECKPOINT to restore full context.\""
echo ""
echo "Press Enter to start..."
read

# Start Claude Code
claude --session curriculum-$(date +%Y%m%d-%H%M%S)
