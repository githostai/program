# What a push writes in its repository's object

*(From 2026-12-19, by backup-proof. The whole push, object by object, is measured in
projects/platform/notebooks/rows-push.md, and the figures to hold it to are in MECHANISMS.md §5.)*

## Where it stands
- **First cut:** on githost main since 1ebfd01a5a, its six test files passed on GitHub. Not live or measured yet.
- **The queue's groups, `QueueSql.together`:** on main since 1dc2d54235, read by architect and floor-queue. Nothing calls it.
- **A push using them, `perf/push-together`:** lands once a deploy with 1dc2d54235 is live everywhere. Code that doesn't know
  a group puts it off for 6 hours, so from then on no version before 1dc2d54235 can go back without holding up pushes' work.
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
- **A step can finish in its receiver's transaction** (`QueueSql.finish`), as a message in its own row can. It and the steps
  that ended before it leave the group's row there. The row's key is its payload, so the group remembers each payload it has
  had: a rollback brings an older one back, and the claim has to know it as begun. Each finish rewrites the row, so a step
  that finishes itself may save little over a row of its own: measure `pushhooks/event` before keeping it in the group.
- **A claim reads one row for each group begun** besides its own. Ten pushes waiting together are the case to measure.
- **A retried alarm splits the group first,** so one step that kills its invocation is counted and dropped alone.

**What can run twice.** Today an object that goes away repeats at most the message it was on. With a group, it can repeat
every step that had ended. From reading each receiver a push queues:
- fan-out to the Tenant and Inboxes: numbered, so a repeat is dropped there;
- a hook's reaction: taken once, since its receiver finishes the message with what it did (below), though its code may run
  again;
- webhooks: sent again under the same delivery id, which receivers are told to check;
- usage: the settle names its reservation;
- closing issues: a commit closes or mentions an issue once;
- the rest start from a mark or read the engine, and a repeat costs that read.

## Closing issues
A push to the default branch wrote a row in `issue_closing` and a message naming it, for every push, though most close nothing.
The message now holds the range and who pushed. A row is written only when a step leaves more to do or its read fails.
**Given up:** a second push before the first is read no longer widens its range, so it costs an engine call of its own. The
alarm is due at once, so that should be rare; not measured.

## Reads grow with branches and pull requests
From row-meter, on main before any of this: with 144 more branches and 48 open pull requests, a push to main reads about 1,000
rows more, not yet broken down by message. `git/refs`, which is part of every push, goes from 6 rows to 95. The large case, a
push to a base with 48 open pull requests (11,173 read), is mostly each one's merge computed again, which decisions-out and
architect have.

## Not decided
Each needs a table changed, so floor-schema and pack-upkeep hear first:
- `ref_log`'s AUTOINCREMENT: a row a push for a counter, on a table whose rows are never deleted. Its old and new tips stay.
- `refs` has an index on the object id and one on the peeled id; one index on `COALESCE(peeled, oid)` might serve both readers.
- `receives` without a rowid.
