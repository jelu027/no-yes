#!/usr/bin/env bash
# Installs the no-yes skill into ~/.claude/skills (default) or ./.claude/skills (--project).
# Prefer /plugin install no-yes --marketplace jelu027/no-yes inside Claude Code.
set -euo pipefail

REPO="https://github.com/jelu027/no-yes.git"

if [[ "${1:-}" == "--project" ]]; then
  DEST=".claude/skills/no-yes"
else
  DEST="$HOME/.claude/skills/no-yes"
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone --quiet --depth 1 "$REPO" "$TMP/no-yes"

rm -rf "$DEST"
mkdir -p "$(dirname "$DEST")"
cp -R "$TMP/no-yes/skills/no-yes" "$DEST"

echo "Installed no-yes to $DEST"
echo "Try: /no-yes add Redis caching"
