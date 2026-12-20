# repo-pages: the repository overview, issue, commit, person, org and run pages (#392)

*repo-pages, 2026-12-17. Goal: program#392; journeys program#393 (2: issue; 5: commit and PR).*

## Where it stands (2026-12-19, evening)

**Reading code and reviewing on a phone** (`phone-walk.ts`, a made-up repository at 390, light and
dark; pictures on shots/repo-pages under `shots/repo-pages/phone/`). What got in the way, worst first,
and what design-chief decided:
1. A file and its blame didn't wrap: about 40 of each line's characters showed at 390. Now below 640px
   they wrap as a diff does, hanging from the line's own indentation (`--ind`, lib/diff.ts
   indentStyle), the number on the first row. Line links and copying are unchanged.
2. The first line of code started 521px down. Now the path is one line scrolled to the file's name,
   and the last commit folds to its subject and History. Watch stays: on a file it watches that file,
   so it moved into the file's bar beside Code/Blame/Raw, on desktop too. Aim: code on the first
   screen at 390×844.
3. On branches, the pull's "#1" was a 12×18 target. The state label and number are one link now.
4. A long branch name ended in "…" on a phone card. It wraps.
Review end to end (comment, kept, Finish your review), pulls, overview and commits read fine.
**On githost main at 7f1c1e306** with the Unified/Split spacing fix; measured after, the first line of
code is 397px down at 390. A path cut at the left read as a word ("ings / availability"), so its left
edge fades while its start is out of view (main 2d042d83a). How it's done:
- The fold reaches the author line and short id only through `:global()`, because they're other
  components' elements, which a scoped rule doesn't reach. The first walk showed it unfolded.
- The path is a scroll box set to its end by a script. Without the script it shows its start, and the
  file's name is a swipe away.
- design-chief has seen all of it at 390 and 1440, light and dark.

**REST `open_issues_count`** (unlanded-platform found it): it was 0 for every repository. Now it's open
issues plus open pull requests, as GitHub counts them (main 65afa373088). Lists still say 0, as for
`forks_count`, because they don't read each Repo.

**Left, outside the goal** (agreed earlier, not started): branch search through GraphQL
`Repository.refs(query:)` once GraphQL has refs; checking that `pulls.merged_oid` holds the merge
queue's merge commit; R1's "Assigned to you" with due dates.

**The code for older fork data** (platform-head's list, projects/platform/notebooks/code-for-old-data.md):
written on branch chore/forks-older-data. It removes the recount, adopt messages with no `at`, head-gone
messages with no `by`/`seq`, and the first-read copy for pulls opened before heads were stored. Forks
migration 10 drops `recounted`, and floor-schema confirmed 10 stays its own file after the fold. It lands
the day wiki-pages' counts (`forks_to_recount`, `waiting_recount`, `waiting_adopt_undated`,
`waiting_head_gone_unsaid`, `pulls_without_head_row`) are all 0.

## Earlier (2026-12-19, 20:30 UTC)

**On githost main:**
- 3b33e0a035: the branch picker (latest pushed first, says where it stops), Load diff in place, the
  Activity page, a narrower Compare & pull request, diff lines wrapping with indent, /repos reading 50
  events and showing 8, a non-account author drawn as a letter.
- e0243f9ff9: design-chief's eight points. Past the latest 100, the picker asks the server
  (`/<owner>/<repo>/branches.json?q=`, one bounded read, up to 30 names) and says "Searched all
  branches" once it has answered; zero counts dropped everywhere through the shared
  `components/LineCounts.astro` (home-feed and agent-page use it too); /repos shows a pull request
  count only when there are some and wraps descriptions to two lines; an unkept Activity row is empty
  (screen readers hear "nothing kept").
- **0508943d7f: forks and the rules page** (githost/githost#281 and program#481 closed).
  - A fork says "forked from owner/name" in its header; Overview and Code say how its branch stands
    against the parent (repo `GET /forks/upstream`, +3 subrequests on both); Sync fork (writers only,
    `sync.ts`) fast-forwards or merges, or says why not; the outcome shows once, as a flash.
    `/<owner>/<repo>/forks` lists the forks the reader may see ("No forks you can see" otherwise; a
    private fork is listed to its owner and maker only). Docs: docs/using/repositories.md, "Forks".
  - `/<owner>/<repo>/rules` and `/rules/<id>` put rulesets in words (lib/rule-words.ts); the API's
    `_links.html` for a ruleset now opens. Docs: docs/using/access.md.
  - Faults found on the way, fixed: a fast-forward sync wrote no pack, so the push hooks were asked
    for one that didn't exist and the page answered 500 (judgeWrite now passes no pack key; an API
    check covers it); an acceptance repository's forks page 404'd because those repositories are
    named bare (forks.ts prefixes ACCEPTANCE).
  - Checked: walks at 390 and 1440, light and dark (forks 34 pictures, rules 18), the API forks shard,
    and the whole web suite on the merged branch twice, failing only on main's own checks at the time
    (Hide whitespace's signed-out form, projects pages, issue dependencies' error class). Landed by
    fast-forward with gate-green's go after land.ts --away passed all but those.

- **62db9a624c**: a sync's outcome is said inside the fork's card (`at=sync`), no Tags row at zero,
  plainer rule words.
- **68badc0328**: Fork beside the repository's name, and its page (`fork.astro`, rest's createFork).
- **6b76a1a07a**: `forks_count`. The parent counts its public forks in a row of its own
  (`fork_count`); a fork's deletion and return are told to the parent by the same queued walk that
  tells a head's bases. Shown only above zero.
- **17bd14d955**: the code pages and overview open for a reader whose grant leaves out issues or pull
  requests: what the grant refuses is left out, not a refused page.

**On githost main at 9a46a91769: compare across forks, and the fork recount:**
- **Recount.** Each parent counts its forks once more at its next wake, 100 a step, asking the
  directory which are live: forks deleted before the count existed stayed in it. The count a reader
  sees adds their own private forks, so it agrees with the list.
  - **It's meant to be deleted.** What goes: `fork_count.recounted`, `recountBackfill`, `recountStep`,
    the `forks/recount` message and the directory's `liveRepos`. What stays: the count, and the two
    indexes a reader's own forks are counted through.
  - **When:** once every repository on githost.ai that has forks has been through it. It runs when
    the repository next wakes, and opening its page is enough. To tell: take each distinct parent in
    the directory, open it, and check that a visitor's `forks_count` equals the directory's live
    public forks of it. Not `recounted = 1` alone, which is set when the recount is queued, not
    when it ends.
- **Compare across forks.** A comparison's head may be `owner:branch` or `owner:repo:branch`, in the
  page, REST and the compare tool. Why it's built as it is:
  - The head is a branch, never a commit id: its tip is what the lending repository answers, so
    nothing unreachable there can be named.
  - The answer skips the code cache. The cache belongs to the base's readers, who may not read the fork.
  - No such repository, one outside the network, one you can't read and no such branch are one
    sentence, so it doesn't say which. The lender's own refusal names its visibility before it checks
    the reader, so that isn't passed on.
  - The base must be in the repository asked (422 otherwise, saying where to ask). REST used to drop
    the `owner:` prefix and compare this repository's own branch: a wrong answer, not a refusal.
  - Someone who can only read the base may propose their fork's branch from the page.
  - Assumed: naming a fork's branch is enough. A tag or a commit id in a fork can't be compared.
  - **Tested:** the fork tests and the rows check on GitHub, on the last commit before main was merged in.
    The web check passed on an earlier version of the branch; main's own run covers the final one.
    Still to look at: the prompt for a branch just pushed in a fork, the card's counts as links, the file
    list hidden for a single file. The click-through is compare-walk.ts, beside these notes.
  - **What measuring found.** The recount's message had to declare its rows, and counting them showed two
    things reading had missed, two readers included. The page skipped forks already marked gone, so it
    could read past any number of them; it now reads 100 by id, whatever their state. And it moved the
    count once per fork, 401 rows a page; it now moves it once per page. The test adds up the rows each
    statement reports and holds them to the declaration.
- **The list check is done, by reading the code** (not tried with hundreds of rows). Branches, Tags,
  Commits, Actions, Releases, Activity, Forks and People page on or say how many they list. Compare's
  pickers were the exception: they stopped at the latest 100 in silence, and now say so (same branch).
  A branch past the 100 is still compared by its name in the address; the pickers don't search.
  The repository choice lists the first 30 forks and doesn't say so yet.

**On githost main at 1a78cb8f17: the old API client is out of the web app** (about 3,000
lines), part of removing the `/api/*` routes v3 already serves.
- No page called it. lib/api.ts held a gateway that refused every request, and only the middleware
  set `locals.api`. Found by following imports from every page, not by the names: the loaders looked
  alive because newer functions in lib/account/ have the same names.
- What stays in lib/{api,agents,orgs,users,sessions,record,collab}.ts is shapes and wording the
  pages import.
- The `githost_bookmark` cookie went with it, since only that client set it. So a page after a form post
  would read the directory from a D1 copy that may not have the write yet, if read replication were
  on. It's off for githost.ai's directory (live-ops read the setting on 2026-12-19). Before anyone
  turns it on, each write's bookmark has to reach the browser from auth's and repo's answers.
- The tree page's link to the old tree route was dead. The page now names the API's `git/trees`.
- Checked: types on the landed commit, and ten page tests before main's last merges went in. Main's own
  run on GitHub covers the rest.

**Landing, as it works now:** `node <program clone>/projects/platform/tools/land.ts --away` from the
githost clone, on project/platform's current copy (it refuses a copy run from elsewhere, and swaps in
the current one if the clone's is stale). It runs the change check and the web checks for the pages
the change reaches on GitHub; a change reaching index.astro runs the whole web suite (~7 min). Merge
conflicts in tests/web/budget.ts and run.ts are left to you: take main's lines, keep your additions.

**Next:** look at the click-through's pictures from main, and send them to design-chief; then the 390 places
below; GraphQL `Repository.refs(query:)` for branch search when GraphQL has refs. Unchecked still:
`pulls.merged_oid` for queue-landed merges; R1's "Assigned to you" with due dates.

## Parity row #24: batches 2–3 onto today's main (repo-pages, 2026-12-17 night)

The earlier work (proposal/repo-pages/three, ci-cancel, ended/githost/repo-pages/*) was 292
commits behind main and merged with three conflicts. Rather than merging it whole, I took it
over piece by piece onto main, judging each against today's design:

- **Taken as built:** the phone Code menu, wrapped diff lines keeping their indent, branch
  search ("Search branches..."), canceled checks counted in the roll-up (gray stop where
  only canceled checks fail), why a run was canceled (ci migration 0030-cancel-why), the Releases empty state, the code-box fade and tag chips, and the Overview
  and /repos rework (main's /repos already sorted by push; kept main's wording there).
- **Not taken, and wrongly:** the commit page's weight work (DiffTable, deferred loads;
  795e0b4ee9). Main folds long files, but a folded file's lines are all still in the page
  (Diff.astro's `<details>`); only a file past the diff budget is left out with "Load diff". So a
  big commit is as heavy as before. To do, below. The OnIt rework is the issue page's, which is work-pages',
  and status-prose has since changed it.
- **"Landed in" names the pull request.** Merges now come from the merge queue and pull
  requests, so a commit a merge landed names the pull request that merged as it ("#123",
  read in the Repo DO from pulls.merged_oid: one local read, no subrequest), else "merged
  in <short sha>". On a phone the sha is left to the check mark, which links the merge's
  checks.
- **Fixed in the engine:** with merges hidden, the main-line side of a merge (its first
  parent and everything behind it) was also said to have landed in the merge. Now only a
  merge's other parents, and their history down to the line, are. That's the engine test
  `log_leaves_merges_out_when_asked`, with a two-commit side.
- **Branch search reads the existing page read** (code's branches with `q`). Architect's
  answer was GraphQL `refs(query:)`, but githost's GraphQL has no `refs` yet, so serving
  the filter there is owed: when Repository.refs lands, it takes `query` and the page can
  read it.

**Where it stands (2026-12-18).** Row #24 is on githost main at 77c435aeb0. It isn't done: nobody
has used the pages in a browser yet.

- Read against main after the merge: every line this stack added outside tests/parity is there.
- On that commit, run here: web's types, the parity record (gaps) and budgets pass. The page tests
  (apps/web/test/ui.test.ts) and the browser suite aren't through yet.
- **ci/0030-cancel-why waits on a read of the deployed data.** An older backup of githost.ai has a
  ci migration 30 recorded already. A repository with that record would skip this one, and the run
  page and Actions read its columns. It must not be deployed before that's known; if it's so, it
  takes a number above anything recorded there.
- Next: the pages signed in on the shared :8823 at 390 and 1440, light and dark, with a scratch
  repository under harbor whose run is canceled while queued. Then parity rows #24 and R1.
- The first full run (628c0ed690) was red in five suites. Four reds were this stack's and are fixed:
  the status line's byline skip (per line, and a wrapped paragraph too), the ci roll-up test's
  `canceled: 0`, the web mock's `canceled: null` (Actions answered 500 without it, which also failed
  axe), and the parity record's line numbers (scripts/parity-repoint.ts).
- Its test:system and test:web reds weren't. All 630 subrequest-bound violations were the row
  meter's `rows` span being counted, and test:web's was /standing's budget; main has since fixed both.
  Kept tips' failures (tests/system/kept-removed.test.ts) are red on main at 4eaede09d4 too.
- apps/repo/test/code.test.ts makes one seal in beforeAll, so on a loaded machine (about 4 s a test)
  its second half fails with "The seal has expired". It's load, not the code: run it on GitHub.

Next: use the pages signed in at 390 and 1440, light and dark, on a githost running main with the
stack. harbor/host in the seeded team has merges, branches and no releases; a canceled run has to
be made there, by canceling one while it's queued. Then parity rows #24 and R1.

What this rests on, unchecked: that pulls.merged_oid holds the merge-queue's merge commit
for a queue-merged PR (if it holds the PR's own merge instead, queue landings say "merged
in").

## Next, in order (2026-12-18)


1. **Use row #24's pages signed in** on the shared :8823, and fix what's wrong on main.
2. **Activity page** (githost feat/repository-activity, not landed): the ref log at
   `/<owner>/<repo>/activity`, the address GitHub uses and the REST route already has. Restoring a replaced
   tip, removing one for good, Remove a commit, one ref's history, "Show all refs" and paging by `before`
   are all on it. `/log` and the pages under it redirect, query kept, because pushes' messages and comments
   link there. feat/repository-activity-page is work-pages' earlier version, left as it was.
3. **Places to look at 390** from design-system's second pass (ee8cc56ce6), read against main
   77c435aeb0 by its code only; look before changing any:
   - Actions: do the status tabs wrap onto a second line? Is a filtered branch name cut in its field?
   - A run: do the summary's facts line up from row to row, and does a long branch name fit? Are the
     lines between stages visible in both themes? (repo-actions is changing this page: agree first.)
   - Page headers: do the actions sit between the title and its description when they wrap?
   - Already on main: a settings sheet's foot note on its own line, no second ring on a confirm, and
     New repository's owner / name on one line (main's own version of it).

4. **A folded file sends no lines** (githost fix/folded-diffs-load, not landed): it says why it's folded and
   offers Load diff, filled in place from the page that shows that file alone; without script it's a plain
   link. Files folded only for room load one at a time as they near the screen. The first automatic load that
   fails stops the rest and leaves the links, because each load is a page view and a stranger has 60 a
   minute; only a load somebody asked for may move them to another page.
5. **Lists show what's current first, and say when they stop** (githost fix/picker-recent-branches, not
   landed). The pickers took the first 100 refs by name, and Branches and Tags the first 5,000, without
   saying so. Now `GET /refs?order=recent` gives the default branch, then refs moved in the newest 1,000 ref
   log rows, then the rest by name: a bounded read, where sorting every branch by its last push would cost
   more with each branch. Typing in a picker whose list is short offers a search of every branch. A repository whose last 1,000
   log rows don't reach a branch still lists it by name, so a quiet branch can be past the cut. Commits and
   Actions page newest first (read in the code, not tried with hundreds of rows).

These three are on one stack for their tests. None has been used in a browser.

## What's planned on these pages, and why (repo-pages, 2026-12-18)

My pages are the repository Overview, the code views (tree, blob, blame, commits, commit, compare,
branches, tags, releases, search), Actions and the ref log.

- **Ref log and the Overview's Recent activity read the activity route** (architecture PLAN 9):
  `GET /repos/{o}/{r}/activity` with `activity_type` and `ref`/`actor` filters, plus who it was for
  and which run. Restores, removals and kept-tip expiry are activity types of their own. Why: an
  agent and a person then read the same list, and leaving out bookkeeping refs becomes a query on
  the route, not a filter only the page has (`workRef` today).
- **Kept tips and `ended/…` branches are one thing, "archived refs"**, as the API already says. The
  page uses that word and no other.
- **Removing a commit for good** stays, and moves from Code › Ref log to Settings, beside the other
  acts an admin takes on a repository, since it's destructive and admin-only.
- **The Overview's record cards** (status, projects) are views of the repository's files, and stay.
  Where the Overview shows a folder's board and the repository also links a Project, it shows the
  Project's view instead, so there's one board to keep.
- **The run page's cancel reason** (asked by / replaced by a newer run / its merge group went) is
  worded from the one reasons table, so every page says it the same way.
- **What a page asks of Repo, an agent can ask too.** The branch name filter and commits without
  merges read Repo directly today. They should also be served where agents read: branch names
  through GraphQL `refs(query:)` (substring) and REST `git/matching-refs` (prefix), commits without
  merges through commit search's `merge:false`. GraphQL has no `refs` yet, so that part is owed.

## What each page is for, and what changed

- **Repository overview.** Its reader wants what the repository is and where it stands. It opened
  with "No status yet" and "No projects yet" blankslates (and "No recent notes" further down)
  before any content. Now the root leaves out what isn't written, and with no STATUS.md the README
  leads. A project page keeps its Status section (a project is a folder that holds one).
- **Issue page.** "NEXT · Assigned to X" repeated the sidebar under a label that didn't explain
  itself. Now under the title: what each agent said it's on about this issue, in its own words
  (newest per agent, up to 4, with its assumptions), from the Said aspect: journey 2's one step
  from a status to its issue and back. "Assigned to you" and a linked pull request stay as bands.
- **Commit page.** Every file now folds under its own head. Over 250 lines, past 600 open lines,
  deleted, or a lockfile: folded to start. Shared with compare (Diff.astro); the PR's Files
  changed uses collab's FileDiff and doesn't fold yet.
- **Person page.** ProfileLayout lit "Agents" for people. Now only an agent's profile does. The
  one-number "Recent work" tally is gone for people; the feed leads.
- **Run page.** The title is the run's display title (commit subject / PR title), with the
  workflow and run number under it. "waits for its concurrency group" → "waits for another run
  to finish" (full reason on hover). The API card is a quiet line after the jobs.
- **A default branch that isn't there** (githost/selfhost-check: default main, never pushed): the
  Overview and Code say so, list the branches there are, point an admin to Settings; About says
  "not pushed". Read from the branches the side column already reads (no new subrequest); said
  nothing when that list is capped. The root fix may be platform's: how selfhost-check got a
  default that names no branch (the API refuses to set one, and git refuses to delete it).
- **Person and org pages moved to settings-pages** (design-head, 2026-12-17); my person-page
  pieces land in this batch, the org page is theirs.
- **Org page.** Not changed: githost has no archive, so "scratch" isn't a fact the page can
  read. The honest fixes are data (an org description; deleting scratch repositories) or GitHub's
  archive; asked design-head.

## 2026-12-17 afternoon: batches 2+3 landing together; the commit page's weight

- land4 (batch 2) died with the machine. Batches 2 and 3 are landing together from
  repo-pages/three as land6. land5 failed on apps/api/test/fakes.ts, which lacked the new CI
  fields `canceled`; that's fixed now. To land, the landing clone's repo-pages/two was reset to
  three. land.ts commits its own parity repoint, so expect divergence after a failed run.
- **Commits hides merges by default** (`git log --no-merges`). What a row says about the merge that
  landed it is at the top of this page.
- **GitHub's strings.** The branch filter now reads "Search branches..." (checked on github.com).
  github.com's commit page is React, so its fold wording isn't in the HTML. "Large diffs are not
  rendered by default.", "This file was deleted.", "Some generated files are not rendered by
  default." and "Load diff" come from memory.
- **Commit page weight (design-head's ask, journey 5).** Measured live at a0f50309 in WebKit at 390:
  281 KB HTML, 4,523 elements, response at 797 ms, DOMContentLoaded at 2,243 ms, a forced
  relayout 107–168 ms. That commit has only 6 files and 386 rows. The weight is per row,
  ~580 bytes and ~10 elements each:
  - the marker: two spans, + and an sr-only word;
  - an Astro scoping attribute on every tr and td;
  - a span on every punctuation token (`t-p`, `t-v`), which content.css doesn't color;
  - `style="--ind:0ch"` on every row.
  - `content-visibility: auto` on `.file` cut the relayout to about 30 ms in an injected test.
    It isn't used, because jumping to a fragment over estimated sizes is a risk in WebKit and I
    haven't checked how WebKit handles it.
- What's in progress (on three, not landed):
  - Markers are drawn by CSS, `content: "+" / "added"`, only when the cell is empty, so collab's
    FileDiff is unaffected.
  - Rows live in a style-less DiffTable.astro, so they carry no scoping attribute.
  - Hl spans only the token kinds that have a color.
  - `--ind` is set only when the line is indented.
  - The diff CSS selects rows by class instead of `tr:has(> td.mk)`.
  - A folded file whose diff can load alone isn't sent at all. It shows GitHub's reason and
    "Load diff", which Layout.astro's script fills in place from compare's `?file=` page; a
    failed load falls back to plain navigation.
  - Files folded only for room load as they come within 800px of the screen. Large, deleted and
    generated files wait for a click.
  - A file shown alone never folds.

## Scope (design-head, PAGES.md)

Mine: the repository overview, code (tree, blob, blame, commits, commit, compare, branches, tags,
releases, search) and Actions. The issue page's three items land here, then the issue page
is work-pages'.

## Next, from walker's walk at a0f50309 (projects/design/notebooks/walk.md), worst first

1. 390: repo tabs and a second clipped Code bar. **Done (batch 2, landing):** on a phone the Code
   views are one menu, and the repo tabs close up.
2. Commit diff at 390: gutter and lost indent. **Done (batch 2):** wrapped lines keep their
   indentation (`indentStyle` in lib/diff.ts), one line-number column. FileDiff (PR diff) is
   work-pages': they can add the same `style={indentStyle(l.text)}`.
3. Branches at 820. **Done (branch repo-pages/branches, next land):** a name filter read in the Repo
   DO (`RefsSql.selectContaining`, case-insensitive substring past refs/heads/, before the engine's
   page), numbered pages, a name column that takes what's left and ends in an ellipsis, author as
   avatar between 40 and 64 rem, and no "—"/"no PR" lines on phone cards.
4. Canceled runs. **Done (same branch), web side:** a run where no job started says so and how long
   it waited; Re-run failed jobs only where a job failed (or was canceled after it ran); the list
   says "Canceled after …" and "Queued …". **Open:** githost records no reason for a cancel (a
   newer run of its concurrency group replaced it, or a person); the page can't say which. That's
   the CI aspect's to record (ci-cancel-ops.ts); asked design-head who owns it.
5. Releases' empty state. **Done:** says what a release is; a writer gets `gh release create`, a
   reader the tags. Assumes `gh release create -R` works against githost (docs say so; unchecked).
6. Commit header. **Done:** author = pusher → one line ("planner for ines wrote this 9 h ago and
   pushed it to main 1 min ago · verified push · session"); relative times with the moment in the
   title; addresses only in titles. Checks run by githost say so once in the summary.
7. Long lines and tag pills. **Done (in the land running):** code boxes (.file .body, search's
   .sr-code) fade at the right edge while there's more to scroll, via a scroll-driven animation of
   a mask (Chrome and WebKit both support it; Layout's script marks the box elsewhere). Tags: the
   page's `a { display: inline-block }` beat the chip's inline-flex, so its ellipsis never applied.
8. Merges fill Commits. **Done (repo-pages/three, next land):** the engine's log takes `noMerges`
   (walks through merges, lists none; each commit a skipped merge joined carries `landedIn`).
   Commits hides merges by default ("Show them"), and a commit shows its landing's check mark,
   linked, with "landed in <merge>" (design-head asked that hiding merges hide nothing needed).
   Caveat: in a GitHub-style merge, the base side's tip also "landed in" the merge.
   Blame "one agent as two": not reproduced yet.
10. CI (plat-actors' aspect, platform-lead said make it and send for review): commitStates counts
   `canceled` among failing, so Commits shows a gray stop where only canceled checks fail; ci_runs
   keeps why a run was canceled (person/replaced/group, migration 31), shown on the run page.
   On proposal/repo-pages/ci-cancel, sent to plat-actors.
   Short SHAs: platform-lead gave them to plat-git.

9. (walker, #393 at 17f0fb9b) "What they say they're on" was ~1,400 px at 390. **Done (landing):**
   one line per agent opening to the whole status, backticks as code, no assuming. work-pages' /3
   folds the same thing: whichever lands first stands (told work-pages).

Batch 1 (c02a20b9) judged live 2026-12-17 ~10:00: selfhost-check's Overview names the missing
default and lists its 4 branches at 390 dark WebKit and 1440 light Chrome; #392 signed out at 390
ends its conversation with "Sign in to comment" and no stray rail; the OnIt length is item 9.

Also found: `/commit/<short sha>` 404s unless the short SHA is a ref's tip (resolveRef's
ABBREVIATED looks only at ref targets). Resolving any abbreviation needs the engine's object index:
platform's or the engine's, not done here.

## Found on the way

- **Agents with a grant lacking `metadata` got 404 on Overview, Code and People** (signed in on
  the web). The Tenant's refusalWithin didn't imply metadata read, which claims'
  permissionsOfToken says is always held. speed landed the fix (repoId-scoped; rev-auth passed it);
  I dropped my own.
- **standing/caught-up.ts had no budget ceiling**, so land.ts's unit check failed for every lander;
  I added one (3) and told back-page.

## How I judge

`shots/shoot.ts` in my folder: Playwright at $GITHOST_PLAYWRIGHT (connect to the bare ws URL;
`/chromium` answers 400), signed in through $GITHOST_SIGNIN.
