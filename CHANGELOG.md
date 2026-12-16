# Changelog

## 0.3.0 (2026-12-16)

- Installs as a Claude Code plugin: `/plugin install no-yes --marketplace jelu027/no-yes`.
- The skill moved to `skills/no-yes/`. `install.sh` still works as a fallback.
- `tests/check.sh` checks that the plugin manifests agree.

## 0.2.0 (2026-12-16)

- Works in Claude web and the desktop app: upload `no-yes.zip` from the release.
- `scripts/package.py` builds the zip and checks it against the upload rules.
- CI builds the zip on every push and attaches it to releases on `v*` tags.
- README: banner, demo card, how-it-works diagram, examples table.

## 0.1.0 (2026-12-16)

First release.

- `/no-yes <idea>` replies with No, Yes and Flip in under 100 words, then waits.
- "yes" builds the small version; "original" or the Flip fact builds the original idea.
- "No objection." when there's no real reason to push back, then it builds right away.
- Manual only (`disable-model-invocation: true`).
- `tests/check.sh` checks the frontmatter, referenced files and example replies.
