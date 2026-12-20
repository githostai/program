# Counting githost's own older data: one batch, one run

2026-12-19, for parts 3 and 4 of [code-for-old-data.md](../../platform/notebooks/code-for-old-data.md) (project/platform). Each
query only reads, and answers one row of numbers: no names, ids or contents. Add the rows up by kind of object. **Run it once, after
floor-schema's wake-up,** which lets the repairs finish by themselves. Where a number is 0, its owner takes the code out the same day.

**If one fails with "no such table" or "no such column",** that object hasn't run its migrations yet. Count it apart.

**Tried on** tables made by main's own migrations at 5d277551f4, in SQLite, not in `workerd`: every query runs, writes nothing, and
counts an old row and not a new one beside it.

**Two start at 1 in an object that hasn't woken since:** `forks_to_recount` and `listing_to_fill` are marks their migration makes and
the first wake clears. Above 0 after the wake-up means an object that didn't finish.

## The directory (D1)

```sql
-- directory
SELECT
  (SELECT count(*) FROM org_owners_told WHERE at IS NULL) AS orgs_untold,
  (SELECT count(*) FROM accounts WHERE login GLOB '*[^A-Za-z0-9-]*' OR login LIKE '%--%' OR login LIKE '%-' OR login LIKE '-%') AS older_logins,
  (SELECT count(*) FROM repos WHERE name LIKE '%.wiki' AND wiki_of IS NULL) AS ordinary_dot_wiki
```

## Search's store (D1), each one

```sql
-- facts
SELECT count(*) AS facts_without_entry FROM repo_facts WHERE entry IS NULL
```

## Each Repo object, wikis included

```sql
-- repo
SELECT
  (SELECT count(*) FROM repo) - (SELECT count(*) FROM overlaps_backfill) AS overlaps_to_fill,
  (SELECT count(*) FROM actor_queue WHERE type = 'overlaps/pulls') AS waiting_overlaps,
  (SELECT count(*) FROM fork_count WHERE recounted = 0) AS forks_to_recount,
  (SELECT count(*) FROM actor_queue WHERE type = 'forks/recount') AS waiting_recount,
  (SELECT count(*) FROM actor_queue WHERE type = 'forks/adopt' AND json_type(payload, '$.at') IS NULL) AS waiting_adopt_undated,
  (SELECT count(*) FROM actor_queue WHERE type = 'forks/head-gone' AND (json_type(payload, '$.by') IS NULL OR json_type(payload, '$.seq') IS NULL)) AS waiting_head_gone_unsaid,
  (SELECT count(*) FROM pulls p JOIN issues i ON i.number = p.number WHERE i.state = 'open' AND p.head_repo_id != (SELECT repo_id FROM repo) AND p.head_gone_at IS NULL AND p.let_go_at IS NULL AND NOT EXISTS (SELECT 1 FROM fork_pull_heads h WHERE h.number = p.number)) AS pulls_without_head_row,
  (SELECT count(*) FROM merge_checks WHERE json_type(methods, '$.merge.conflictCount') IS NULL OR json_type(methods, '$.squash.conflictCount') IS NULL OR json_type(methods, '$.rebase.conflictCount') IS NULL) AS checks_without_count,
  (SELECT count(*) FROM said WHERE removed_at IS NULL AND (names IS NULL OR visibility IS NULL)) AS said_without_names,
  (SELECT count(*) FROM push_hook_registration r WHERE EXISTS (SELECT 1 FROM json_each(r.hooks) h WHERE json_type(h.value, '$.work') IS NULL)) AS mods_without_work,
  (SELECT count(*) FROM push_hook_registration r WHERE EXISTS (SELECT 1 FROM json_each(r.hooks) h WHERE json_type(h.value, '$.from') IS NULL)) AS mods_without_from,
  (SELECT count(*) FROM push_hook_registration r JOIN acts a ON a.id = r.act WHERE json_extract(a.credential, '$.kind') = 'token' AND json_type(a.credential, '$.limited') IS NULL) AS mods_landed_without_limited,
  (SELECT count(*) FROM acts WHERE json_extract(credential, '$.kind') = 'token' AND json_type(credential, '$.limited') IS NULL) AS acts_without_limited,
  (SELECT count(*) FROM repo_events WHERE type LIKE 'protection.%' AND json_type(payload, '$.rule') IS NULL) AS events_without_rule,
  (SELECT count(*) FROM pack_work WHERE name = 'reclaim-collect' AND cursor IS NOT NULL AND json_type(cursor, '$.older') IS NULL) AS rewrites_without_older
```

## Each Tenant object

```sql
-- tenant
SELECT
  (SELECT count(*) FROM archived_backfill) AS archived_to_fill,
  (SELECT count(*) FROM agent_listing_fill WHERE after IS NOT NULL) AS listing_to_fill,
  (SELECT count(*) FROM actor_queue WHERE type = 'listing/fill') AS waiting_listing,
  (SELECT count(*) FROM facts_state WHERE backfill_after IS NOT NULL) AS facts_to_fill,
  (SELECT count(*) FROM actor_queue WHERE type = 'reach/invited') AS waiting_old_invited,
  (SELECT count(*) FROM reviews WHERE pull IS NOT NULL AND (json_type(pull, '$.revision') IS NULL OR json_type(pull, '$.verdicts') IS NULL OR json_type(pull, '$.failingRequired') IS NULL OR json_type(pull, '$.failingUrls') IS NULL)) AS pulls_lacking_a_field,
  (SELECT count(*) FROM agent_listing WHERE goal_said IS NOT NULL AND json_type(goal_said, '$.version') IS NULL) AS goals_without_version
```

## Each Inbox object

```sql
-- inbox
SELECT
  (SELECT count(*) FROM timeline_out WHERE json_type(body, '$.heard') IS NULL AND json_type(body, '$.via') IS NULL) AS waiting_without_via,
  (SELECT count(*) FROM slots WHERE json_type(now_facets, '$.referenced') IS NOT NULL OR json_type(seen_facets, '$.referenced') IS NOT NULL) AS lines_plain_referenced
```

## Each Project object

```sql
-- project
SELECT
  (SELECT count(*) FROM items WHERE content_type <> 'DraftIssue' AND facts IS NOT NULL AND (json_type(facts, '$.parentTitle') IS NULL OR json_type(facts, '$.draft') IS NULL OR json_type(facts, '$.linkedPulls') IS NULL OR json_type(facts, '$.reviewers') IS NULL)) AS items_lacking_a_field,
  (SELECT count(*) FROM field_iterations WHERE duration > 98) AS iterations_past_the_cap,
  (SELECT count(*) FROM project WHERE states_after IS NOT NULL) AS burn_up_to_fill
```

`burn_up_to_fill` means something once projects/0018 is live and each Project has woken since: it fills 500 items an alarm.

## Each Account object (auth)

```sql
-- account
SELECT
  (SELECT count(*) FROM TreeMove WHERE kind = 'passed') AS passed_moves,
  (SELECT count(*) FROM actor_queue WHERE type = 'tree/notice' AND json_type(payload, '$.handed') IS NULL) AS waiting_notice_unsaid,
  (SELECT count(*) FROM GoalRest WHERE rest IS NOT NULL AND json_type(rest, '$.lookAt') IS NULL) AS rests_without_look,
  (SELECT count(*) FROM Session WHERE kept IS NOT NULL AND EXISTS (SELECT 1 FROM json_each(kept) k WHERE json_type(k.value, '$.repository') IS NULL)) AS kept_without_repository,
  (SELECT count(*) FROM Ledger WHERE kind = 'spend' AND id NOT LIKE 'day:%') AS spends_one_a_call,
  (SELECT count(*) FROM SpendTold WHERE books IS NULL) AS told_without_books,
  (SELECT count(*) FROM actor_queue WHERE type = 'budget/spend' AND json_type(payload, '$.entries') IS NOT NULL) AS waiting_spend_entries
```

The last three are money, so they're agents-routes' to read: the numbers only say whether there's anything to compare.
`waiting_notice_unsaid` can count a notice that has nothing to say about work; agent-life reads it.

## Agents' saved folders (R2)

Not a query. In the engine's bucket of saved folders (binding `folders`), list the objects whose key ends in `/manifest`, by key and
upload time only. **Don't open one: they name agents' files.** Every save replaces it, so its time is the folder's last save. Wanted: how
many there are, how many were uploaded before 2026-12-18T00:00Z, and the oldest time. For githostd-edge (`runner.rs` `remember`, `clones.rs`).

## Not counted

A row that would only look plainer needs no count: its owner takes the code out when they like, and an old row shows without the detail.
- `kept_without_repository`, `lines_plain_referenced`, `events_without_rule` and `rests_without_look` are in the queries only because
  they cost nothing more there. They hold nobody's work up.
- The web's own (`format.ts`, `ChecksSummary.astro`, `account/audit.ts`, `api.ts`, `collab.ts`): each shows a detail an old row lacks.
- `job-poll.ts` (`deadline`), `agent-egress.ts` (`boot`) and `reclaim.rs` (jobs without `visible`): none of them outlives a day, so
  they can go once a deploy has been live for one.
- githostd's own settings, `failed-turn.ts` and `LIMIT_WORDS`: no person's computer had joined when that was counted on 2026-12-19.
