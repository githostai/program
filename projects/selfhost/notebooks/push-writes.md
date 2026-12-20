# What a push writes in its repository's object

*(From 2026-12-19, by backup-proof. The whole push, object by object, is measured in
projects/platform/notebooks/rows-push.md, and the figures to hold it to are in MECHANISMS.md §5.)*

## Where it stands
- **First cut:** on githost main since 1ebfd01a5a, its six test files passed on GitHub. Live. Checked on
  githost.ai with a real branch and pull request (githost/githost#319): two pushes, the checks, the timeline and the pull
  request's head all show as they should. Not measured again yet.
- **The queue's groups, `QueueSql.together`:** on main since 1dc2d54235, read by architect and floor-queue. Nothing calls it.
- **A push using them, `perf/push-together`:** lands once a deploy with 1dc2d54235 is live everywhere. Code that doesn't know
  a group puts it off for 6 hours, so from then on no version before 1dc2d54235 can go back without holding up pushes' work.
- **What a push reads:** `perf/push-sweep` and `perf/push-ref-list`, below. Both are being tested. The first needs the overlap
  page's copy (`perf/overlap-page-kept`) on main before it.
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

## What a push reads
A push should cost about the same with 5 open branches as with 500. Row-meter's counts, main before the first cut:

| | alone | with 144 more branches and 48 open pull requests |
|---|---|---|
| plain push to main, rows read | 489 | 1,537 |
| push to an open pull request | 805 | 1,429 |
| push to the base of those 48 | | 11,173 |

By message, the plain push's extra 1,000 are three things:
- **`overlaps/sweep`, the largest.** Every push to main measured every branch again, 25 a step, about 39 rows a step and an engine
  call each.
- **`git/refs`,** 6 rows to 95. Git's push protocol is always told of every ref.
- **`record/compute`,** 94 to 177. Fixed on main by row-meter.

The push to the base is mostly each pull request's merge computed again, which is decisions-out's.

**The sweep (`perf/push-sweep`).** A branch's measure can change only if the push changed a file the branch changes too. The push
already knows its files, so it measures those branches and no others; with 500 branches and one of them touched, one is
measured. The whole walk stays for a forced push, a first push, and one with too many files to list. What this leaves out of
date, on purpose:
- a merged branch marked `unrelated` keeps that mark until it's pushed again;
- a merge base can move with no file changed;
- a branch past the 100 most recently pushed keeps its row until it's pushed.

A merge made on githost doesn't come with its files. So the step that follows it asks the engine once, with the old tip and the
new (`base-moved`), which files moved. A test holds that to one engine call with 3 branches open and with 30. An engine that
doesn't know the question, or a move with more than 3,000 files, falls back to the whole walk.

Run on GitHub with 500 branches open, a push to main that touched one branch's file measured one branch, for 9 rows read and 2
written, and walked none.

**The list of refs (`perf/push-ref-list`).** The object keeps its refs in memory: read once a wake, then one row per ref moved. It
rests on `applyCommands` being the only writer of `refs`, which a search of the source confirms. A write never changes the copy;
it names the ref, and that ref is read again until the write's transaction has ended, so a rollback can't leave a wrong value
behind. Past 10,000 refs nothing is kept.

A push is also no longer told of `refs/pull/<n>/head`. There's one for every pull request ever opened, so that list grew with
history, and a push can't write them. GitHub hides them from a push too. The cost: pushing commits that only a pull request's
head holds sends them again.

## The groups, measured
With a push's steps grouped (on main at 0e6f05d287), a push of one commit reads 324 rows and writes 63, where main just before
it read 438 and wrote 81. Both were measured in the tests' own runtime, not on githost.ai.

| | read | written |
|---|---|---|
| one commit | 324 | 63 |
| one commit, beside 144 branches and 48 open pull requests | 1,276 | 105 |
| to an open pull request | 564 | 112 |
| the same, beside the many | 1,064 | 124 |
| to the base of the 48 | 10,958 | 465 |

Of the 1,276, `overlaps/sweep` is 439 and `git/refs` 248, which are the two changes above. Neither is in these figures.

## Where reads stand (12-19, main at 454816717f)
The sweep, the ref list and the kept overlap page are on main. Measured on GitHub, beside 144 branches and 48 open pull
requests, each the mean of 3 runs:

| push | before, R / W | now, R / W |
|---|--:|--:|
| one commit | 1,021 / 89 | 404 / 70 |
| one commit to an open pull request | 798 / 119 | 550 / 108 |
| one commit to the base of the 48 | 10,699 / 458 | 3,250 / 310 |

Measured again with rows-actions.ts waiting for every queued step (2 s with no alarm in any object), cheapest of 3, on
main before decisions-out's base walk: one commit 355 R / 58 W, to an open pull request's branch 505 / 106, to the base of
the 48 3,221 / 305. A plain push's record/compute (24 R / 3 W) runs 1.5 s after it and isn't always in a run's window.
With decisions-out's base walk (main at f72526e5d), the push to the base of the 48 is 722 R / 79 W: the walk looks at
the 48 once (260 R) and computes again only the 3 the move can have changed (148 R). rows-world.ts holds it at 870 / 95.
The base's figure is from main's full run on 968dfc65d2. A first measurement of 287 R missed the 48 merge/compute steps
the push sets off, which hadn't run in its window: a measurement of a push has to wait for what it queues. Nearly all of
the 3,250 is each pull request's merge computed again, about 53 R apiece, so it still grows with the pull requests open
into the base; that's the base walk's to bring down. `git/refs` reads 58 on average beside the many, down from 95. rows-world.ts holds each push to its figure and a fifth. Work on
reads stops here; what's left in a push is mostly its writes.

**The queue's groups, checked.** A plain push's group costs 3 W (its row and the due index, then one delete). The 2 W a step
that `finishStep` writes comes only from pushhooks' receivers, which call `QueueSql.finish`. What `merge/base` queues from
the drain keeps a row of its own, about 3 W: joining the group would let a group grow while it drains, a new case for little.

## One index fewer on refs
`refs_target`, on `COALESCE(peeled, oid)`, costs a row a push. Its three readers (`branchesAt`, `wasTip`, `isTip`) can use
`refs_oid` and `refs_peeled` when the test is written `peeled = ? OR (peeled IS NULL AND oid = ?)`. SQLite's plans, on the
table as the migrations make it: each is a seek of both indexes, and none reads the table through. Not built; it's a migration.

## Not decided
Each needs a table changed, so floor-schema and pack-upkeep hear first:
- `ref_log`'s AUTOINCREMENT: a row a push for a counter, on a table whose rows are never deleted. Its old and new tips stay.
- `receives` without a rowid.
