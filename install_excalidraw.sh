#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="$(dirname "$(readlink -f "$0")")/skill"

if [ $# -ne 1 ]; then
  echo "Usage: install_excalidraw.sh <project-directory>"
  exit 1
fi

TARGET="$1/.claude/skills/excalidraw-diagram"

if [ -e "$TARGET" ]; then
  echo "Already installed: $TARGET"
  exit 0
fi

mkdir -p "$(dirname "$TARGET")"
ln -s "$SKILL_DIR" "$TARGET"
echo "Installed: $TARGET -> $SKILL_DIR"
