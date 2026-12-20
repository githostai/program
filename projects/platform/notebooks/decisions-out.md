# decisions-out: taking the decisions mechanism out of githost

decisions-out, 2026-12-17/18. Branches on githost: `held-run-notice`, then `refactor/no-decisions`.

## Why

githost had a "decision" object: asked of someone, delegated (at most three hops), taken back, decided.
Everything it carried has a simpler home that people already know: a review request, an assignment, an
@-mention, a comment, a required review. Two ways to ask for the same thing meant two places to look
and two sets of rules to learn, so the second one goes and nothing is built in its place.

**Handing a review on** is requested_reviewers: ask the next person, then withdraw your own request. In
that order, because a refused new reviewer must not leave nobody asked. Where each half is:
- MCP: update_pull_request `reviewers`/`remove_reviewers`, on main (0529e89f45).
- Web, the pull request's sidebar: the Reviewers control, on main.
- Web, the review form's "Request a review": on main (70648b66e1).

## What went

- **Repo Domain:** the `decisions` aspect (src/decisions/: ops, rules, routes, http, client, feed,
  actor, sql), its routes and queued `decisions/sweep`, and every hook into it:
  - pulls: a review request no longer asks a review decision, and a review no longer settles one.
    `reviews.delegated_by` goes, and so does submitReview's `delegatedBy` parameter.
  - merge: auto-merge no longer checks that a merge decision holds (merge/auto and merge-path), and
    `auto_merge.decision` goes.
  - merge queue: a moved head or base no longer reopens a merge decision.
  - CI: a held run no longer asks a run_approval decision. Approving keeps the author rule, now
    `CiDispatchOps.isAuthorSide` (the old `DecisionsRules.isAuthorish`, unchanged). `changeOf`
    returns only the author.
  - issues: closing no longer withdraws decisions. `mustReach`'s `people` mode goes; only
    `mustAssign` is left.
  - packs: "an open decision" is no longer a holder of a commit (holders, reclaim, removal).
  - events: the `decisions.*` types and their `issues` permission area. The `decision` timeline
    item type goes too.
  - export/restore: the tables, `delegated_by`, and the `askedBy`/`holder` keys.
  - DirectoryPort `ended` (only decisions used it), and the Tenant's `people` flag on
    POST /reach/roles.
- **Inbox Domain:** its `decisions` list, `POST /feed`, `GET /decisions`, `GET /decisions/repos`,
  the stream's `inbox/decision` items, and the replication outbox's DecisionItem.
- **Notification reason `delegated`:** gone from Inbox.Reason, slots (kind, priority), threads'
  participating list, push copy, inbox-addressed, notify-record's TOLD_REASONS,
  github-shapes (tier and summary) and the plugin's register.ts tiers.
- **api:** rest/decisions-ops.ts, `/api/v3/repos/:o/:r/decisions[/:id]` (GET, POST),
  `/api/user/decisions`, packages/rest/src/decisions.ts and its export, rest events' decisions area,
  GraphQL `PullRequestReview.delegatedBy`, and strangers' `delegated_by` scrub.
- **web:** Home's "asked of you" cards and at-work's decision cards, both with their reads; the pull
  request page's held-decision read; ReviewForm's `decision` prop and its DELEGATE choice (Approve,
  Request changes and Comment stay, gated by role); collab-forms and pull-writes' decision writes;
  the timeline's `decision` kind; lib/api.ts and lib/inbox/read.ts decision types and calls; the
  removals page's decision holder. team-pages took /agents' own reads out on main (cf10d9646b).
- **docs/suites:** docs/api/decisions.md and every mention elsewhere, four changelog posts about
  decisions, tests/api/delegation.ts, decision checks in tests/api/ci.ts, and the unit tests. Parity:
  49 authority rows set to `declined` (A-26, A-35, A-108–110, A-234–254, A-492, A-550–566,
  A-608–612) rather than deleted, because parity.ts's record is every check the old gateway made.

## Migrations: the files that made the tables are gone (2026-12-19)

A new repository makes no decisions tables. Three entries clear what an older one holds, each under an
aspect name nothing had recorded, since a drop numbered within `decisions` would have to follow files that
no longer exist:
- `decisions-gone/0001` drops the tables, with `IF EXISTS`. A Repo and an Inbox run the same file.
- `merge-decisions/0001` drops `auto_merge.decision`, and `pulls-decisions/0001` drops `reviews.delegated_by`.
  They stay apart: a restore remakes a table from the aspect that made it and reruns the aspects that only
  change it, so one entry altering both tables would fail when only one of them is remade.

They go too, with the two old column adds (merge/0002, pulls/0003), in floor-schema's fold of the migrations.

**A backup names the code's own list** (`migrationKeys`, packages/lib/src/migrate.ts), for repositories and
Projects. It used to name all its object had ever recorded, and a restore refuses a name it doesn't know, so
removing any migration would have made every later backup unrestorable. Two tests record a migration the code
doesn't have, export, and restore.

## Held runs: the notice that replaces the run_approval decision

`held-run-notice`, landing before the removal. A fork's run that waits for approval used to
ask `holdRun`'s owner id. For an organization's repository that is the organization's own account, so
nobody heard (docs/api/decisions.md said its first admin or writer did, which was wrong).

- It tells the people who administer the repository, by GitHub's reason `approval_requested`: at most 20,
  never an agent or an organization. Not every writer, so a large team isn't all asked at once; any writer
  can still approve.
- The ask is on the pull request, so several workflows and pushes are one line, and its page has the
  "Approve and run" button. One approval clears it for everyone told.
- The people told are kept on the run (`ci_runs.approvers`, the `approvers` aspect's column), so the approval reaches the same ones even
  if who administers has changed.
- Closing the pull request settles it too: it stops waiting for everyone told, for each held run of its head.
  Reopening needs nothing, since the new runs ask again. A held run can't be canceled (its status is already
  completed, so cancel answers 409).
- Walked on GitHub's machines, for a person's repository and an organization's: each administrator hears once,
  a writer and the author aren't asked, approving starts the run and clears the line for all, and closing a
  second pull request clears its line.

## Assumed, not checked

- Nothing outside githost's own code reads `delegated` notifications or `decisions.*` events (no
  webhook carried them: docs said so).
- `commits-ops.ts`'s "what a decision made here" comment and mcp's session 0001 comment aren't about
  the mechanism. The second is a shipped migration's text, so it stays anyway.

## Where it stands

- **The removal is on main** (8d25f8a91b) and live on githost.ai. Types, the migration, export, restore and
  Projects backup tests, the web tests and the webhook shapes passed before it landed. The repo, api and mcp
  suites were still to run; they're running on GitHub on the commit after it. Rows per use weren't
  compared: the lead waived it, since removing code can't make a use cost more.
- **The held-run notice** is live. Nobody has seen it ring on githost.ai, since setting one off would ring a real person.
- **"lee passed their review to kim"** replaces two rows on a pull request's timeline (`foldPassed`,
  apps/web/src/lib/entries.ts). inbox-page has the waiting run in Notifications and on Home.
- **merge/compute** (on main at 2dc1cb19c9): no `overlaps` check run for a head with
  nothing to say, and a compute stops before the engine when its answer stands. Below.

## merge/compute's rows (2026-12-19)

The message's own statements after a push to a pull request's branch, in a test against a stand-in engine, on
real Durable Object SQL. Queueing the message and deleting it aren't counted.

| | Before | After |
|---|--:|--:|
| Nothing overlaps | 23 W / 98 R | 7 W / 47 R |
| One other branch overlaps | 23 W / 100 R | 22 W / 101 R |

- The 7: the overlap row 3, the entry for the owner's lists 2, the stored check 1, the pull request's facts 1.
- With an overlap nearly all of it is the check run on each new head: suite, check, indexes, event, and the lists again.
- A head that moves away and back keeps its stored mergeability but loses its size, so "computed" must look at
  both. A test found it.

## The walk when a base moves (on githost main at f72526e5d, 2026-12-20)

The rules are MECHANISMS.md §5, "When a base moves". The engine's half, `base-moved`, is on main (0c30cb343d).

- **One row per base holds the whole walk** (`merge_walks`): the tip covered, when that walk began, and the one
  under way. The message only wakes it, so two walks of one base can't run over each other, and a push during a
  walk is the next walk.
- **Nothing is written for a pull request that keeps its answer.** A stored check stands when it was made at the covered
  tip, or stored before that walk began. A walk deletes every check it doesn't leave alone, so one that's left is one it looked at.
- **The engine says whether the move was a rewrite.** The push's own `forced` flag is often unset on an unprotected
  branch, and unset counts as forced, so going by it would have checked everyone on most pushes.
- **A kept "fast-forward" is read as "clean".** A strict rule takes "fast-forward" to mean up to date with the base.
  Kept after the base moved, it would have let a stale branch past that rule. The design hadn't named this.
- **Renames.** A merge follows them, so a pull request's result can depend on files that aren't its own. hooks-overlap
  found it by reading. `renames_matter` (merge.rs) is asked at both tips: the new one for a rename just made, the old
  one for an answer worked out while a folder was away.
- **Auto-merge turned on during a walk** found no current check and waited for nothing. An attempt now asks for one.
- **Left, and written in merge-walk.ts:** a rebase that replays an edit later undone; a team remade under its old name.
- **Measured** on the rows world's push to a base with 48 open pull requests, 3 of them on files it changes:
  722 R and 79 W whole. Of that, 260 R is the walk's look at the 48 (about 5 R each, against the design's 3) and
  148 R the 3 computes. Before the walk the same push was held at 3,900 R and 372 W, a compute for each of the 48.
  The hold is now 870 R / 95 W (tests/system/rows-world.ts). An earlier figure of 287 R "before" was a short
  window that missed the computes queued after the push; rows-actions.ts now waits like the hold.
  A step looks at up to 100 open pull requests (`WALK_PAGE`), with one engine call per page.
- **The fold dropped `merge_checks.base_oid`** (issue-commits' migration), so about 150 tests failed when the walk
  was rebased onto it. It's added again in `check-base/0001`, an aspect that makes no table of its own, so a restore
  that remakes merge's tables replays it. Put in merge-walk's own migration, the restore test caught it: an aspect
  that makes a table isn't replayed.
- **`merge_walks` isn't exported.** A restore starts one walk per base with no old tip, so every open pull request is
  computed once. Read by floor-schema and codespaces; architect agreed.

**Testing it.** Passing at the first try proved little, so each rule was taken out in turn to see whether a test failed.
The second one tried had none. Two things cost time: `tsc -p apps/repo` leaves the tests out (`-p apps/repo/test`
checks them), and switching branches under a running cargo build tests the wrong code.

**A push loop must stop when its rebase does.** Mine went on after a conflict and pushed the first of two commits by itself.
Later, a command chained after a stopped rebase amended main's merge commit with a conflict marker in it. The push
was refused, but since then each rebase is a command of its own.

## githost/githost#318, pull requests into a deleted base (on githost main at 8b7d00496, 2026-12-20; issue closed)

If the deleted branch was the head of a merged pull request, the ones into it move to that one's base. Otherwise
they close. The timeline says why, and the people on it are told. `merge-base-gone.ts` does it, from the walk a
deletion already wakes.

- **The merged pull request must have merged the commit the branch was at when it was deleted.** The first version
  matched the branch's name alone. A `develop` merged last month and worked on since would have moved its pull
  requests to `main`, unmerged commits included. reach-review found it by reading; all my tests deleted right after merging.
- **Branches deleted one after another are followed** (20 at most) to one that's still here, with the same check at each.
- **Any new base now tells people,** since it dismisses their approvals.
- **Reopening is refused while the base is gone.** A closed pull request can't change its base, so pushing the branch
  again is the way back.
- **`delete_branch_on_merge` no longer keeps a branch that others are into.** So merging the bottom of a stack dismisses the
  approvals above it and can turn off auto-merge there. Next step: keep both when the change itself is the same,
  which has to compare the two diffs.
- **Rows:** about 120 read and 34 written for each pull request, so a step takes 5 to stay within what `merge/base` declares.
- **Not covered:** a base deleted before this lands wakes no walk, so its pull requests stay open.

**The walk's rules, taken out one at a time on GitHub:** 28 of 29 were caught by a test. The last, an early check for a
waiting auto-merge, was redundant (a later check covers it), so it's gone.
