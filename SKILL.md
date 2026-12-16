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
