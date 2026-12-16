#!/usr/bin/env bash
# Installs no-yes into ~/.claude/skills (default) or ./.claude/skills (--project).
set -euo pipefail

REPO="https://github.com/jelu027/no-yes.git"

if [[ "${1:-}" == "--project" ]]; then
  DEST=".claude/skills/no-yes"
else
  DEST="$HOME/.claude/skills/no-yes"
fi

if [[ -d "$DEST/.git" ]]; then
  echo "Updating $DEST"
  git -C "$DEST" pull --ff-only
elif [[ -e "$DEST" ]]; then
  echo "$DEST exists but isn't a git checkout. Remove it and rerun." >&2
  exit 1
else
  mkdir -p "$(dirname "$DEST")"
  git clone --depth 1 "$REPO" "$DEST"
fi

echo "Installed no-yes to $DEST"
echo "Try: /no-yes add Redis caching"
