#!/usr/bin/env python3
"""Builds dist/no-yes.zip for uploading to Claude web or desktop (claude.ai).

The upload only accepts a few frontmatter keys, so the Claude Code-only ones
(argument-hint, disable-model-invocation) are dropped from the packaged SKILL.md.
The zip holds one folder, no-yes/, with SKILL.md, references/ and examples/.
No dependencies beyond the standard library.
"""

import re
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NAME = "no-yes"
INCLUDE = ["SKILL.md", "LICENSE", "references", "examples"]
ALLOWED_KEYS = {"name", "description", "license", "allowed-tools", "metadata", "compatibility"}


def web_skill_md(text):
    match = re.match(r"^---\n(.*?)\n---\n", text, re.DOTALL)
    if not match:
        sys.exit("SKILL.md has no frontmatter")
    lines = match.group(1).splitlines()
    kept = [l for l in lines if l.split(":", 1)[0].strip() in ALLOWED_KEYS]
    return "---\n" + "\n".join(kept) + "\n---\n" + text[match.end():]


def validate(skill_md):
    front = re.match(r"^---\n(.*?)\n---\n", skill_md, re.DOTALL).group(1)
    fields = dict(l.split(":", 1) for l in front.splitlines() if ":" in l and not l.startswith(" "))
    fields = {k.strip(): v.strip() for k, v in fields.items()}
    errors = []
    if set(fields) - ALLOWED_KEYS:
        errors.append(f"unexpected keys: {sorted(set(fields) - ALLOWED_KEYS)}")
    if fields.get("name") != NAME:
        errors.append(f"name must be {NAME}")
    desc = fields.get("description", "")
    if not desc:
        errors.append("missing description")
    if "<" in desc or ">" in desc:
        errors.append("description can't contain < or >")
    if len(desc) > 1024:
        errors.append(f"description is {len(desc)} chars (max 1024)")
    return errors


def main():
    out_dir = ROOT / "dist"
    out_dir.mkdir(exist_ok=True)
    out = out_dir / f"{NAME}.zip"

    skill_md = web_skill_md((ROOT / "SKILL.md").read_text(encoding="utf-8"))
    errors = validate(skill_md)
    if errors:
        sys.exit("Invalid SKILL.md for upload: " + "; ".join(errors))

    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr(f"{NAME}/SKILL.md", skill_md)
        for item in INCLUDE[1:]:
            path = ROOT / item
            files = [path] if path.is_file() else sorted(p for p in path.rglob("*") if p.is_file())
            for f in files:
                z.write(f, f"{NAME}/{f.relative_to(ROOT).as_posix()}")

    with zipfile.ZipFile(out) as z:
        names = z.namelist()
    if sum(n.endswith("SKILL.md") for n in names) != 1:
        sys.exit("zip must contain exactly one SKILL.md")
    print(f"Built {out.relative_to(ROOT).as_posix()}:")
    for n in names:
        print(f"  {n}")


if __name__ == "__main__":
    main()
