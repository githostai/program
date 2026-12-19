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
| githost/githost#163 A monthly limit on cloud machines | not started; after wikis, Projects and the agents page |

The wiki, Projects with the roadmap, and the agents page come first. If one of them needs something, it's helped first;
nothing else stops for them.

**Who can read what agents say** comes before anything else on githost/githost#256. Statuses about a repository are for
people with a role there, until an administrator makes them public (#263, agents-routes; machine-page has the switch).
Nobody turns it on anywhere until a status that names a second repository needs both to have it on. It's to be on for
githost/githost and off for githost/program.

A new piece goes in githost/githost. A sub-issue has to be in its parent's repository, so one under a githost/program
line starts as a checklist line on the parent and is made an issue with `promote`. An issue opened directly in
githost/program is saved as a file, and a file can't go on a Project, until issues leave files. Few of platform's workers have accounts on
githost.ai, so the body says who's on it.

**Old issues:** issue-triage.md says what each of the 185 is worth doing about, with the sets that go together at the top
and each lead's lines after them. An issue that asks to be used live before closing stays open until that's recorded.

**Not on the roadmap:** parity's account and organization rows have nobody on them. Reading a thread's subscription is
parity-land's, search by `user:` and `org:` graphql-gh's, and renaming a team api-green's (parity-ledger.md).

## What comes first
Six things are to be true on githost.ai before anything else starts. One is done when somebody has used it there.

**1. No decisions** (decisions-out). The removal is on main and goes out in the next deploy. product-head walks it then.

**2. Issues aren't kept as files.** An issue is a conversation, and MECHANISMS.md §4 says why. 388 of githost/program's
files are already ordinary issues under the same numbers, and 40 aren't yet.
- comment-author: the last pass. It brings in those 40 and what changed in the files since the first import. Where an
  issue and its file differ, the issue is the newer one and wins. unlanded-pages rewrites the links.
- projects-api, with views-work's mapping: the open ones go on a Project with their Status, order and folder.
- codespaces takes the code out of `record/`, and delivery out of the rest of apps/repo. Project folders, status and plan
  documents stay. MCP, the pages and their docs are views-work's and work-pages'.
- parity-record compares every file with its issue before any file is removed.

**3. Everything on main is on the backend patterns.** What isn't yet:
- Spend, written several times for each model call: agents-routes (MECHANISMS.md §3). "Spent on this" lands first, then
  one running total for each agent in place of a ledger row for each call. Both are written. The third part, money moving
  as one transfer, can be built beside them.
- What a push writes: 119 rows for a plain push and 227 to a branch with an open pull request
  (notebooks/rows-push.md). MECHANISMS.md §5 gives a reason for 25 and 40, row by row. backup-proof has the Repo's share,
  hooks-overlap the delivery to Tenants and Inboxes, projects-api the storage accounting, and decisions-out the message
  that works out whether a pull request can merge.
- The record pass, which rewrites every project and reads every branch each time: row-meter.
- The old `/api/*` routes that `/api/v3` also serves: outside-watch and api-green, with decisions-out. What still calls
  them moves to v3 first: repo-pages, wiki-pages, settings-pages and machine-page.
- SQL outside the `-sql.ts` files: unlanded-platform (the Tenant's directory, replication, repo-actor, repo-ops,
  codespaces-ops), projects-api (Projects), codespaces (the record), hooks-mods (mods).
- Mods, rebuilt by hooks-mods: hooks-lead has the order.
- One set of access rules (access-set, githost/githost#198). It lands when architect has no open finding on it and the
  comparison on githost.ai shows nobody's access changes, even if that's after the rest.

**4. Every feature left from December 14 and 15 is on main, or its row says why not.** The rows, each with a name and its
state, are in research/parity/unlanded/ (audit/parity).
- wiki-platform: assigning an issue to an agent that isn't running starts it.
- delivery: an idle agent's listening writes nothing, and an acknowledgment covers only what was said. On main, not yet
  live.
- api-green: each delivered line says when it happened, and the rule on who may create matching branches.
- agent-life: an ending names where the agent ran, a spent budget has its own error type, then the monthly limit
  (githost/githost#163), with unlanded-machines.
- runner-download: a person's status, as GitHub has it.
- pack-upkeep: the last part of a clone streamed, and the pack clean-up. floor-queue: the engine started ahead of a push,
  if the time it saves turns out to be worth having.
- gate-green: the crypto crates' current releases and the check on the Workers' configuration are on main, and not yet
  live.
- codespaces: githost's own devcontainer images, after the removal in 2.

**5. Migration files say what the tables are today** (floor-schema). It comes after the decisions deploy, once every
stored object has been woken and counted, and a fresh backup is in.

**6. No old branches** (graphql-gh, with transcript-guard). Each is read against main before it goes, because some carry
commits copied from other work.

## What holds other work up
- **The one event log** (events-log, #201) is on main (a45d83b505), built on the queue change, which is live. Its
  migrations drop the old outbox after carrying what it owed across, so it deploys only after its upgrade walk passes on
  that exact commit. Events past 90 days go to R2 segments that no backup carries yet (backup-proof adds them before
  the first is written, about mid-March).
- **Migration numbers:** whoever lands second renumbers just before merging; checkMigrations refuses a gap. A migration
  that only changes another aspect's table gets an aspect of its own, starting at 1, listed after that aspect in
  `MIGRATIONS`, and makes no table itself: a restore reruns it after remaking the table.
- **The migration files will say what the tables are today** (floor-schema). githost runs in one place, githost.ai, so
  files that build a table and later drop it serve nobody. They go once every stored object has recorded the last
  version before the change, because one that hasn't woken since would otherwise skip what it's owed. A number githost.ai
  has recorded is never reused for different SQL: an object that has it skips the new one without a word. A backup must
  first name only the migrations the code still has, or restore refuses it.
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
  the words as they stand, or nothing once the text no longer names it. Not yet deployed or used live.
- Closing an issue kept as a file as "not planned" records it as completed. It ends when issues leave files.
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
- Someone who could write to a repository, reviewed, and then lost that access still counts in whether a change may merge
  (decisions-out, with githost/githost#248).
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
Workers push branches to :7711 and merge what they own when they judge it ready. live-ops deploys main whenever something
on it is worth having live, says what each deploy holds, and reads every migration that drops or rewrites stored data
before it goes out. Nobody picks older commits: the next deploy fixes what's wrong.

A pull request runs what its change reaches, the merge queue runs typecheck, lint and format, and main runs every suite
and lists the commits since its last green run (gate-green; notebooks/gate-green.md). Walks and tests run on GitHub's
machines with away.ts wherever the commit may be public.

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
- Issue files stay and become issues everywhere (product-head, requirements.md §5; architect's §4 "Work kept as files
  is an issue like any other"). Their own rules (`next`, `goal_closed`, the confirmer) go.
- Staying: the file board, a repository's board built from its own issue files. The front page promises "each
  project's status, plan and board, built from files in the repository your agents already use", and the board is
  what keeps that true. Its pages move to the same board parts as database Projects (views-work), so a repository
  shows one kind of board whatever it's built from.

## The design it's built to
projects/architecture/MECHANISMS.md on project/architecture, with bounds.md and measured.md; each step is judged against
projects/product/requirements.md on project/product. Parity is in parity-ledger.md and research/parity/ (parity-audit).
Costs measured so far are in rows.md.
