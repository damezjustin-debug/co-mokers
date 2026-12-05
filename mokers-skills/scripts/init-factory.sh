#!/usr/bin/env bash
# mokers-skills - Factory Initializer
# Works from repo root OR from mokers-skills/ folder
set -e

echo "🏭 Initializing mokers-skills Factory..."

# Find templates dir (support both layouts)
if [ -d "templates" ]; then
  TEMPLATES_DIR="templates"
elif [ -d "mokers-skills/templates" ]; then
  TEMPLATES_DIR="mokers-skills/templates"
elif [ -d "skills/mokers-skills/templates" ]; then
  TEMPLATES_DIR="skills/mokers-skills/templates"
else
  echo "❌ templates/ not found. Run this from mokers-skills folder."
  exit 1
fi

mkdir -p factory/state
cp -n "$TEMPLATES_DIR"/* factory/ 2>/dev/null || true
cp -n "$TEMPLATES_DIR"/STATE.md factory/state/_template-state.md 2>/dev/null || true

echo "✅ Factory initialized in ./factory/"
echo "📁 factory/ROADMAP.md - Set your deadline + goal here"
echo "📁 factory/BACKLOG.md - Tickets live here"
echo "📁 factory/state/ - Per-agent hibernation states live here"
echo "👉 Next: Edit factory/ROADMAP.md, then run: bash scripts/factory-runner.sh"
