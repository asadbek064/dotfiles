#!/bin/bash
# Save as ~/bin/update-claude-date.sh and chmod +x

FILE="$HOME/.claude/CLAUDE.md"
DATE="- **Current date**: $(date +%Y-%m-%d)"

# Update the first line containing "Current date"
sed -i '' "s/- \*\*Current date\*\*: .*/$DATE/" "$FILE"
