# The migration fold (floor-schema, 2026-12-19)

Every Durable Object aspect's migrations up to one deployed commit become one file that makes today's tables.
Where it stands: rehearsed on cfa28abc0c, on githost's branch `fold/v3`; not landed.

## What was decided, and why

- **One pass, after the last drops are live.** Folding in a column that's about to be dropped would only need another file to
  drop it. The order: last drops deployed, every object woken and counted, a backup, the fold from that deployed commit,
  its deploy, and another backup straight after.
- **A folded file keeps its aspect's highest number** (`reach/0022-tables.sql`). An object that recorded 22 runs nothing. The next
  change is 23. Starting again from 1 would have made every live object think it was done, and then skip real changes.
- **A column or index belongs in its table's file, whichever aspect added it.** 53 aspects existed only to change another's
  table, and they leave the list. Their names, and `decisions`, must not be used again: live objects have them recorded.
- **A trigger stays with the aspect whose table it writes to.** `views` has triggers on reach's tables. They're views' upkeep, and
  that aspect has a file anyway.
  architect agreed, and added the trap: a migration that rebuilds a table (new, copy, drop, rename) drops every trigger on it, other
  aspects' too. A new object has them all, since the aspect that writes them runs later, so proof 1 can't see it; only existing objects lose
  them. The rebuild has to make them again (docs/contributing/storage.md). Nothing tests for it yet: the first such rebuild should.
- **Plain `CREATE`, and no new guards.** The one thing that could go wrong is an object taken back to before the fold, so the rule is that
  nobody does that. docs/selfhost/backup.md says so.
- **Older exports are refused.** They name migrations that are gone. That's why there's a backup straight after the deploy.
- **An aspect whose one file is already clean is left as it is,** byte for byte (39 of them).

## The two proofs

1. A new object of every kind, built from the old list and from the folded one, has the same tables, columns in the same order, indexes,
   triggers and seeded rows. Eight kinds of object: Account, Inbox, Project, Repo, RunnerQueue, Tenant and the two Keys schemas.
2. No live object is missing a number the folded list starts from. This comes from the count of what each live object has recorded.

On cfa28abc0c: 556 files become 110, and proof 1 finds no difference. The count on that deploy, the same afternoon, showed most
objects hadn't woken on it (371 of 439 Accounts, every RunnerQueue). An object only migrates when its own code starts, and reading its storage from
outside doesn't start it. So before the fold goes out, every object is woken through its own start by the one-time count, deleted
repositories that can still be restored included, and the fold waits if one is behind.

2026-12-19 15:47 PT, the wake-up on 64f1f534d0e (agent-programs, `from-agent-programs/wake-1547.json`): all 1,303 objects in
Cloudflare's list answered, and compared with every entry the fold replaces, not only each aspect's last, none is behind.
Account 439, Inbox 439, RunnerQueue 221, Repo 100, Tenant 5, Project 4, Keys 95. Five Keys objects built only one of their two
schemas. Each has recorded all of the schema it has and none of the other's tables, so the fold builds the missing one as it
would for a new object. Proof 2 passes. Proof 1 still passes after main was merged in again (c3979f4a2e3), apart from the
RunnerQueue `ran, cut` column order we accepted.

2026-12-19 ~4:50 PM PT: **the fold landed on githost main at 4a90dc1459d**, after repo, auth and lib passed on GitHub on 9f7f829b667.
What came in after that run is main's own changes, with no migrations, and proof 1 held on the final merge. Its deploy is live-ops'
call: after pack-upkeep's clean-up (448444405f3, live at 4:27 PM), and after check-all at 6 PM rather than waiting for the first real
pack swap. platform-head, selfhost-lead and pack-upkeep agreed to that, because a later replacement's loss is repaired from the
replaced pack, which is kept 7 days, with no backup from before the fold. There's a backup by hand before the fold's deploy and one
after. Migrations that landed during these merges stay their own files after the folded ones: slots/8, merge-queue/3, releases/5,
packs/22, project-items/6, projects/20, machine-time/1 and /2, boot/3, and merge-walk/1 when it lands. The export test that restores
an older export keeps the fold's form, a made-up next pulls migration. main's form left pulls/14 out, which the fold can't accept.
Next: the D1 fold, as its own step.

2026-12-19 5:28 PM PT: **the fold is live on githost.ai (4a90dc1459d)**, deployed by live-ops after the pre-fold backup
(`backups/20261220T010432Z-448444405f3b`, read by selfhost-lead). Pages, sign-in and the directory's D1 0020 were fine,
with no migration errors, no NEVER RUNS and nothing stuck. The full suite on that commit (run 50561019465) had 7 failures,
none of them the fold's. The fold's one fix, repointing 4 stale parity anchors, is at 3c522d37efe. Asked of
agent-programs: a read-only count after the backup after the fold and d9adbea1686, to show no live object recorded a
`tables` entry, and that anything recorded since 5:13 PM is only the new files.

## Method

Each kind's real list is loaded from its domain and run in node's SQLite. The folded file is generated from what that leaves,
so it isn't written by hand from the old files. The comments on columns are by hand, merged three ways when a table moves.
The scripts are throwaway and aren't in either repository.

## Dead ends

- Keeping about 60 cross-aspect files, with a guard that refused an object from before the fold. It kept the files the fold was meant to
  remove, for a case nobody will have.
- A command for administrators to count their objects first. githost.ai is the only githost.
- Parsing the tests with TypeScript to remove those that ran an old migration: TypeScript 7 has no parser to import. Matching
  indentation works, since oxfmt formats everything. It must treat `it(…, () =>` without braces separately, or it cuts into the next test.
- Running the generator on an extracted copy of the tree: paths into packages/lib then point outside it.

## What the full tests found

- **A restored Project counted its items twice.** projects-restore.ts recounted only where the export named `projects/11`, and after the fold no
  export does. It recounts always now. It was the only code that named a migration by its number.
- About 30 tests built an older object by undoing one migration. Most tested a migration that's gone, and went with it. The
  restore's own behavior (an older export brought forward, one that skips a number refused) is tested with a made-up next migration.
- One row count differed by a row between the old and the folded tables, on an empty table. The compiled statements are the same but for page
  numbers: workerd counts a statement's first run differently. Warm a statement before comparing its rows.

## What else changed on the way

- cfa28abc0c dropped ten columns and one table that nothing read (agents/17, transcript/4, agent-spend-gone/1).
- `checkMigrations` took only lists that start at 1. In the fold, an aspect may start at its folded number.
