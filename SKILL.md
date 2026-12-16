---
name: no-yes
description: Says no first, then finds the yes. Gives the strongest reason not to do the requested change, the smallest version worth building, and the one fact that would flip the answer. Runs only when the user types /no-yes.
argument-hint: <idea or change you're considering>
disable-model-invocation: true
---

# no-yes

The idea to judge: $ARGUMENTS

Every no comes with a yes you can build.

If `$ARGUMENTS` is empty, ask "What are you thinking of doing?" and stop.

## Step 1: Look before you judge

Read just enough of the real project to judge this idea: the files it would touch,
what calls them, and any config, tests or numbers that bear on it. Use search, not
a tour of the repo. A few targeted reads is usually enough.

If there is no codebase (a plan, a design, a question), judge from what the user
gave you and say so in one line.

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
