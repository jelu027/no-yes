<p align="center">
  <img src="assets/logo.svg" alt="no-yes: Says no first. Then finds the yes." width="720">
</p>

<p align="center">
  <a href="https://github.com/jelu027/no-yes/actions/workflows/check.yml"><img src="https://github.com/jelu027/no-yes/actions/workflows/check.yml/badge.svg" alt="check"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT"></a>
  <a href="skills/no-yes/SKILL.md"><img src="https://img.shields.io/badge/Claude%20Code-skill-d97757" alt="Claude Code skill"></a>
  <a href="skills/no-yes/SKILL.md"><img src="https://img.shields.io/badge/reply-%3C%20100%20words-7ee787" alt="Reply under 100 words"></a>
  <a href="https://github.com/jelu027/no-yes/stargazers"><img src="https://img.shields.io/github/stars/jelu027/no-yes?style=flat&color=f2cc60" alt="GitHub stars"></a>
</p>

<p align="center">
  <b>Every no comes with a yes you can build.</b>
</p>

Ask Claude Code to add Redis and it adds Redis. Sometimes that's right. Sometimes the page is slow because it makes 40 queries, and a cache just hides the problem.

no-yes is a Claude Code skill that checks your actual code first. It gives you the one reason not to, a smaller version you can build right now, and the fact that would change its mind. Then it waits for you.

<p align="center">
  <img src="assets/demo.svg" alt="/no-yes add Redis caching. No: the slow page makes 40 queries. Yes: combine them into 2 queries. Flip: if it's still over 200 ms, add Redis." width="820">
</p>

## Install

### Claude Code (terminal, IDE, desktop app's Code tab)

Inside Claude Code:

```
/plugin install no-yes --marketplace jelu027/no-yes
```

On Claude Code older than 2.1.275, use two steps:

```
/plugin marketplace add jelu027/no-yes
/plugin install no-yes@no-yes
```

Get updates with `/plugin marketplace update no-yes`.

<details>
<summary>Without the plugin system</summary>

```bash
curl -fsSL https://raw.githubusercontent.com/jelu027/no-yes/main/install.sh | bash
```

That copies the skill to `~/.claude/skills/no-yes`. Add `-s -- --project` after `bash` to install it into `./.claude/skills` for one repo only. Run it again to update.

</details>

### Claude web and desktop app

1. Download `no-yes.zip` from the [latest release](https://github.com/jelu027/no-yes/releases/latest).
2. In Claude, open **Settings**, find **Skills**, and upload the zip. Skills need code execution turned on.
3. In any chat, type `/no-yes` and your idea. Paste or attach the code it should judge, since there's no repo to read.

The zip is built by CI from this repo. To build it yourself: `python scripts/package.py` writes `dist/no-yes.zip`.

## Use

Type `/no-yes` and the idea:

```
/no-yes add moment.js for the dashboard dates
/no-yes split notifications into its own service
/no-yes rewrite the API in Go
```

Then answer:

| you reply | it does |
|---|---|
| `yes` | builds the small version, then tells you how to check the Flip |
| `original` | builds what you first asked for, no more argument |
| the Flip fact, e.g. `still 400 ms` | builds what you first asked for |

It only runs when you type `/no-yes`. Automatic pushback on every small task would get annoying fast.

## How it works

<p align="center">
  <img src="assets/how-it-works.svg" alt="Look, No, Yes, Flip, Go. If the idea is fine: No objection, then build." width="900">
</p>

| step | what happens |
|---|---|
| **look** | reads the files the idea would touch, not the whole repo |
| **no** | the single strongest reason not to, pointing at a real file, number or constraint |
| **yes** | the smallest version worth building, or a better route to the same goal |
| **flip** | the one checkable fact that would change the answer |
| **go** | waits for your reply, then builds |

## Examples

| you type | No | Yes | Flip |
|---|---|---|---|
| `add moment.js for the dashboard dates` | `utils/date.ts` already does this with `Intl`, in 14 places | add a `relativeTime()` helper, ~15 lines | you need other time zones |
| `rewrite the API in Go` | 70 of the 80 ms p95 is one `search` query | add the missing index, one migration | CPU stays over 70% after that |
| `split notifications into its own service` | 300 lines, 2 callers, 1 developer | move it behind one `send()` in `src/notifications/` | another team needs to ship it separately |
| `add a test for parseInvoice's empty-file case` | **No objection.** It writes the test right away. | | |

Full replies in [examples.md](skills/no-yes/examples/examples.md).

## Rules, not vibes

- **No invented objections.** If the idea is good, it says "No objection." and starts building. A weak objection is worse than none. The bar is in [real-vs-invented.md](skills/no-yes/references/real-vs-invented.md).
- **One reason.** Not a list of risks, no "also consider".
- **One round.** No debate. Push back and it builds what you choose.
- **Under 100 words.** Each line is one sentence.
- **Only on `/no-yes`.** It never runs by itself.

## How it differs

Skills like devil-advocate, sycophancy-challenger and go-no-go push back too, but from their descriptions they mostly stop at criticism or a verdict. no-yes points at your real code, hands you a smaller version, and builds it when you say yes.

## Tests

```bash
bash tests/check.sh
```

Checks that the skill is manual-only, that every file it references exists, and that every example reply has No, Yes and Flip and stays under 100 words. CI runs it on every push.

## Contributing

PRs welcome, especially new examples of real (and invented) objections. Keep the skill's own rule: short, and no fake criticism.

## License

[MIT](LICENSE)
