# What a push writes when it's delivered

Rows written by the Tenant's and the Inbox's `POST /replication/deliver`, and by the copy of an agent's
activity on its way to its home. Written by hooks-overlap. The design's figures are in MECHANISMS.md §5, "What a push writes, row by
row"; the measured ones are in project/platform's `projects/platform/notebooks/rows-push.md`.

## Where it stands (2026-12-19)

Written on githost's branch `perf/tenant-deliver-rows`, not on main. Read and approved by hooks-lead, once its
checks pass. The change's check and the measured push are in GitHub's line. **Every "after" below is a
count from the code until that run answers.**

## Before, measured by row-meter on main 6b924a2e40d (mean of 3 pushes)

| Use | Plain push | With an open pull request |
|---|--:|--:|
| Tenant `POST /replication/deliver` | 19 | 64 |
| Tenant `POST /views/receive` | 7 | 13 |
| Tenant alarm | 6 | 7 |
| Inbox `POST /replication/deliver` | not reached | 14 |

Measured there with `ACTIONS='git push' ROWS_DETAIL=1 node tests/system/rows-actions.ts`, on feat/rows-every-suite.

## What changed, and why each is safe

- **Written only where it differs:** a pull request's `reviews` row, `reviews_fts`, `review_people` and
  `review_verdicts`, and an Inbox's `involved` row and `involved_fts`. SQLite writes an index again for every column an
  UPDATE names, changed or not, so the UPDATE names only the columns that differ.
- **`actor_feed`, 6 to 3:** keyed (account_id, at, tenant_id, seq) without a rowid, the order it's read in. The kind
  and repository indexes stay: the timeline, the people page and the stop page read by them. The index by
  time alone went; retention steps from account to account instead.
- **`views_out` and `views_cursor`:** what's acked is deleted, so what's there is what's left to send, and the queue
  joins a message to one like it waiting. `acked` and `due_at` said the same things again.
- **`feed_events`, 4 to 3:** AUTOINCREMENT writes a counter row on every insert. The next seq is now the higher of
  the newest held and `feed_window.high_seq`, which the two deletes that can take the newest event write first.
- **`latest`, 1 to 0:** only replay reads it, against a refused event sent earlier, so it's written only when one is kept.
- **Search facts:** the `queued` mark repeated the queue. A private repository's push marks nothing: the store
  holds nothing of it that a push changes, and going public is an event of its own.
- **`seen`, 3 to 2,** and no `involved_author` index: nothing reads items by author.

## Worth knowing

- **A DELETE whose key is a row value IN (subquery) scanned the whole table** (`EXPLAIN QUERY PLAN`, node:sqlite).
  Read the keys first, then delete each account's range.
- **The rebuilds were tried on made-up rows,** 100,000 in each feed table with about 430 bytes of payload: every row kept,
  0.7 s for `feed_events` and 2.1 s for `actor_feed`, on a machine at load 90. How many rows githost.ai's largest
  Tenant holds is unknown: live-ops can't read a Tenant's storage, and a backup has none of its tables.

## Left

- **The two owner indexes on `repos`, 2 rows a push.** They repeat the Tenant's own orders if an agent can't own a repository.
  docs/api/accounts.md says agents own none. Still to show: that none on githost.ai does, and that a transfer can't give
  one to an agent. Without them, a list for any other owner must not walk the Tenant's order.
- **Two feed entries for one push to a pull request** (the push, and the pull request's update): MECHANISMS.md
  allows one. Dropping one changes what activity pages show, so it needs product-head.
- **`slots/settle`, 14 rows when someone is told.** A push doesn't reach it. It waits for delivery's
  `an-idle-listen-writes-nothing` to land. delivery's notebook has two candidates under "Next": the lease written per slot,
  and one wake judgment for each class of cause.
