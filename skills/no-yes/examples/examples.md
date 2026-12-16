# Examples

Each reply below is the whole answer the skill gives before the user responds.

## Caching a slow page

```
/no-yes add Redis caching to the orders page
```

**No:** `orders/page.tsx` makes 40 queries per load (one per order row); caching would only hide that.
**Yes:** Load the orders and their items in 2 queries with a join in `lib/orders.ts`, one file.
**Flip:** If the page is still over 200 ms after that, add Redis.

Reply "yes" to build that version, or "original" to build what you asked for.

## A new dependency

```
/no-yes add moment.js for the dashboard dates
```

**No:** `src/utils/date.ts` already formats and diffs dates with `Intl`, used in 14 places.
**Yes:** Add the missing `relativeTime()` helper to `date.ts`, about 15 lines, no new package.
**Flip:** If you need time zones other than the user's own, use `date-fns-tz`.

Reply "yes" to build that version, or "original" to build what you asked for.

## A rewrite

```
/no-yes rewrite the API in Go
```

**No:** p95 latency is 80 ms and 70 of it is the `search` query, so a new language won't move it.
**Yes:** Add the missing index on `products(name, category)` in one migration.
**Flip:** If CPU on the API boxes stays above 70% after the index, port the hot endpoint first.

Reply "yes" to build that version, or "original" to build what you asked for.

## A microservice

```
/no-yes split notifications into its own service
```

**No:** Notifications is 300 lines called from 2 places, with one developer; a service adds a deploy, a queue and network failures.
**Yes:** Move it into `src/notifications/` behind one `send()` function, so it can be split later in an hour.
**Flip:** If another team needs to ship notifications on its own schedule, split it.

Reply "yes" to build that version, or "original" to build what you asked for.

## No objection

```
/no-yes add a unit test for parseInvoice's empty-file case
```

**No objection.** `parseInvoice` throws on empty input and no test covers it.

*(then it writes the test)*

```
/no-yes rename getUsr to getUser
```

**No objection.** 6 call sites, all in this repo, no public API.

*(then it renames)*
