#!/usr/bin/env bash
# Checks SKILL.md frontmatter and that every example reply follows the rules:
# No/Yes/Flip all present, and under 100 words.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL="$ROOT/skills/no-yes/SKILL.md"
EXAMPLES="$ROOT/skills/no-yes/examples/examples.md"
fail=0

err() { echo "FAIL: $*"; fail=1; }

# Frontmatter
head -1 "$SKILL" | grep -qx -- '---' || err "SKILL.md must start with frontmatter"
grep -q '^name: no-yes$' "$SKILL" || err "SKILL.md name must be no-yes"
grep -q '^description: ' "$SKILL" || err "SKILL.md needs a description"
grep -q '^disable-model-invocation: true$' "$SKILL" || err "skill must be manual-only"

# Files SKILL.md points at must exist
for ref in $(grep -o '`SKILL_DIR/[^`]*`' "$SKILL" | tr -d '`' | sed 's|^SKILL_DIR/||' | sort -u); do
  [[ -f "$(dirname "$SKILL")/$ref" ]] || err "SKILL.md references missing file $ref"
done

# Each example section: a "## " heading, then a reply
section=""; body=""
check_section() {
  [[ -z "$section" ]] && return
  if grep -q '\*\*No objection\.\*\*' <<<"$body"; then
    return
  fi
  for label in No Yes Flip; do
    grep -q "^\*\*$label:\*\*" <<<"$body" || err "'$section' is missing **$label:**"
  done
  words=$(grep -E '^\*\*(No|Yes|Flip):\*\*|^Reply "yes"' <<<"$body" | wc -w)
  (( words < 100 )) || err "'$section' reply is $words words (limit 100)"
}
while IFS= read -r line; do
  if [[ "$line" == "## "* ]]; then
    check_section
    section="${line#\#\# }"; body=""
  else
    body+="$line"$'\n'
  fi
done < "$EXAMPLES"
check_section

if (( fail )); then exit 1; fi
echo "OK"
