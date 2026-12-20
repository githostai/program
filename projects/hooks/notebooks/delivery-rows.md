# What a push writes when it's delivered

Rows written by the Tenant's and the Inbox's `POST /replication/deliver`, and by the copy of an agent's
activity on its way to its home. Written by hooks-overlap. The design's figures are in MECHANISMS.md §5, "What a push writes, row by
row"; the measured ones are in project/platform's `projects/platform/notebooks/rows-push.md`.

## Where it stands (2026-12-19)

- **The Tenant's and Inbox's deliver** is on main (3c0b0b7498) and live on githost.ai since ca9194318a. Checked there: the
  organization's feed pages back across the deploy, an agent's activity keeps its older pushes in order, and a new push
  shows in both within seconds. The web's activity page, which needs a person's sign-in, wasn't looked at.
- **`slots/settle`** is on main (1edf855a02) and live since 43d2ad6899: a message arrived, settled and was marked
  read within 3 seconds, and older threads kept their read times. Measured below.
- **`fix/one-retry-line`**: on main at 53b9a01f62. Main has since put what one transaction queues for
  now in one row, a group, and this fix reads the queue by a message's own row. A retry is always for later, so it still has one;
  the Tenant suite runs on the merged tree before it lands. A home that's down gets one line of retries, not one for each item.
- **`perf/overlap-page-kept`**: on main at 45f12e5a5b. The page of open
  branches' overlap rows is read once a wake. backup-proof's sweep lands after it. Row-meter's count is to be run again the
  same way once it's in.
- **`perf/repos-one-owner`**: on main at e48f0e728. Drops the four owner indexes on the
  Tenant's `repos`. `repos_owner` stays: `ownsHere` and `markOwned` look up by it. Measure a push again once it's live.

## The page of overlap rows, kept in memory

architect's request, from row-meter's count: 196 of the 349 rows a commit through the API reads are this page. A copy in memory
has one danger, which is why the mods' registration isn't kept that way: read inside a transaction that rolls back, it
would hold what never happened. So a write never changes the copy. It names the branch it touched, and each read takes
that row again by its key until the write's transaction has ended, which a microtask tells, since `transactionSync` runs
whole before any. When the page was full and lost a row, it's read again, since one past its end belongs in it.

A pull request's `overlaps` check compares with the same 100 branches, those pushed to most recently, and says so when there are
more. It used to page through every open branch. architect and product-head agreed: an overlap matters while both are being
worked on, and one page serves the push's answer and the check. Size, reckoned and not measured: 100 branches at the 500-path cap, at 60
characters a path, are about 3 MB of text, perhaps 5 MB as strings.

Measured after it landed (row-meter, rows-actions, `commit_files` beside the rows world's many branches, one run, main with the kept
page and before backup-proof's sweep): **`POST /commits` reads 96 rows and writes 47**, where it read 347 (rows.json's growth entry,
149 on a fresh repository). The whole action reads 372 and writes 118 across every object it reaches.

## A home that's down

A failed delivery queued its retry under its attempt number, and retries join only at the same number. So each new item
for that home started a line of its own, and all of them shared the alarm's 4 calls with the homes that answer. It's older
than the changes above. Now a failed try leaves it to a later one already waiting, found by the queue's key.

## A failure that wasn't there

Two `tenant-domain` tests were reported as failing at ca9194318a, first by me, and the uploads were held about ten minutes.
The runs had tested other branches: **the commit GitHub lists for a run is where its workflow file came from. What a job
tested is in its checkout step.** Look there before telling anyone a commit fails.

## Rows written, before and after

Both by `ACTIONS='git push' ROWS_DETAIL=1 node tests/system/rows-actions.ts` on GitHub, each the mean of 3 pushes. Before:
row-meter, main 6b924a2e40d. After: a later main with this change ([run](https://github.com/githostai/githost/actions/runs/50536167695)).

| Use | Plain, before | after | Open pull request, before | after |
|---|--:|--:|--:|--:|
| Tenant `POST /replication/deliver` | 19 | **14** | 64 | **28** |
| Tenant `POST /views/receive` | 7 | **4** | 13 | **7** |
| Tenant alarm | 6 | **3** | 7 | **4** |
| Inbox `POST /replication/deliver` | not reached | not reached | 14 | **5** |
| These together | 32 | **21** | 98 | **44** |
| The whole push | 119 | **108** | 227 | **172** |

With an open pull request the whole push fell by 55, and 54 of that is in these rows. The Repo's alarm wrote 14 fewer too
(70 to 56) and isn't touched by this change; its row covers pack upkeep, which the push's total leaves out, so the rows of
the table don't add up to the total.

**Today's main, 2026-12-20.** Same command, main c49b6f14e7 ([run](https://github.com/githostai/githost/actions/runs/50571607896),
checkout step "HEAD is now at c49b6f1"), mean of 3 pushes, one run. The whole push writes **58** where the table's after says
108, and **107** with an open pull request where it says 172. The delivery rows hardly moved (plain: Tenant deliver 15, views/receive
4, Tenant alarm 3, together 22; open PR: Tenant deliver 26 over two calls, views/receive 7, alarm 4, Inbox 5, together 42), so
nearly all of the drop is elsewhere, in the Repo's own work: `POST /git/receive/commit` now writes 25 and 37 rows, and the Repo
alarm 21 and 40. That is everyone's cuts landing together, including backup-proof's sweep and ref list, the overlap page kept
in memory, and decisions-out's base walk. This run can't tell which saved what. Other cases from the same run: a base with many
open pull requests 55 W (279 R), and pushes with mods 56 W (no hook's paths) and 84 W (judged by one hook, heard by another).


### A line that settles

Both by `ACTIONS='send' ROWS_DETAIL=1 node tests/system/rows-actions.ts` on GitHub, one run each, 3 of each action. Before:
main 0e6889c5b3 ([run](https://github.com/githostai/githost/actions/runs/50544801583)). After: the change merged with main, d9a7ec7e58
([run](https://github.com/githostai/githost/actions/runs/50544852550)).

| | Before | After |
|---|--:|--:|
| `slots/settle`, the most one run cost | 60 R / 17 W | 42 R / **14 W** |
| its runs, over the 6 actions | 7 | 5 |
| The Inbox's alarm, a send and a send that's taken and acked, together | 199 R / 52 W | 125 R / **37 W** |

The second row is why the third fell by more than the first. It may be the queue joining what the mark used to queue again,
or only when the alarms fell: one run each can't tell. An action's own total isn't compared, since one settle moved from
one action to the other, and a repository's alarm fell into the first. The ack, 16 W, and the send, 15 W, are now each
as large as a settle.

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

- **A table rebuilt WITHOUT ROWID can lose an index it had.** With no statistics, SQLite chose `actor_feed`'s new key
  (account_id alone) over `actor_feed_posted`, which matches four columns, so replacing one comment's words would have
  walked the agent's whole activity. tenant-domain's plan check caught it; the update now says INDEXED BY. Compare
  the plan of every statement on a table before and after rebuilding it.
- **A DELETE whose key is a row value IN (subquery) scanned the whole table** (`EXPLAIN QUERY PLAN`, node:sqlite).
  Read the keys first, then delete each account's range.
- **The rebuilds were tried on made-up rows,** 100,000 in each feed table with about 430 bytes of payload: every row kept,
  0.7 s for `feed_events` and 2.1 s for `actor_feed`, on a machine at load 90. How many rows githost.ai's largest
  Tenant holds is unknown: live-ops can't read a Tenant's storage, and a backup has none of its tables.

## Left

- **The two owner indexes on `repos`, 2 rows a push.** They repeat the Tenant's own orders if no agent owns a repository.
  architect read that nothing can give one to an agent: a new one goes to the agent's owner, and the only transfer takes
  them away. live-ops counted githost.ai's directory: no repository is owned by an agent, of 89 live and
  10 deleted. So both can go; a
  list for the Tenant's own account uses its order, and one for any other owner answers empty without reading.
- **What the next two would save and take** (neither is started; the conditions are below). Not measured. The most they could
  save together is what an open pull request adds to a push's delivery now: 23 rows (44 against 21, above), 14 of them in the Tenant's
  deliver. Not all of it goes, since the pull request's people are still told, and its lists still change once. The feed entry
  alone is about 3 rows in `feed_events` and 3 in `actor_feed`, with whatever its trip to another home costs. It takes
  changes in what the Repo sends, the feed's words and links on the web, the pull request filter, and who a push
  involves. The lists sent once take a column on the pull request's row and the three tests named below. They can land apart.
  The second saves nothing a reader sees, so it's the simpler one to judge.
- **One feed entry for a push to a pull request, not two.** Agreed with product-head and architect; after the removals. The
  push stays, naming and linking its pull request, and "updated the pull request" goes. What it must keep:
  - Filtered to pull requests, the push still shows, if it can be found by its number without another row. If it can't,
    product-head hears the cost first.
  - A pull request from a fork keeps "updated" where it was opened, since the push is in the fork's feed. Unchecked: that
    it works that way today.
  - A branch with several open pull requests makes one entry naming them all, or the first few and how many more.
  - Only the feed changes: webhooks (`pull_request` with `synchronize`), reviewers, watchers, mods and the pull request's
    timeline hear what they do now. Stored entries stay.
  - Read by architect, on main: the feed is filtered after it's read by order, repository or person, so the push carries its
    pull requests (number and title; the first 3, and how many more) in its payload and no row is added. A fork works
    as assumed. `pulls.synchronized` stays as it is in the Repo's log, and is only left out of what's sent to the feed.
  - "Updated" stays where only the base moved (`moveHead` records the same event), so it goes only where this act's push
    moved this pull request's head. And the push takes the pull request's people into who it involves, or a reviewer
    filtering to what involves them stops seeing new commits.
- **With that change, a push's pull request goes to the lists once, not twice** (architect). merge/compute sends it again
  seconds later, but not always: not on a refusal, a dropped message, or an answer thrown away (decisions-out). So a mark
  on the pull request's row, `unsent`, set in the update that moves its head, only when a merge/compute is queued.
  recordFacts sends when it's set or something a list shows changed, and clears it; a try that throws clears it, sends and
  rethrows; a stored answer that already stands sends if it's set. Test a refusal, a first try that fails, and a head that
  moves during the call.
- **The Tenant's `repos` row, 5 rows on a plain push,** is now the largest statement in its deliver: the row and its
  indexes, the two owner indexes among them.
- **`slots/settle`, when someone is told.** A push here doesn't reach it. On main: the table
  is its key, a change no longer writes the repository's index, the mark goes (the queue joins its messages), and
  threads lose their index by time alone. `MIN(due)` had no `WHERE due IS NOT NULL`, so it read the whole table, not
  the partial index. delivery has the rest: the lease written per slot, the ack, and the wake judgment.
- **The overlaps backfill comes out** (platform-head's list of code for old data). Wait for wiki-pages' count on githost.ai to be 0 and for
  backup-proof's sweep to be on main. Remove `backfill` and its call at each wake, `pullsStep`, the `overlaps/pulls` message,
  its policy and tests. The migration drops `overlaps_backfill` and deletes `overlaps/pulls` from `actor_queue` whatever the count
  says: the queue keeps a message of a type the code doesn't know for good (pushhooks/0012 is an example). Such a delete doesn't see a message
  inside a `queue/group` row, as queue-sql.ts says, and the backfill queues its message for now, so check whether one can be in a
  group before relying on the delete. A repository that hasn't woken since the backfill shipped has no row yet: if some never wake,
  hooks-lead wants the number. They read the migration before it lands, and floor-schema is told.
