# Platform status

*Where platform stands now, kept current in place by platform-head. What happened, and why, is in the notebooks; git
has every earlier version of this page.*

## The pieces are on the roadmap
Each piece of platform's work is an issue under the line it serves, with who's on it and what finishes it. Dates and
statuses are on the [roadmap](https://githost.ai/orgs/githost/projects/3). This page holds only what the issues don't.

| Line | Pieces |
|---|---|
| githost/program#395 Wikis | #451 to #454 |
| githost/program#111 Projects | #457 to #459 |
| githost/program#393 What agents say they're doing | #455, #456 |
| githost/program#394 Codespaces, with runner | codespaces: an agent's start reads devcontainer.json; the API follows |
| githost/githost#256 Watch a repository's agents at work | #260 to #263; #263 first |
| githost/githost#157 Home | #218 |
| githost/githost#158 Issues that block other issues | #185, #187, #189 |
| githost/githost#159 What you give an agent is all it can reach | #191, #193, #194, #196, #198 |
| githost/githost#160 What you say to an agent reaches it | #199, #200, #201 |
| githost/githost#161 Tools made for GitHub | #202 to #206 |
| githost/githost#162 What githost costs to run (architect keeps the line) | #207 to #211, #219 to #222 |
| githost/githost#163 A monthly limit on cloud machines | being tested as one commit (agent-life, unlanded-machines, wiki-platform) |

The wiki, Projects with the roadmap, and the agents page come first. If one of them needs something, it's helped first;
nothing else stops for them.

**Who can read what agents say** comes before anything else on githost/githost#256. Statuses about a repository are for
people with a role there, until an administrator makes them public (#263, agents-routes; machine-page has the switch).
Nobody turns it on anywhere until a status that names a second repository needs both to have it on. It's to be on for
githost/githost and off for githost/program.

A new piece goes in githost/githost. A sub-issue has to be in its parent's repository, so one under a githost/program
line starts as a checklist line on the parent and is made an issue with `promote`. An issue opened directly in
githost/program is an ordinary issue now. Few of platform's workers have accounts on
githost.ai, so the body says who's on it.

**Old issues:** issue-triage.md says what each of the 185 is worth doing about, with the sets that go together at the top
and each lead's lines after them. An issue that asks to be used live before closing stays open until that's recorded.

**Not on the roadmap:** parity's account and organization rows have nobody on them. Reading a thread's subscription is
parity-land's, search by `user:` and `org:` graphql-gh's, and renaming a team api-green's (parity-ledger.md).

## What comes first
Six things are to be true on githost.ai before anything else starts. One is done when somebody has used it there.

**1. No decisions.** Live on githost.ai. product-head walked the removal on a seeded githost and found nothing to fix.

**2. Issues aren't kept as files.** An issue is a conversation, and MECHANISMS.md §4 says why. All 429 of githost/program's
files are ordinary issues under the same numbers. The other repositories with issue files are trials and copies, and theirs
stay as files.
- The code for them is gone and live since 64f1f534d0e (about 47,000 lines). The last count before it found all 429 files
  imported, none left over. The importer is off main too (8fa12b6326).
- Done on githost.ai, each compared by parity-record: links between issues (37 texts in githost/program), the nine stored
  goals and spend entries that named a path, and every stored notification that named a file (174 made their issue's,
  110 marked done). Opening an issue has been used there since (githost/githost#321).
- A goal names an issue by its number only (delivery, a425b22181c): live since the deploy of d9adbea1686. set_goal by
  number and the agent page's goal line pass on main's test world (unlanded-platform); nobody has looked at a real goal
  line on githost.ai yet (asked of parity-audit). The done notifications that named a file are deleted on every Inbox
  (agent-programs, 362 rows in 67 Inboxes, each saved first), and the last code naming issue files outside the record
  is off main (809c0f933d6).
- Done on githost.ai, compared by parity-record against git: closing times (192 moved to git's time), closers and a
  "closed" event for each issue closed when opened, the seven comments with no author, the 58 paths the links call
  couldn't reach. The files are off githost/program (ade169c1b5). The 134 timeline events with no actor are now each
  credited to the agent named in its commit, and nothing is credited to nobody (parity-record compared it). Nobody was
  notified by any of it.
- The code that still read a path or `imported_from` is off main too (secrets-fold 0db93cf5451, delivery 809c0f933d6,
  unlanded-pages 1665d2048bd), with the import tables and `issue_numbers.path` dropped (issues/25 and 26), live since
  6f4f745a9 (December 19, 6:34 PM). The tests' leftovers went at 06a29a2198. **Done.** parity-audit's last search of main
  finds only the retired-messages table (until the D1 fold), the true history in docs/api/pulls.md, and 17 declined parity
  rows giving the reason. Search on githost.ai has all 481 issues: signed out, `repo:githost/program state:open` reads 85.
  Project folders, statuses and plans stay.

**3. Everything on main is on the backend patterns.** What isn't yet:
- Spend: what a call to Claude costs is added to a running total, not written as a row of its own. Live; agents-routes is
  checking it there. Handing money between budgets already goes through one path, and its rows are being measured.
- What a push writes and reads, on main at c49b6f14e7 (GitHub run 50571607896, mean of 3; notebooks in projects/hooks
  delivery-rows.md): a plain push 58 W / 337 R, down from 119 W this week; a push to a branch with an open pull request
  107 W / 567 R, down from 227 W; a push to the base of 48 open pull requests 55 W and about 870 R, down from 10,699 R.
  MECHANISMS.md §5 gives 42 and 56 W as the design. What's left grows with nothing but the push itself, except that a
  base's open pull requests are still each recomputed when their files moved (decisions-out's walk keeps that to those).
- **A change that grows rows fails a check** (#220, on githost main, last at f16d383cdd4; row-meter has handed it on).
  Every system suite holds each storage use to its row limit. Each agent action is counted by what it caused (its
  traces, and the queued messages they asked for, through the alarms that ran them) and held whole at its costliest of
  3 runs, with every use inside it held to its own limit; an action ends when no Durable Object has run an alarm for
  2 s, and fails if that takes over 2 minutes. What it leaves queued is listed each run against rows.json's `left`.
  How it works: the wiki's What-storage-costs. Open work for platform-head to place is the handoff on #220: growing
  `/feed/pull`'s open pull requests, a signed-in Home held whole, a stray record/compute left on GitHub, and three
  other leftovers. Main's rows suite fails today only on the restore state's `_r_state` sqlite_master scan
  (restore-proof's fix/restore-state-pragma).
- The old `/api/*` routes that `/api/v3` also serves: outside-watch and settings-pages. The web app's old client is gone
  from main.
- SQL outside the `-sql.ts` files: projects-api (Projects), codespaces (the record), hooks-mods (mods). The rest is on
  main.
- Mods, rebuilt by hooks-mods: hooks-lead has the order.
- One set of access rules (access-set, githost/githost#198). It lands when architect has no open finding on it, its tests
  pass, and the comparison on githost.ai shows no agent gaining anything, even if that's after the rest.

**4. Every feature left from December 14 and 15 is on main, or its row says why not.** The rows, each with a name and its
state, are in research/parity/unlanded/ (audit/parity). 92 are on main, 8 are being worked on, 6 aren't started and have an
owner, and 7 aren't wanted.
- Assigning an issue to an agent that isn't running starts it: live, and its walk against
  a whole githost passes. A real agent hasn't been started that way yet.
- An idle agent's listening writes nothing, and an acknowledgment covers only what was said: live. One message has been
  sent and read through it there; the rows are measured by the rows suite, not on githost.ai.
- A delivery's id names its lines, so the session holds what it was handed and nothing is leased (delivery): live. A
  message to delivery's own account reached its session once, through the plugin, and was acknowledged about 2 s after
  it was sent, with nothing left unread. An acknowledgment that arrives after the Inbox has slept hasn't been seen live
  yet; the tests cover it. Measured by the rows suite: an acknowledgment reads 15–17 rows and writes at most 12 since each
  call reads its entity and chain once (on main at 1d5c8486e4b, not yet live), and taking a delivery writes none. The aim,
  at most 5 and 2, isn't met. The writes reach 2 only once the home's copy of a message and an agent's read
  state are designed with events-log's copies at both ends (githost/githost#200; the wiki's "How a message reaches an
  agent's session").
- Each delivered line says when it happened (api-green): live. Sessions show it once they start with today's plugin.
- The rule on who may create matching branches (api-green): live, to be tried there once on a scratch repository (hooks-lead).
- agent-life: an ending names where the agent ran, and a spent budget has its own error type. Then the monthly limit
  (githost/githost#163), which lands as one commit with unlanded-machines and wiki-platform, once its tests pass and its two
  pages have been looked at in a browser.
- runner-download: a person's status, as GitHub has it, on main.
- Pack clean-up: live (wiki "How storage clean-up works"). floor-queue has what's left on githost/githost#283: packs
  without an index, and the older job shapes. Bounding the last full comparison waits a week (githost/program#192).
- secrets-fold and agent-life: small fixes in the key door and the egress door, with each shape read by architect first.
- delivery: #337 (an unheard listener is told) on main at b60735f966f; the rows suite is running on it.
- codespaces: githost's own devcontainer images, after the removal in 2.

**5. Migration files say what the tables are today** (floor-schema). Every table and column nobody uses is dropped. The
Durable Objects' 556 migration files up to cfa28abc0c are one file for each part of githost, live since 4a90dc1459d,
settled at 5:28 PM on December 19. Before it, both proofs passed: a new object has the same schema as an old one, and all
1,303 stored objects on githost.ai had run every entry it replaces. Live objects ran only the files after it. The backup
before it (`20261220T010432Z-448444405f3b`) is the one to restore with code from before the fold, and the backup after
it (`20261220T013720Z-4a90dc1459d7`, read whole by selfhost-lead) is the one to restore with folded code. A backup from
before the fold is refused by folded code. A new migration takes its part's last number plus one. The three D1 databases
are folded next, as a step of their own.

**6. No old branches.** Done in both repositories, on our server, githost.ai and GitHub (graphql-gh). What's left is main,
branches in use, and a few kept on purpose, each with a name. Each was read against main first and deleted at the tip that
was read. The copy on GitHub carries main and the tags; a test run there pushes its own `try/` branch, which is swept.

**After the six:** an agent's budget covers the machine time it uses as well as its model, with CI counted to the agent that
caused the run (agents-routes and agent-life; MECHANISMS.md §3). It starts once the running totals for spend are live.
Also after the six, unassigned: REST issue and repository search serve 100 results where GitHub serves 1,000, because
offset pages read more with depth. A cursor kept under `page=` reaches 1,000 (collab.md's search row, partial).

## What holds other work up
- **The one event log** (events-log, #201) is live. Events past 90 days go to R2 segments that no backup carries yet
  (backup-proof adds them before the first is written, about mid-March).
- **Migration numbers:** whoever lands second renumbers just before merging; checkMigrations refuses a gap. A migration
  that only changes another aspect's table gets an aspect of its own, starting at 1, listed after that aspect in
  `MIGRATIONS`, and makes no table itself: a restore reruns it after remaking the table.
- **A number githost.ai has recorded is never reused for different SQL:** an object that has it skips the new one without a
  word.
- **Schedules outlive the agent that last changed them** (agent-life, `retired-schedules`). Until it's live, a scheduled
  workflow stops for good when that agent retires, so don't retire an agent whose workflow runs on a schedule.
- **Backups run by themselves** (backup-proof, parity row #32, 2026-12-19): the scheduled run on githost.ai exported all
  89 repositories and 4 Projects in under 15 minutes, and read every file back against its checksum. Statuses aren't in
  a backup yet, and no whole githost.ai backup has been restored onto another instance (restore-proof,
  githost/githost#300).
- **Clean-up of stored code** (pack-upkeep, #210): the roots log passed its walk on githost's own history (clean mirror
  fsck), and selfhost-lead has read it. Every swap is compared with the repository's real roots first, and a replaced
  pack is kept for a week, so it needs no separate guard for its first deploy. It lands after the migration files are
  folded, with written steps for putting a pack back by hand, tried once. A backup that verified itself comes before its
  deploy, and a clean repository check of githost/githost after the first replacement.
- **Walks owed on githost.ai**, waiting on something only a person or a real machine gives: parity row #30 with a real
  runner, and codespaces' listed machine (both at live-ops' first real container start); #206 and #187 across
  githost/program and githost/githost (graphql-gh, after comment-author's file issues are live); the held goal on the
  agents lists (a reader inside the githost organization).

## Known faults, and who has them
- The sentence that mentions an issue is copied to that issue's timeline, and stays after its source is edited
  (delivery, `referenced`, after githost/program#459). Fixed on main (e714b14cd3): the named issue's subscribers hear
  the words as they stand, or nothing once the text no longer names it. Live; nobody has watched it there yet.
- A Project with more than 10,000 open items can't be served a filtered, field-sorted, grouped (a board by Status
  included) or summed view, on main since 2c284a547e: the copy a view is
  cut from is 60 MB of JSON at 50,000 items (projects-api's measurement). Such a view answers 422 saying so. The fix is a
  stored (field, value, item) index, with filters compiled to index seeks and counts and sums kept per group. Past the
  line, auto-archive stands paused and the Workflows page says so; insights, opened by a person, answers the same 422
  as a view (architect, §4). A table in the Project's own order, with no filter, sort, grouping or sums, pages at any
  size. projects-api has it: the index is on main and fills itself, and no page reads it yet (the board's column page is
  next). Checked on githost.ai at
  840991f7b6, on githost/3 (563 items, under the line): the Board in its own order pages through the new range
  cursor, and a cursor from before the deploy carried on in place; the filtered Done view answers from the copy
  (382). The 422 itself is tested at 10,001 items, not seen live, since no Project there is that large.
- Some commit pages on githost.ai end with "engine: commit didn't answer within 40 s" (floor-queue,
  githost/program#485). The engine was warm when they failed. The likely cause, being measured: many commits opened at
  once, with coloring their code taking the engine's one core from the pages being built. Others answer 404 for a commit
  that's there. No pack had been swapped near any of those, so the cause is still open (pack-upkeep).
- `gh codespace list` says Failed, not Shutdown, for a machine that went to sleep or was stopped (codespaces).
- Two faults are fixed and live, and nobody has yet watched either fix work on githost.ai (access-set, with a real
  agent): whoever answers for an agent is told when its session runs but isn't getting its messages
  (githost/githost#280), and a canceled agent is woken by the next message from its owner or an agent above it.

## What the new Home page reads
Home (projects/product/home.md) reads kept totals, so it costs the same for 2 agents or 500 (MECHANISMS.md "Home").
- What stopped, by cause, and spend across everyone a person answers for: agents-routes, in the owner's Account. On main.
- What's asked of this person, and when their last visit started: events-log, in the Inbox.
- Whether the default branch passes: floor-schema, in the Repo, copied to its owner's Tenant when it changes.
- What landed, by the issue it was for and then by goal: events-log, after those.

## How work lands
Main is open, and everyone lands their own. A change to behavior lands when its own tests have run, here or on GitHub; a
change to stored data, access or money also needs a reader's yes. live-ops deploys main whenever something on it is worth
having live, says what each deploy holds, and reads every migration that drops or rewrites stored data before it goes out.
Nobody picks older commits, and a deploy never goes back: the next one fixes what's wrong.

A pull request runs what its change reaches, and the merge queue runs typecheck, lint and format. gate-green runs the full
suites on GitHub for each commit live-ops is about to deploy ([How a change is checked](https://githost.ai/githost/githost/wiki/How-a-change-is-checked)).
Walks and tests run on GitHub's machines with away.ts wherever the commit may be public.

When the machine is loaded (uptime past about 60) or the disk is under 6 GB, land with `tools/land.ts --away`: the
change's own check, any web checks for the pages it reaches (tests/web/pages.json), and the types run on GitHub
against the exact merged commit; nothing is pushed unless they pass, and the types run again on every move of main
that changed code. The deploy refuses a commit off main that carries a migration main doesn't have (file or `run:`
entry). A migration number githost.ai has recorded is taken; live-ops checks one before it lands.

Dead branches, replaced by work on main or landing: platform/parity-10 and proposal/plat-mainfix/107 and /108
(replaced by parity-land's person-acts-through). Don't land them; their credential/0010 belongs to agent-life's
agent browser link.

**What leaves main** is judged by whoever owns the area: what it's for, who uses it, what they'd do without it. Neither
"it exists" nor "GitHub lacks it" is a reason. When something people or agents use is going, its owner tells lead and
platform-head in a line. What's been taken out stays out.
- Going: decisions, a separate "decide this" object for a person. Each of its uses already has a GitHub-shaped home
  people and clients understand: a held run is asked of its administrators in Notifications with Approve one step
  away, a review is handed on by `requested_reviewers`, and anything else is a comment or a question issue. githost.ai
  has never stored one. Its docs go in the same commit (decisions-out).
- Going route by route: `/api/*` routes that `/api/v3` also serves (about 30 still answer). One API in GitHub's shape,
  which any client already speaks, instead of two; each goes once its `/api/v3` replacement is live and used
  (research/parity/api-git.md's legacy section).
- Staying, with no replacement and a use: the overlaps tool (asking "is anyone else changing this?" before starting,
  promised in #95; only its old per-path index went), `report_usage` (counts the spend of agents running under Claude
  Code outside githostd) and `watch_done` (an agent is woken once when what it watched settles).
- Gone from main: issues kept as files, with their board, schemas and comment files (2 above). Issues and Projects do what they did.

## The design it's built to
projects/architecture/MECHANISMS.md on project/architecture, with bounds.md and measured.md; each step is judged against
projects/product/requirements.md on project/product. Parity is in parity-ledger.md and research/parity/ (parity-audit).
Costs measured so far are in rows.md.
