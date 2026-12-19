# What a push writes in its repository's object

*(From 2026-12-19, by backup-proof. The whole push, object by object, is measured in
projects/platform/notebooks/rows-push.md, and the figures to hold it to are in MECHANISMS.md §5.)*

## Where it stands
- **First cut, `perf/push-rows` (githost 7a21adbe2d):** its six test files pass on GitHub; not on main yet. It goes in the
  deploy after the one at 1:20 PM Pacific on 12-19. Not measured since it was written.
- **The queue's groups, `perf/queue-together`:** `QueueSql.together`. Nothing calls it. Read by architect and floor-queue.
- **A push using them, `perf/push-together`:** on top of both. It waits until the code that reads groups is live, because
  code that doesn't know a group puts it off for 6 hours, so a rollback past the reader would hold up every push waiting then.
- **To measure:** one push, ten in a row to one branch, and ten with an open pull request, reads as well as writes.

## Where the rows went
Before, on main 6b924a2e40d: 119 written for one push, 227 with an open pull request. The repository's own commit wrote 44
and 62. Two costs explain most of it:
- **Every queued message is a row in and a row out,** about 2 to insert and 1 to delete. A plain push queued about ten.
- **Most of those found nothing to do:** runs recorded in a repository with no workflow file, a walk of open pull requests
  where there are none, a sweep of other branches where there's only one.

## First cut: queue nothing for what isn't there
- **Workflows.** The engine already said whether a pushed commit has workflow files, and the repository dropped the answer.
  With none, no `push` or `pull_request` run is recorded, and the default branch isn't read again for schedules.
  `pull_request_target` is still asked, because it runs the base's files, not the pushed ones.
- **Pull requests and branches.** No walk when no open pull request is into the branch, and no sweep when no other branch has
  open work (at most 4 rows read to tell).
- **The repository's facts** go to its Tenant on the push's own event's row, not a row of their own. So `repo/checks` now
  arrives before `repo/facts`. That's safe: each sets its own columns on a row that's already there.

## The queue's groups
`QueueSql.together(storage, write)` runs a transaction and puts what it queues for now in one row. The drain claims the steps
one at a time, each as if it had a row: its priority, its place in line, its lane, its cost, its retries.

**Why in the queue and not one special message for a push:** nobody has to write a step, and any write can use it.

Decided on the way, and why:
- **One group for all priorities.** A group for each would cost a push about 3 more rows. Instead each claim compares the
  group's next step with the first row of that priority, which costs reads only.
- **What's left in memory is never the only copy.** The first version took a step out of a begun group in memory; a
  transaction that then rolled back lost it (floor-queue found this by reading). Now `delete` and `replace` change only
  waiting groups, whose rows roll back with the transaction. A step in a begun group counts as already running.
- **A retried alarm splits the group first,** so one step that kills its invocation is counted and dropped alone.

**What can run twice.** Today an object that goes away repeats at most the message it was on. With a group, it can repeat
every step that had ended. From reading each receiver a push queues:
- fan-out to the Tenant and Inboxes: numbered, so a repeat is dropped there;
- a hook's reaction: taken once for each event and hook (`push_hook_pushed`), though its code may run again;
- webhooks: sent again under the same delivery id, which receivers are told to check;
- usage: the settle names its reservation;
- closing issues: a commit closes or mentions an issue once;
- the rest start from a mark or read the engine, and a repeat costs that read.

## Closing issues
A push to the default branch wrote a row in `issue_closing` and a message naming it, for every push, though most close nothing.
The message now holds the range and who pushed. A row is written only when a step leaves more to do or its read fails.
**Given up:** a second push before the first is read no longer widens its range, so it costs an engine call of its own. The
alarm is due at once, so that should be rare; not measured.

## Not decided
Each needs a table changed, so floor-schema and pack-upkeep hear first:
- `ref_log`'s AUTOINCREMENT: a row a push for a counter, on a table whose rows are never deleted. Its old and new tips stay.
- `refs` has an index on the object id and one on the peeled id; one index on `COALESCE(peeled, oid)` might serve both readers.
- `receives` without a rowid.
