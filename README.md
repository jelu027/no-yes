# no-yes

<p>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT"></a>
  <a href="SKILL.md"><img src="https://img.shields.io/badge/Claude%20Code-skill-d97757" alt="Claude Code skill"></a>
</p>

Claude says no first, then finds the yes.

Ask Claude Code to add Redis and it adds Redis. Sometimes that's right. Sometimes the page is slow because it makes 40 queries, and a cache just hides it. no-yes is a Claude Code skill that checks your actual code, gives you the one reason not to, and hands you a smaller version you can build right now.

```
/no-yes add Redis caching
```

```
No:   the slow page makes 40 queries, and caching would only hide that.
Yes:  combine them into 2 queries, in one file.
Flip: if it's still over 200 ms after that, add Redis.

Reply "yes" to build that version, or "original" to build what you asked for.
```

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/jelu027/no-yes/main/install.sh | bash
```

That installs it for all your projects (`~/.claude/skills/no-yes`). For one repo only, run this from the repo root:

```bash
curl -fsSL https://raw.githubusercontent.com/jelu027/no-yes/main/install.sh | bash -s -- --project
```

Running it again updates it. Or clone the repo into either folder yourself.

## Use

It runs only when you type `/no-yes`. Automatic pushback on every small task would get annoying fast.

```
/no-yes add moment.js for the dashboard dates
/no-yes split notifications into its own service
/no-yes rewrite the API in Go
```

Then answer:

| you reply | it does |
|---|---|
| `yes` | builds the small version |
| `original` | builds what you first asked for, no more argument |
| the Flip fact (`still 400 ms`) | builds what you first asked for |

More in [examples/examples.md](examples/examples.md).

## How it works

| step | what happens |
|---|---|
| look | reads the files the idea would touch, not the whole repo |
| no | the single strongest reason not to, pointing at real code or numbers |
| yes | the smallest version worth building, or a better route to the same goal |
| flip | the one checkable fact that would change the answer |
| go | waits for your reply, then builds |

## Rules

- **No invented objections.** If the idea is good, it says "No objection." and starts building. A weak objection is worse than none. The bar is in [references/real-vs-invented.md](references/real-vs-invented.md).
- **One round.** No debate. Push back and it builds what you choose.
- **Under 100 words.**
- **Only on `/no-yes`.**

## How it differs

Skills like sycophancy-challenger, go-no-go and devil-advocate push back too, but they mostly stop at criticism or a verdict. no-yes makes sure every no comes with a yes you can build, and it builds it when you say so.

## Tests

```bash
bash tests/check.sh
```

Checks the skill is manual-only and that every example reply has No, Yes and Flip and stays under 100 words.

## License

MIT
