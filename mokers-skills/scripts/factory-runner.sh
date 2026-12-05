#!/usr/bin/env bash
# mokers-skills - Factory Runner (24/7 loop - simple version)
# This is a starter runner. It checks deadline + boards and tells you which agent to run next.
# For full autonomous mode, run this in a loop on your VPS / tmux and connect your AI agent per ticket.
set -e

FACTORY_DIR="factory"
if [ ! -d "$FACTORY_DIR" ]; then
  echo "❌ factory/ not found. Run: bash scripts/init-factory.sh first"
  exit 1
fi

echo "🏭 mokers-skills Factory Runner - $(date)"
echo "----------------------------------------"

echo ""
echo "📋 ROADMAP:"
head -n 10 "$FACTORY_DIR/ROADMAP.md" || true

echo ""
echo "📦 BACKLOG:"
cat "$FACTORY_DIR/BACKLOG.md" | head -n 30

echo ""
echo "🔨 IN PROGRESS:"
cat "$FACTORY_DIR/IN_PROGRESS.md" | head -n 20

echo ""
echo "🐛 BUGS:"
cat "$FACTORY_DIR/BUGS.md" | head -n 20

echo ""
echo "💤 HIBERNATION STATES:"
ls -1 "$FACTORY_DIR/state/" 2>/dev/null || echo "(no state files yet)"

echo ""
echo "✅ Next action:"
echo "1. Pick 1 ticket from BACKLOG.md"
echo "2. Run the matching agent from agents/ (e.g. backend ticket -> 02-backend)"
echo "3. Agent works, writes state to factory/state/<agent>-state.md, moves ticket to DONE/BUGS"
echo "4. If token ~10%, agent hibernates. Wait for quota reset (e.g. 1h), then wake it with its STATE file only."
echo ""
echo "💡 For 24/7 mode: run this in tmux / VPS loop:"
echo "   while true; do bash scripts/factory-runner.sh; sleep 3600; done"
echo "   Or connect your AI tool (Opencode / Claude Code / Cursor) to pick next ticket automatically."
