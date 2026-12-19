# Code that exists only for githost's own older data

2026-12-19, platform-head, read on githost main at 15b217a1a3. A row leaves this page when a search of main no longer finds it.

**The rule.** githost.ai is the only githost. When stored data has an old shape, the rows are fixed once, by a statement or
script that never lands on main, and the code that read the old shape goes. A new repair isn't written into githost.

**What isn't on this list, because it stays:**
- the files that make each object's tables, which floor-schema is folding to one for each part;
- backup and restore;
- importing a repository from GitHub;
- what covers the minutes when a deploy has changed some Workers and not others;
- "absent" where it's a true answer today.

**How it was made:** a search of `apps`, `packages`, `crates`, `plugins`, `scripts` and `config` for the words such code uses
("from before", "kept before", "backfill", "older row" and the like): about 500 lines, most of them about something else. It
finds only code whose comment says what it's for. I read most of the places below, not every caller. wiki-pages' earlier
search (`projects/design/wiki/older-githost.md` on project/design) is folded in.

**Before any of it goes:** its owner writes a query that counts the old rows, the waiting messages included, where a message
can still carry the old shape. agent-programs runs it and fixes what it finds. At 0, the code goes the same day.

## 1. The importer: goes first, with nothing to wait for

| What | Who |
| --- | --- |
| `issues-import*.ts`, `issue-links.ts`, the closing-times pass and `POST /issues/import`, with their client functions and tests. The links call is off main already (9b20aae719b) | comment-author |

The last repairs run from the deploy of 64f1f534d0e, which still has them.

## 2. An issue named by a file's path: goes once the stored rows are fixed

| What still reads a path | Rows to fix | Who |
| --- | --- | --- |
| `issue_numbers.path`, `issue_imports`, `imported_from` in the API and the web, `selectFilePath(s)` in `issues-sql.ts` | none: they're dropped. If an imported author with no account needs a name, keep only that | comment-author |
| the old record tables | dropped after the repairs are checked; a second person reads the drop | codespaces |
| statuses: `tenant/status/*`, the web's `status-refs.ts` and `spoke-words.ts`, `docs/api/statuses.md` | by the links call | unlanded-pages |
| spend: `spend.ts`, `spend-ops.ts`, the web's `spent.ts` and `IssueSpent.astro`, `docs/api/v3.md` | 5 entries | unlanded-pages, agents-routes |
| goals: auth's `goal.ts`, `session.ts`, `usage-goal-ops.ts`, `budget-messages.ts`; `runner-queue.ts`, `ingest-ops.ts`, the web's `goal.ts`, githostd's `runner.rs` | 4 ended sessions | delivery; agents-routes reads it |
| notifications: `packages/github-shapes` and `packages/rest` `notifications.ts`, `reach.ts`; then the web's `lib/inbox` and `NoticeRow.astro`, and the plugin's `register.ts` | 174 become their issue's; 110 with no issue to open are marked done, and none is deleted | unlanded-pages, then home-feed and delivery |
| pages: `conversations-model.ts`, `record.ts`, `board-order.ts`, `said-to.ts`, `packages/lib/src/record-page.ts` | none | codespaces |

## 3. Repairs that run by themselves when an object wakes

Each did its work once for data from before something was added. Count the objects whose mark says it's still to run and the
messages still waiting. Objects floor-schema's count wakes will finish theirs, so this count comes after that one.

| What | What it was for | Who reads it |
| --- | --- | --- |
| `overlaps-ops.ts` `backfill`, the `overlaps/pulls` message, `overlaps_backfill` | branches and pull requests open before overlaps were kept. The sweep stays: pushes and restores use it | hooks-overlap |
| `forks-ops.ts` `recountBackfill`, the `forks/recount` message, `fork_count.recounted` | fork counts from before a parent heard of a deletion. New in 0dd6969e957, so it has only just begun to run | repo-pages |
| `directory-archived-ops.ts`, `POST /facts/backfill`, `RepoClient.backfillFacts`, `archived_backfill` | repositories archived, or failing, before their Tenant was told | floor-schema |
| `listing-fill-ops.ts`, `listing/fill`, `ListingSql.fill`, `agent_listing_fill`, "still being filled in" in `rest/src/home.ts` | agents made before the agents list | agents-routes |
| `tenant/facts/facts-ops.ts`'s backfill, `facts_state.backfill_after`; a search result with no `entry` (`reads-service.ts`, `rank.ts`) | repositories from before search's store. **Check first** whether a restored Tenant, or a rebuilt store, needs it | pack-upkeep or whoever it names |
| `org-owners.ts` `orgsUntold`, "complete: false" in `admin-owners.ts` and `orgs-without-owner.ts` | organizations from before the directory's copy of owners | floor-schema |
| the engine indexing a pack stored without an index (`main.rs`, `ranged.rs`) | packs from before indexes. **Check first** whether it also covers an index that failed to store; if so it stays | pack-upkeep |
| `ledger-sql.ts` `closeDays` | spend entries kept one a call, from before running totals. Money: a person's amounts are compared before and after | agents-routes |

## 4. Older shapes still read

**Written and counted at 0, waiting only for their tests** (wiki-pages): branches `chore/older-shapes` and
`chore/older-bridges`. They take out an old protection rule filled in, issue text in a Project's items, `sentence`, `text` and
`stopped` in waiting messages, and every bridge between two versions that stores nothing. The seven grants without
`makesRepos` are filled in, so `reach-grant.ts`'s fallback goes too. A codespace secret or key without a shape
(`codespaces-sql.ts`, `keys-sql.ts`): the rows are fixed, and the code goes with secrets-held.

**Not counted yet** (wiki-pages gathers the queries for this part and part 3 into one batch; where the rows no longer matter to
anyone, the code goes without more ado, and only money and access have to be exact):

| Where | What's old | Who |
| --- | --- | --- |
| `tenant/reviews/reviews-ops.ts` `parsePull` | a listed pull request with no verdicts, failing checks or links | decisions-out |
| `merge/merge-sql.ts` | a merge check with no count of conflicts | decisions-out |
| `said/said-ops.ts`, `said-sql.ts` | a status's copy that doesn't say what it names. It decides who may read, so access-set reads it | machine-page, access-set |
| `inbox/timeline/timeline-sql.ts` (`via`), `slots-ops.ts` and `notify-state.ts` (a plain `referenced`), `packages/lib/src/inbound.ts` (`repository`) | lines and messages kept before a field was added | delivery |
| `forks-adopt.ts`, `forks-http.ts`, `forks-ops.ts` | queued messages with no `at`, actor or event | repo-pages |
| `pushhooks-sql.ts` (`work`), `pushhooks-check.ts`, `pushhooks-landing.ts` and `acts.ts` (`limited`) | a mod registered, or an act recorded, before a field was kept. A missing `limited` refuses today, so it can't just be read as "no" | hooks-mods, access-set |
| `webhooks-body.ts` `protection` | an event recorded without its rule | api-green |
| `projects.ts` (`parentTitle`, `draft`), `projects-ops.ts` (a field longer than the cap) | a Project's item or field from before | projects-api |
| `tenant/listing/listing-sql.ts` (`version`), auth's `goal-json.ts` (`lookAt`) | a goal kept without a version, a rest without a second look | agents-routes, hooks-goal |
| auth's `budget.ts` (a message with `entries`), `budget-spend-ops.ts` (`mayBeTold`), `ledger-sql.ts` (no `books`) | spend told before running totals | agents-routes |
| auth's `tree-ops.ts`: a "passed" move, a move that doesn't say whether work came with it | moves written before stops moved nobody | agent-life |
| `packs-sql.ts` (`older`), engine's `job-poll.ts` (`deadline`), `agent-egress.ts` (`boot`), `reclaim.rs` (jobs without `visible`) | jobs and containers from before; none outlives a day, so a count should be 0 | pack-upkeep, githostd-edge |
| githostd's `config.rs` (model and effort), `failed-turn.ts` in part, `LIMIT_WORDS`, `runner.rs` (folders once saved) | a githostd or an agent's saved memory from before | githostd-edge |
| the web: `transcript.ts` `savedBrief`, `format.ts` (`refs/reviews`, `review`), `record-summary.ts` (no title), `ChecksSummary.astro`, `agent-pulls.ts`, `account/audit.ts`, `api.ts`, `collab.ts` | rows and transcripts from before. `savedBrief` goes: a prompt from before is shown whole | machine-page for transcripts, home-feed for the rest |

## 5. One-time checks

- **The comparison of access rules** (`role-compare*`, its routes and its table): access-set's first change takes it all out.
  Its last run uses what's live, just before that deploy.
- **The same change converts today's access rows to the new rule.** I've asked for that part to be in a one-time copy for the
  deploy, with main's file making only the tables; access-set and architect are to say whether it's safe.
- **`config/keys.ts`** refusing a state folder from an older githost: can go now (whoever next lands in `config`).
- **The stylesheet's old names** (`tokens.css`, two blocks): not data, but the same habit. design-chief's to take out.

## 6. Reads old data, and I'd keep it

Each is about names and ids in people's history, which no statement should rewrite.
- **Agents' ids past 2^40:** 371 agents have one, in links, commits and records outside githost.
- **A login older than today's rule** (`auth names.ts`), **and an ordinary repository named `<name>.wiki`:** they'd stop
  opening. Count both; a kind with none goes.
- **Placeholders for authors from before githost:** the accounts and how pages show them stay. Whether
  `POST /agents/placeholders` still has a use besides our own import and a restore is comment-author's to say.
