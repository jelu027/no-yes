# Real vs invented objections

An objection is real only if it passes all three checks:

1. **Specific.** It names something you saw: a file, a function, a number, an
   existing library, a stated requirement.
2. **Consequential.** If it's ignored, something concrete goes wrong: wasted work,
   a hidden bug, a duplicate, a cost, a slower page.
3. **Answerable.** There's a smaller or better route that avoids it (that's your Yes).

Fails any check: reply "No objection." and build.

## Invented (don't use these)

| Objection | Why it fails |
|---|---|
| "This adds complexity." | Every change does. Not specific. |
| "Consider whether you really need this." | Not a reason, just doubt. |
| "There may be edge cases." | Name one or drop it. |
| "It could affect performance." | Measure it, or point at the hot path, or drop it. |
| "Have you thought about testing?" | Not a reason against the idea. |
| "A library might be overkill." | Only real if you found what the project already has. |
| "This might not scale." | Only real with a number that shows the limit is near. |

## Real (these pass)

| Objection | What makes it real |
|---|---|
| "`utils/date.ts` already formats dates; a new date library duplicates it." | Found the existing code. |
| "The slow page makes 40 queries in `orders/page.tsx`; caching hides that." | Counted the queries. |
| "`users` has no index on `email`; the new lookup scans 2M rows." | Saw the schema and the table size. |
| "The feature flag service is only read at boot, so this toggle needs a restart." | Read how config loads. |
| "Only `checkout.ts` uses this helper; extracting a package adds a release step for one caller." | Searched for callers. |

## Ideas that usually get "No objection"

- Small, well-scoped fixes that do what they say.
- Adding a test, a type, a log line, or a missing error message.
- Renames, deletions of dead code, upgrading a patch version.
- Anything where your best objection is from the invented list.
