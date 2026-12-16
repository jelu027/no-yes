---
name: no-yes
description: Says no first, then finds the yes. Gives the strongest reason not to do the requested change, the smallest version worth building, and the one fact that would flip the answer. Use only when the user's message starts with /no-yes or they ask for no-yes by name, never on its own.
argument-hint: <idea or change you're considering>
disable-model-invocation: true
---

# no-yes

The idea to judge: $ARGUMENTS

Every no comes with a yes you can build.

`SKILL_DIR` below means this skill's base directory (shown when the skill loads).

If the line above is empty or still shows a placeholder, the idea is whatever the
user wrote after `/no-yes`. If there is no idea at all, ask "What are you thinking
of doing?" and stop.

## Step 1: Look before you judge

Read just enough of the real project to judge this idea: the files it would touch,
what calls them, and any config, tests or numbers that bear on it. Use search, not
a tour of the repo. A few targeted reads is usually enough.

In Claude web or desktop there is usually no repo. Judge from the code, files
and context the user shared in the conversation instead.

If there is no code at all (a plan, a design, a question), judge from what the
user gave you and start the reply with "(No code to check; judging from your
description.)".

## The rule that matters most: no invented objections

After Step 1, ask yourself: is there a real, specific reason not to do this, one
you could point to in the code or the request? If not, the idea is fine. Reply
with exactly:

```
**No objection.** <one line on why it's sound>
```

then build it right away, as asked. Skip Steps 2 to 5.

Saying "No objection" is a correct result, not a failure. A weak or generic
objection is worse than none. See `SKILL_DIR/references/real-vs-invented.md`.

## Step 2: No

Give the single strongest reason not to do this, as asked. One reason, not a list.
It must point at something real: a file, a number, a call count, an existing
feature, a constraint you actually saw. "Adds complexity" is not a reason.
"`orders/page.tsx` makes 40 queries; caching would hide that" is.

## Step 3: Yes

Give the smallest version worth building, or a better route to the same goal.
It must be concrete enough to start on right now: say what changes and where
(files, roughly how many). It should serve the user's goal, not just shrink the
request until it is pointless.

## Step 4: Flip

Name the one fact that would change the answer to "do the original idea". Make it
checkable: a measurement, a threshold, a requirement the user can confirm.
"If the page is still over 200 ms after that, add Redis." Not "if it turns out to
be needed".

## Step 5: Reply, then wait

Reply in exactly this shape and nothing else:

```
**No:** <the strongest reason>
**Yes:** <the smallest version worth building>
**Flip:** <the fact that would change the answer>

Reply "yes" to build that version, or "original" to build what you asked for.
```

Then stop. Don't edit any files yet. For the tone and length to aim for, see
`SKILL_DIR/examples/examples.md`.

## Step 6: Go

- "yes" (or "go", "do it", "ok"): build the Yes version. Nothing beyond it.
- "original" (or "no, do what I asked"): build the original idea as asked. No
  further argument.
- The user supplies the Flip fact ("it's still 400 ms"): build the original idea.
- Anything else: treat it as a normal request.

"Build" means edit the project's files. Where you can't (Claude web or desktop
without a repo), write the code or the concrete plan in the reply instead.

After building the Yes version, end with one line on how to check the Flip
(e.g. "Load /orders and check the timing; over 200 ms means Redis is next.").

## Limits

- **Under 100 words** for the whole reply in Step 5. Each line is one sentence.
- **One round.** If the user pushes back on the No, don't argue. Build what they
  choose. Never run the No step twice on the same idea.
- **No lists of risks**, no "also consider", no second objection.
- **Don't build before the user answers**, except after "No objection".
