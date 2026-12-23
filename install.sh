#!/usr/bin/env bash
# Install this QA skills kit into a target repository.
# Usage: ./install.sh /path/to/your-repo
set -euo pipefail

TARGET="${1:-}"
if [ -z "$TARGET" ]; then
  echo "Usage: $0 /path/to/your-repo"
  exit 1
fi
if [ ! -d "$TARGET" ]; then
  echo "Target directory does not exist: $TARGET"
  exit 1
fi

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Copy the .claude/skills tree into the target repo (merges if .claude exists).
mkdir -p "$TARGET/.claude"
cp -r "$KIT_DIR/.claude/skills" "$TARGET/.claude/"

# Bring README and NOTICE along (skip if the repo already has one).
[ -f "$TARGET/README.md" ] || cp "$KIT_DIR/README.md" "$TARGET/README.md"
[ -f "$TARGET/NOTICE.md" ] || cp "$KIT_DIR/NOTICE.md" "$TARGET/NOTICE.md"

echo "Installed skills:"
ls "$TARGET/.claude/skills"
echo ""
echo "Next: git add .claude README.md NOTICE.md && git commit -m 'Add QA automation skills' && git push"
