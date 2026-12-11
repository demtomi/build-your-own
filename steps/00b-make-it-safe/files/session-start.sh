#!/bin/zsh
# Runs at the start of every Claude Code session. Prints the top of STATUS.md and OPEN-ITEMS.md so the AI starts informed.
root="${CLAUDE_PROJECT_DIR:-$HOME/business}"
for f in STATUS.md OPEN-ITEMS.md; do
  if [ -f "$root/$f" ]; then
    print "--- $f (first 40 lines)"
    head -n 40 "$root/$f"
  fi
done
exit 0
