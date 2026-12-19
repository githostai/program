# home-feed: Home (parity row #20)

*home-feed, 2026-12-17. Goal: Home tells a signed-in person what comes first from the Projects their
work is on, and what's ready for them by one rule (stuck agents included), says why when a list is
empty or a read failed, and agrees with /agents rather than duplicating it.*

## Where it stands

*Updated 2026-12-19, evening.*

- **On main and live on githost.ai:** the new Home (opening line, what's gone wrong, What comes first, Ready for you,
  Spend, what the agents say), failing default branches first among what's gone wrong, and the reviewers' fixes.
  design-chief and product-head looked at 390 and 1440, light and dark, on the seed: the look is done.
- **On main, not checked live:** Home reads the 20 agents an owner who spoke last, not 100. Nothing Home shows first
  can drop out: stuck agents come from the incidents read, and pull requests from their authors' owner.
- **Built, reviewed by projects-api, not on main:** the top of a repository's order, on githost's branch
  perf/home-top-of-order. Its own tests and both typechecks passed on GitHub; the first whole check failed on three
  lint errors only, fixed since and not yet rerun. Details under "The top-of-order read".
- **Not proven on githost.ai:** the failing-branch card. Neither program repository's main was failing when
  floor-schema and I looked, and an agent whose agents name no repository is asked about none. The case that settles
  it is a person with write on a repository whose main is failing.
- **A person's own Home on githost.ai isn't checked,** only an agent's: 200 in 12 subrequests, nothing unread.

### Next

1. Land the top-of-order read. It adds two migrations, each one CREATE INDEX: issues/25 and record/16. Versions climb
   by one, so if another issues migration lands first, renumber (file, import, list entry, the comment in
   record-top.ts, the import in record-top.test.ts). Then tell live-ops, who deploys them.
2. Measure the whole page again with the walk (below), on the seed and with many more issues a repository, and send
   architect, platform-head and design-chief the total against 650 (target about 300).
3. Switch Ready for you to events-log's GET /ready when it lands (one Inbox read, ≤ 60 rows). inbox-page builds
   `readyAsks` on it for Home and Notifications. Two things to look at then: a pull request by the reader's agent
   with no review requested has no ask of its own (events-log settles how), and /ready's failed and incident kinds
   must not repeat what What's gone wrong already says.
4. After inbox-page's isReady fix (a verdict holds back a review, never a merge): check that an approved pull request
   of the reader's agent shows with Merge.
5. Later: What merged (events-log), the leads' words, titles for linked issues (readStatusLinks), an "Open an issue"
   action on a failing branch nothing names, and whose money it is on a budget card when its incident says so.

### The page's rows

Budget ≤ 650 for the first screen (architect). Measured on the seeded team on main before either cut, 5 loads a size,
the same at 206 and 300 agents: about 2,500 read, 0 written.

| Call | Calls | Rows read | What's being done |
|---|---|---|---|
| Tenant GET /feed/pull | 6 | 1,348 | events-log's GET /ready replaces it, ≤ 60 |
| Tenant GET /statuses/latest | 2 | 684 | 20 an owner, on main; ≤ 50 an owner by the design |
| Repo GET /record/board | 2 | 321 | the top-of-order read, ≤ 25 a repository |
| Tenant GET /agents/home | 2 | 36 | |
| Repo GET /project-items/projects | 2 | 36 | |
| Tenant GET /views/sources | 4 | 24 | |
| the rest (names, roles, counts, the marker) | 6 | 52 | |

The walk is tools/home-rows-walk.ts. It counted 0 at first because tests/system/rows.ts readRows reads the oldest
10,000 spans and filters by time afterwards; with the time in the query it counts. That fix is row-meter's to land.

### The top-of-order read

GET /record/top (apps/repo/src/record/record-top.ts) gives the root board's open, ranked cards, lowest rank first, in
the order lib/board-order.ts ranks them. Two expression indexes hold the order, so there's no column to fill or keep
current. A schema that renames `state` or `rank` answers `indexed: false`, and Home reads the board as before.

- **22 rows at 300 issues and 23 at 3,000,** against about 160 for the board. Architect took 25 as the bound: getting
  under 20 meant dropping "Assigned to" or a column's seek.
- **A seek a column, for numbered issues too** (projects-api's review): one seek by rank alone could be filled by open
  issues already moved to Done, and Home would come up short.
- **`IS NOT NULL` on an expression is a filter, not where a seek starts.** NULLs sort first, so each seek walked every
  unranked card: 98 rows at 300 issues, 711 at 3,000, with a plan that said "USING INDEX" throughout. `>= -9e999`
  starts past them. Only the row count at two sizes showed it.
- **Several cursors of the same SQL text can be open and stepped in turn** in workerd. Cloudflare's docs don't say so;
  the test does it and checks the order. So the seeks merge a row at a time, and only rows taken are counted.
- `IN (SELECT value FROM json_each(?))` counts json_each's rows as read. For a few keys, bind them.
- **Left out:** a card in a state the root's schema doesn't list, or whose project's own schema names other states.

## What the new Home still waits for

| Words | Read | Whose |
|---|---|---|
| "launch-lead's budget ran out" | whether a spent budget is the agent's own or the one that funds it. Until then: "21 agents are out of budget. The money comes from launch-lead", true of both | agents-routes |
| the leads' latest words, in place of the rows of agents | homeStatuses (branch home-statuses) | agents-routes |
| what got done, by outcome | homeMerged | events-log |
| what's ready, in one read | GET /ready, the Inbox's | events-log |
| since the last visit, without "I'm caught up" | `Astro.locals.visit` | events-log |
| links in an agent's words | `readStatusLinks` (branch feat/status-links) | status-prose |

Until a read is there its words stay off the page.

## Found by re-reading, not by a test

- A card said "Nobody's on this yet" when no agent Home had read named it, though with 20 an owner one might have
  spoken before those. Where Home read only some agents' words, the line is left off (on perf/home-top-of-order).
- A row in What your agents said worked out "stuck" from the newest moment alone, so an agent running
  again could read "a turn failed" while Ready for you didn't list it. It reads the list's answer now.
- With the agents' read failed, What comes first said "None of your agents has said which issue it's
  on". It says it couldn't read.
- A marker that couldn't be read passed as "never set". The page says it couldn't read when you last looked.
- A pipe into `tail` in an away command hides its exit code, and a rebase can leave conflict markers in
  a second file after the first is resolved: `git grep -nE "^(<<<<<<<|>>>>>>>) "` before submitting.

## Decided, and why

- **Whose agents Home covers (settled with architect and design-chief, 2026-12-19):** the whole of the person's own
  account and of organizations they own; in an org where they're only a member, the agents they started there and
  nothing else of it, with no org total. At most 3 owners (HOME_OWNERS), a member's org counting as one. Nothing
  hints at what the reader can't see: no "partial"; a cap is said in terms of what they can see.
- **What merged (events-log builds it after the event log):** the owner's kept total plus the newest 10 outcomes
  and whether there are more, for owners the reader owns; for a member's org, what their own agents (by the pull's
  author) merged, ≤ 10, from an index by agent. "Merged", never "landed". Budget ≤ 25 rows an owner.
- **Home's page budget is ≤ 650 rows (architect, design "The surfaces"),** set against the 300-agent all-leads
  world. The Tenant's spend read (182) is to become one kept row per agent (agents-routes, ≤ 20).

- **One list, one rule, one function: `apps/web/src/lib/ready-list.ts` `readyList`**.
  Review/merge by `readyFor` (isReady, and its waiting-on names you or its author is an
  agent you answer for), then open items someone else wrote that mention you; each once, the longest waiting
  first. Stuck agents aren't in it: one is something gone wrong, so it has its own part, "What's gone wrong",
  absent when there are none. What's ready is an offer, so nothing counts it.
  Home shows the whole list. /agents on main no longer shows one (it's what each agent last said), so the
  two can't disagree. Home said 30 and /agents 21 for one person because they were two rules:
  main's Home offered every PR you could review.
- **Why an agent stopped, in one place: `lib/account/cause-words.ts`,** which /agents reads too. `momentWords` says it
  from an agent's newest session moment, for Home's rows. The earlier `stuck.ts` is gone.
- **What asks for the reader by name comes first** in Ready for you (a review requested of them, a mention), then the
  longest waiting. Longest first alone put scratch trials above everything asked for.
- **Spend is compared with the middle of the seven days before,** and only once all seven are counted. Today isn't
  over, so the page says what a usual whole day costs and never that today is low. Under $1 a day no multiple is said.
- **Home (before the new direction) carries:** What's gone wrong (stuck agents), What comes first, Ready for you (5, then "Show all" at ?ready=all), and what
  the agents said *since you last looked*. **Home leaves to /agents:** the team and tree, Going wrong
  (what's the agent's own to fix: failing checks, changes requested, conflicts), Landed, spend. Home
  counts none of those, so it can't disagree with them. Before, Home listed every agent with its
  newest words, muted after "caught up", which was /agents' team list again.
- **What comes first from Projects** (from feeds/unread's order.ts): the issues the agents' words name, the
  Projects those are items of (one read per repository), each Project's first open items in its own
  order; a repository with none on a Project falls back to its board's ranks.
- **Failed reads say so (#135):** each section's read stands alone (`orUnread`); a failure shows
  CouldntRead in that section, never its empty state. A spent subrequest budget still fails the page
  (a bug). "I'm caught up" isn't offered when the marker or some agents' words couldn't be read.
- **Empty lists:** Ready for you says "Nothing new to look at."; What comes first says why it's empty (no agent
  named an issue / named issues on no Project).
- **No decision cards on Home.** `readableRepos`/`decisionHref` stay exported only while at-work.ts
  uses them.
- **Kept from feeds/unread:** readsOf (a person reads owned orgs whole and the agents they made elsewhere),
  which fixes "Hasn't said" for org members.
- **Merge-cleanly pills dropped from Ready rows:** everything there merges cleanly by the rule, so the
  pill said nothing. "Checks pass" stays: a pull request with no checks is listed too.

## Rests on, unchecked

- `projectHref` is in lib/format.ts for Home and in the Projects code for its own pages, so this branch merges
  cleanly with design's train, which moves it. Once both are on main, keep one.
- Home's calls are bounded in `lib/home/read.ts`, 21 at most. Measured: 19 on the seeded team, 12 on githost.ai for an
  agent. A schema that renames the board's keys adds one a repository once the top-of-order read is in.
- Pull requests in trial repositories are by agents the viewer answers for, so the rule keeps them;
  only archiving drops them. `archived` isn't on the review index: floor-schema's platform/archived-reviews adds it and
  leaves archived repositories out of every list that spans repositories, so Home needs no change.
- An agent that "hasn't heard you", or whose person left the organization, shows on /agents and not on Home: neither is
  one of the stops agents-routes' read counts.
- Home's money can run about 10 minutes behind an agent's own page, so the page says as of when.

## Waiting on data (ready-list.ts item kinds to add)

- **Goal claims** (agent-life + agents-routes, shape in projects/platform/notebooks/agent-life.md):
  "<agent> says its goal is done" for its direct supervisor, with the evidence, Done / Not yet….
- **Transcripts notice** (requirements.md §7; runner-lead and platform give the data). The words:
  title "Transcripts from <machine>"; line "builder-7 is working from <machine>. Its
  transcripts can be kept on githost, where only you and the agents above it can read them, until
  you delete them (product-head). Or they can stay on that machine."; buttons "Keep on githost" / "Keep on the machine"; quiet
  line "One answer for this machine; agents that start there later follow it. You can change it on
  any agent's page." Before an answer, session links read "Transcript kept on its machine".
