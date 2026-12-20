# What a whole push writes (2026-12-19)

One commit pushed over git, every Durable Object it reaches and every alarm it leaves, until the serve is quiet.
Measured by `ACTIONS='git push' ROWS_DETAIL=1 node tests/system/rows-actions.ts` on GitHub, on main 6b924a2e40d plus the
meter's own branch. Each is the mean of 3 pushes after one to warm up. Pack upkeep is priced apart and left out of the
pull request push's total, though `packs/jobs` and the Engine's uses still show among its uses.

**The design's figures, for this pusher, whose home is another owner's: 135 R and 37 W, or 215 R and 54 W with an open pull
request, and 15 W more where other work changes the same files** (MECHANISMS.md section 5, "What a push writes, row by row", which says what each row is for). The read figures are
worked out part by part, not measured.

**Where it stands, 2026-12-19 evening,** on githost main ab502ada1a1, with the grouped queue (82099d68d9d) in. The fresh
figures are the mean of 3. The "many" figures are the cheapest of 3, which is what `rows.test.ts` holds a push to.

| Whole push, R / W | Fresh | Many |
|---|--:|--:|
| Plain | 381 / **62** | 1,021 / 89 |
| To a branch with an open pull request | 567 / **111** | 798 / 119 |
| To a base of those 48 | 272 / 57 | 10,699 / 459 |

**What the grouped queue saved:** the plain push went from 81 W (b4463f338e) to 63 W (5f97138f94, the first run with the group), then 62 W.
- The commit's `actor_queue` writes fell from 8 to 2, one group row.
- The separate deletes for issues/closes, overlaps/sweep and replication/fanout (1 W each) went.
- issue_closing's 4 W also went in that range.

`finishStep`'s per-step rewrite of the group's row doesn't run in a plain push. Only the pushhooks receivers call
`QueueSql.finish`. Every other step is acked in memory, and the group's row is deleted once, for 1 W.

**The 12 `actor_queue` W left in a plain push:**
- The group: insert 2, delete 1.
- receive/start's message for later: 2.
- An upsert in the commit: 1.
- What merge/base queues from inside the drain, which gets its own row: 2, plus 1 to delete it.
- The Tenant's views/deliver: 2, plus 1 to delete it.

By use:
- git/receive/commit 25
- replication/deliver 17
- receive/start 4
- views/receive 4
- Repo alarm 9
- Tenant alarm 3
- receive-pack 1

**The same table on b4463f338e, before the group,** with every cut below. Measured on GitHub. "Many" is
beside 144 other branches and 48 open pull requests.

| Whole push, R / W | Before any cut | Now | Before, many | Now, many |
|---|--:|--:|--:|--:|
| Plain | 489 / 116 | 438 / **81** | 1,537 / 147 | 1,276 / 105 |
| To a branch with an open pull request | 805 / 234 | 564 / **112** | 1,429 / 243 | 1,064 / 124 |
| To a base of those 48, 3 on its files | | | 11,173 / 600 | 10,958 / 465 |

What the plain push's 1,276 reads are, beside many: `overlaps/sweep` 439 in 6 steps, `git/refs` 248, `merge/compute` 146 and
`overlaps/check` 55 (one open pull request has main as its base), `git/receive/commit` 120, `reach/role` 50 over two calls,
`record/compute` 46, `replication/deliver` 28, `usage/reserve` 26. backup-proof is on the first two (perf/push-sweep,
perf/push-ref-list). In the push to the base, the 48 checks are 7,044 in `merge/compute` and 2,832 in `overlaps/check`, which
decisions-out's walk mostly removes. Nobody is on `reach/role` yet.

**The first measurement,** that morning, on main 6b924a2e40d. The sections by use further down are from it:

| | Read | Written |
|---|--:|--:|
| git push, one commit | 498 | **119** |
| git push, one commit to a branch with an open pull request | 801 | **227** |

**Cuts, as each lands.** All of these are live, and in the figures above, which don't say how much each saved. Figures here are whole pushes unless
a line says otherwise.

| Cut | What it saves | Measured by |
|---|---|---|
| Tenant and Inbox deliveries (hooks-overlap) | plain 119 to 108 W; with a pull request 227 to 172 W | hooks-overlap, the same way, on its branch |
| Record passes (row-meter, fix/record-pass-rows and fix/record-tips) | a pass reads the 100 branches pushed last, not every branch: 46 R / 7 W in a push beside 146 branches | row-meter |
| A push queues nothing for what isn't there (backup-proof, perf/push-rows) | | not yet |
| `merge/compute` (decisions-out) | the message itself, with no overlap: 23 to 7 W, 98 to 47 R; with one, hardly changed (22 W, 101 R) | decisions-out's own count |
| A push's bytes go with its facts (projects-api, 083cb04a098) | expected: about 3 W where it was 10 | not yet |
| `slots/settle` (hooks-overlap) | not reached by these pushes; one settle at most 17 to 14 W | hooks-overlap, one run |

A second run of the same push measured 527 R / 130 W and 802 R / 227 W. The plain one differs mostly because a wiki index and its share
ran in one push of the three, so read a difference of about ten rows as noise.

**How to read it.**
- A row is what Durable Objects report: each index entry a write touches, an AUTOINCREMENT's counter, each `setAlarm`, and
  what FTS5 writes to its own tables.
- The meter names only an invocation's 12 costliest statements by reads and writes together, so a list can add up to less
  than its use. `refs` and `commit_pushes` are missing from `receive/commit`'s most likely for that reason, not because they're free.
- Figures are rounded means, so one seen in one push of three shows as 0 or 1.
- The pusher is an agent in another account's repository, and the pull request is its own. From the statements, that looks
  like why the push reaches an Inbox (its `involved` row) and a home Tenant (`views/receive`); I haven't traced it.
- No push here told anyone anything, so the Inbox's `slots/settle` isn't reached.

**What the Repo alarm's 319 reads are,** with an open pull request: `merge/compute` 128, two `replication/fanout` 68, `ci/dispatch`
41, pack upkeep 34 (priced apart), `record/compute` 14, `pulls/outdate` 13, `merge/base` 2. The largest statement is the
list of packs, about 48 a push: as the code reads, each grant for an engine call lists every pack.

**What grows, and what wasn't tested:**
- **A push to a base branch checks every open pull request into it again** (`merge/base` queues one `merge/compute` each, 51 R
  / 4 W with one open). Fifty would be about 2,500 R and 200 W if each costs the same, and 50 engine calls. MECHANISMS.md section 5, "When a
  base moves", now checks only those sharing a changed file; decisions-out is building it.
- **More branches and open pull requests** do grow it. Measured first on githost e2342f7f5b, before most of the cuts above, with 144 more
  branches and 48 open pull requests:

  | Whole push | R | W | Design |
  |---|--:|--:|--:|
  | Plain | 1,537 | 147 | 135 / 37 |
  | To a branch with an open pull request | 1,429 | 243 | 215 / 54 |
  | To a base with 48 open pull requests, 3 of them on its files | 11,173 | 600 | 510 / 58 |

- **Why the last one multiplies:** each of the 48 gets a `merge/compute` (139 R on average) and, going by the counts, an
  `overlaps/check` (60 R), and each of those reads a page of every open branch's overlap row. The walk in MECHANISMS.md section 5 leaves
  the 3 the push touches (decisions-out). hooks-overlap is asked to keep that page in memory while the Repo is awake.
- **The plain push's extra 1,000 R,** as backup-proof read it from that run by message: `overlaps/sweep`, which measures every other
  branch again at 25 to a step (39 R a step on average, about six steps); `git/refs`, 6 to 95 R on average; and `record/compute`, 94 to
  177. backup-proof is taking the sweep and then `git/refs`.

**How often a push overlaps other open work:** about nine in ten, in this repository. Replayed from its branch pushes
between 11:40 AM and 2 PM Pacific on 2026-12-19, 249 of them: 91%, or 89% without the changelog, parity lists and other files everyone
adds to; 78% for changes of 10 files or fewer. A typical push overlapped 14 of about 55 open branches. What that does and doesn't say:
- It counts branches, not pull requests. Only an open pull request gets the `overlaps` check run (15 W), and githost/githost has
  4 open, so this program pays it rarely. A team that works through pull requests and is as crowded as this would pay it on most pushes.
- It's two busy hours with some 480 branches. It leaves out pushes that only added commits, and it knows 26 of main's tips.
- decisions-out on writing the check only when the overlaps change: a check run belongs to one commit, so a new head
  without one shows none on GitHub's clients, and a rule that requires it would wait forever. Left as it is.

**What stands out** (from the statements, not from trying a fix):
- **Search text rewritten when only a time changed: 16 W.** The Tenant deletes and inserts the pull request's `reviews_fts`
  row (10), and the Inbox its `involved_fts` row (6), though a push changes no title or text.
- **The feed, twice: 18 W.** `actor_feed` 12 at the pusher's home, `feed_events` 6 where the repository is.
- **The Repo's queue: 11 W in `receive/commit` alone,** before any message runs.
- **`ci_dispatches`: 10 W** for the push and the pull request's update, in a repository with no workflows.
- **`merge/compute`: 27 W,** the largest message. Its own statements aren't separated from the alarm's.

## git push, one commit: 119 W

| Use | Times a push | R a push | W a push |
|---|--:|--:|--:|
| RepoDomain POST /git/receive/commit | 1 | 126 | 44 |
| RepoDomain alarm | 2.3 | 167 | 28 |
| TenantDomain POST /replication/deliver | 1 | 27 | 19 |
| TenantDomain POST /usage/settle | 1 | 13 | 7 |
| TenantDomain POST /views/receive | 1 | 9 | 7 |
| TenantDomain alarm | 1.3 | 23 | 6 |
| RepoDomain POST /git/receive/start | 1 | 11 | 4 |
| TenantDomain POST /usage/reserve | 1 | 33 | 3 |
| EngineDomain POST /receive-pack | 1 | 1 | 1 |

Inside the alarms, each queued message (counted in the alarm's row above, except those priced apart):

| Message | Times a push | R a push | W a push |
|---|--:|--:|--:|
| RepoDomain message merge/compute | 1.0 | 51 | 4 |
| RepoDomain message ci/dispatch | 1.0 | 19 | 4 |
| RepoDomain message replication/fanout | 1.0 | 13 | 4 |
| TenantDomain message views/deliver | 1.0 | 10 | 4 |
| RepoDomain message merge/base | 1.0 | 8 | 4 |
| RepoDomain message issues/closes | 1.0 | 19 | 3 |
| RepoDomain message record/compute | 0.3 | 13 | 2 |
| RepoDomain message ci/learn | 1.0 | 22 | 2 |
| TenantDomain message facts/write | 0.3 | 5 | 1 |
| RepoDomain message overlaps/sweep | 1.0 | 5 | 1 |
| RepoDomain message packs/settle | 1.0 | 1 | 1 |

Statements that write, per use:
- **RepoDomain POST /git/receive/commit**
  - 12 W, 7 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 2 W, 10 R: `INSERT INTO issue_closing (actor_id, actor_owner_id, act, old, new) VALUES (?, ?, ?, ?, ?) RETURNING id`
  - 5 W, 6 R: `INSERT INTO ref_log (ref, old, new, agent_id, agent_owner_id, act, reason, session, at, replaced) VALUES (?, ?…`
  - 3 W, 5 R: `INSERT INTO packs (key, objects, bytes, duplicates, agent, at, bottom, heads, merged, stray, hidden, judged) V…`
  - 2 W, 5 R: `INSERT INTO repo_events (seq, type, actor_id, actor_owner_id, subject_kind, subject_id, payload, mentions, at,…`
  - 2 W, 4 R: `INSERT INTO repo_events (type, subject_kind, subject_id, payload, at, tenant_id, epoch, sends) VALUES ('stream…`
  - 5 W, 1 R: `INSERT INTO ci_dispatches (dispatch_id, event_id, body, actor_id, actor_owner_id, act, rerun_of, group_ref, st…`
  - 1 W, 3 R: `UPDATE repo SET pushed_at = ? RETURNING pushed_at`
  - 1 W, 0 R: `storage.setAlarm`
- **RepoDomain alarm**
  - 4 W, 4 R: `DELETE FROM actor_queue WHERE type = ? AND payload = ?`
  - 1 W, 1 R: `UPDATE repo_events SET sends = NULL WHERE seq > ? AND seq <= ? AND sends IS NOT NULL`
  - 1 W, 1 R: `UPDATE ci_dispatches SET state = ?, next_at = NULL, error = ? WHERE dispatch_id = ? AND state = 'pending'`
  - 1 W, 1 R: `INSERT INTO record_meta (k, v) VALUES (?, ?) ON CONFLICT (k) DO UPDATE SET v = excluded.v`
  - 1 W, 0 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 1 W, 0 R: `storage.setAlarm`
- **TenantDomain POST /replication/deliver**
  - 4 W, 6 R: `INSERT INTO feed_events (at, repo_id, actor_id, kind, payload, involved, subject_kind, subject_id, title) VALU…`
  - 5 W, 2 R: `UPDATE repos SET description = ?, default_branch = ?, parent_id = ?, updated_at = ?, pushed_at = ?, last_push_…`
  - 1 W, 2 R: `INSERT INTO facts_out (repo_id, version) VALUES (?, ?) ON CONFLICT (repo_id) DO UPDATE SET version = max(versi…`
  - 1 W, 2 R: `INSERT INTO views_cursor (home, last_seq, acked) VALUES (?, 1, 0) ON CONFLICT (home) DO UPDATE SET last_seq = …`
  - 2 W, 1 R: `INSERT INTO views_out (home, seq, item) VALUES (?, ?, ?) RETURNING seq`
  - 1 W, 2 R: `UPDATE views_cursor SET due_at = ? WHERE home = ? RETURNING home`
  - 2 W, 1 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 1 W, 2 R: `INSERT INTO streams (kind, id, acked_seq, epoch) VALUES (?, ?, ?, ?) ON CONFLICT (kind, id) DO UPDATE SET acke…`
  - 1 W, 0 R: `INSERT INTO latest (stream_kind, stream_id, type, seq) VALUES (?, ?, ?, ?) ON CONFLICT DO UPDATE SET seq = exc…`
  - 1 W, 0 R: `storage.setAlarm`
- **TenantDomain POST /usage/settle**
  - 3 W, 1 R: `INSERT INTO usage_applied (kind, id, at) VALUES (?, ?, ?) ON CONFLICT (kind, id) DO NOTHING RETURNING id`
  - 2 W, 2 R: `INSERT INTO usage_repos (repo_id, bytes) VALUES (?, MAX(0, ?)) ON CONFLICT (repo_id) DO UPDATE SET bytes = MAX…`
  - 1 W, 2 R: `DELETE FROM reservations WHERE reservation_id = ? RETURNING reservation_id AS reservationId, repo_id AS repoId…`
  - 1 W, 2 R: `INSERT INTO usage (id, storage_bytes, repo_count) VALUES (1, MAX(0, ?), MAX(0, ?)) ON CONFLICT (id) DO UPDATE …`
- **TenantDomain POST /views/receive**
  - 6 W, 1 R: `INSERT INTO actor_feed (account_id, tenant_id, seq, at, repo_id, kind, payload, subject_kind, subject_id, titl…`
  - 1 W, 2 R: `INSERT INTO views_in (from_tenant, applied) VALUES (?, ?) ON CONFLICT (from_tenant) DO UPDATE SET applied = ex…`
- **TenantDomain alarm**
  - 1 W, 2 R: `DELETE FROM views_out WHERE home = ? AND seq <= ? RETURNING seq`
  - 1 W, 2 R: `UPDATE views_cursor SET due_at = ? WHERE home = ? RETURNING home`
  - 1 W, 2 R: `UPDATE views_cursor SET acked = MAX(acked, ?) WHERE home = ? RETURNING acked`
  - 1 W, 1 R: `DELETE FROM actor_queue WHERE type = ? AND payload = ?`
  - 1 W, 0 R: `storage.setAlarm`
- **RepoDomain POST /git/receive/start**
  - 2 W, 1 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 2 W, 0 R: `INSERT INTO receives (id, pack_key, reservation, exp, seal_hash, started_at, reserved, listed, upload_id, stag…`
- **TenantDomain POST /usage/reserve**
  - 3 W, 6 R: `INSERT INTO reservations (repo_id, bytes, repo, use_kind, created_at, expires_at) VALUES (?, ?, ?, ?, ?, ?) RE…`
- **EngineDomain POST /receive-pack**
  - 1 W, 0 R: `kv.put`

## git push, one commit to a branch with an open pull request: 227 W

| Use | Times a push | R a push | W a push |
|---|--:|--:|--:|
| RepoDomain alarm | 3.7 | 319 | 70 |
| TenantDomain POST /replication/deliver | 2.0 | 71 | 64 |
| RepoDomain POST /git/receive/commit | 1 | 236 | 62 |
| InboxDomain POST /replication/deliver | 1 | 14 | 14 |
| TenantDomain POST /views/receive | 1 | 11 | 13 |
| TenantDomain alarm | 1.3 | 27 | 7 |
| TenantDomain POST /usage/settle | 1 | 13 | 7 |
| RepoDomain POST /git/receive/start | 1 | 15 | 4 |
| TenantDomain POST /usage/reserve | 1 | 34 | 3 |
| RepoDomain POST /packs/jobs/:job_id | 0.3 | 2 | 1 |
| EngineDomain POST /receive-pack | 1 | 1 | 1 |
| EngineDomain POST /jobs | 0.3 | 1 | 1 |

Inside the alarms, each queued message (counted in the alarm's row above, except those priced apart):

| Message | Times a push | R a push | W a push |
|---|--:|--:|--:|
| RepoDomain message merge/compute | 1.0 | 128 | 27 |
| RepoDomain message packs/swap (priced apart) | 0.3 | 26 | 13 |
| RepoDomain message replication/fanout | 2.0 | 67 | 10 |
| RepoDomain message ci/dispatch | 1.0 | 41 | 6 |
| TenantDomain message views/deliver | 1.0 | 14 | 5 |
| RepoDomain message packs/repack (priced apart) | 0.7 | 7 | 5 |
| RepoDomain message record/compute | 0.3 | 14 | 2 |
| RepoDomain message pulls/outdate | 1.0 | 13 | 1 |
| TenantDomain message facts/write | 0.3 | 5 | 1 |
| RepoDomain message merge/base | 1.0 | 2 | 1 |
| RepoDomain message packs/settle (priced apart) | 1.0 | 1 | 1 |

Statements that write, per use:
- **RepoDomain alarm**
  - 2 W, 2 R: `UPDATE repo_events SET sends = NULL WHERE seq > ? AND seq <= ? AND sends IS NOT NULL`
  - 2 W, 2 R: `DELETE FROM actor_queue WHERE type = ? AND payload = ?`
  - 1 W, 2 R: `INSERT INTO ci_checks (kind, run_id, attempt, job_key, needs, suite_id, head_oid, head_branch, name, status, c…`
  - 1 W, 2 R: `INSERT INTO repo_events (type, subject_kind, subject_id, payload, at, tenant_id, epoch, sends) VALUES ('stream…`
  - 1 W, 2 R: `INSERT INTO ci_suites (head_oid, head_branch, creator_id, creator_owner_id, created_at, updated_at) VALUES (?,…`
  - 1 W, 1 R: `UPDATE ci_dispatches SET state = ?, next_at = NULL, error = ? WHERE dispatch_id = ? AND state = 'pending'`
  - 1 W, 1 R: `INSERT INTO repo_events (seq, type, actor_id, actor_owner_id, subject_kind, subject_id, payload, mentions, at,…`
  - 1 W, 1 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 1 W, 1 R: `DELETE FROM packs WHERE key = ?`
  - 2 W, 0 R: `INSERT OR IGNORE INTO pack_garbage (key, at, reason) VALUES (?, ?, ?)`
- **TenantDomain POST /replication/deliver**
  - 6 W, 9 R: `INSERT INTO feed_events (at, repo_id, actor_id, kind, payload, involved, subject_kind, subject_id, title) VALU…`
  - 8 W, 6 R: `INSERT INTO reviews (repo_id, number, kind, state, title, author_id, involved, updated_at, comments, pull, wai…`
  - 5 W, 0 R: `DELETE FROM reviews_fts WHERE rowid = ?`
  - 5 W, 0 R: `INSERT INTO reviews_fts (rowid, title, text) VALUES (?, ?, ?)`
  - 3 W, 1 R: `UPDATE repos SET description = ?, default_branch = ?, parent_id = ?, updated_at = ?, pushed_at = ?, last_push_…`
  - 1 W, 2 R: `INSERT INTO views_cursor (home, last_seq, acked) VALUES (?, 1, 0) ON CONFLICT (home) DO UPDATE SET last_seq = …`
  - 2 W, 1 R: `INSERT INTO views_out (home, seq, item) VALUES (?, ?, ?) RETURNING seq`
  - 1 W, 1 R: `INSERT INTO facts_out (repo_id, version) VALUES (?, ?) ON CONFLICT (repo_id) DO UPDATE SET version = max(versi…`
  - 1 W, 1 R: `UPDATE views_cursor SET due_at = ? WHERE home = ? RETURNING home`
  - 1 W, 1 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 1 W, 1 R: `INSERT INTO streams (kind, id, acked_seq, epoch) VALUES (?, ?, ?, ?) ON CONFLICT (kind, id) DO UPDATE SET acke…`
  - 1 W, 0 R: `storage.setAlarm`
- **RepoDomain POST /git/receive/commit**
  - 11 W, 8 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 4 W, 11 R: `INSERT INTO issue_events (number, event, actor_id, actor_owner_id, actor_via, actor_via_app, at, data) VALUES …`
  - 4 W, 10 R: `INSERT INTO repo_events (seq, type, actor_id, actor_owner_id, subject_kind, subject_id, payload, mentions, at,…`
  - 10 W, 2 R: `INSERT INTO ci_dispatches (dispatch_id, event_id, body, actor_id, actor_owner_id, act, rerun_of, group_ref, st…`
  - 5 W, 6 R: `INSERT INTO ref_log (ref, old, new, agent_id, agent_owner_id, act, reason, session, at, replaced) VALUES (?, ?…`
  - 5 W, 3 R: `UPDATE pulls SET head_oid = ?, code_oid = ?, base_ref = ?, base_oid = ?, commits = NULL, additions = NULL, del…`
  - 1 W, 2 R: `INSERT INTO packs (key, objects, bytes, duplicates, agent, at, bottom, heads, merged, stray, hidden, judged) V…`
  - 1 W, 0 R: `storage.setAlarm`
- **InboxDomain POST /replication/deliver**
  - 4 W, 3 R: `INSERT INTO involved (repo_id, kind, key, title, author_id, updated_at) VALUES (?, ?, ?, ?, ?, ?) ON CONFLICT …`
  - 3 W, 1 R: `INSERT INTO seen (event, at) VALUES (?, ?) ON CONFLICT (event) DO NOTHING RETURNING event`
  - 3 W, 0 R: `DELETE FROM involved_fts WHERE rowid = ?`
  - 3 W, 0 R: `INSERT INTO involved_fts (rowid, title) VALUES (?, ?)`
  - 1 W, 1 R: `INSERT INTO inbox_streams (kind, id, epoch, acked) VALUES (?, ?, ?, ?) ON CONFLICT (kind, id) DO UPDATE SET ep…`
- **TenantDomain POST /views/receive**
  - 12 W, 2 R: `INSERT INTO actor_feed (account_id, tenant_id, seq, at, repo_id, kind, payload, subject_kind, subject_id, titl…`
  - 1 W, 2 R: `INSERT INTO views_in (from_tenant, applied) VALUES (?, ?) ON CONFLICT (from_tenant) DO UPDATE SET applied = ex…`
- **TenantDomain alarm**
  - 2 W, 5 R: `DELETE FROM views_out WHERE home = ? AND seq <= ? RETURNING seq`
  - 1 W, 2 R: `UPDATE views_cursor SET due_at = ? WHERE home = ? RETURNING home`
  - 1 W, 2 R: `UPDATE views_cursor SET acked = MAX(acked, ?) WHERE home = ? RETURNING acked`
  - 1 W, 1 R: `DELETE FROM actor_queue WHERE type = ? AND payload = ?`
  - 1 W, 0 R: `storage.setAlarm`
- **TenantDomain POST /usage/settle**
  - 3 W, 1 R: `INSERT INTO usage_applied (kind, id, at) VALUES (?, ?, ?) ON CONFLICT (kind, id) DO NOTHING RETURNING id`
  - 2 W, 2 R: `INSERT INTO usage_repos (repo_id, bytes) VALUES (?, MAX(0, ?)) ON CONFLICT (repo_id) DO UPDATE SET bytes = MAX…`
  - 1 W, 2 R: `DELETE FROM reservations WHERE reservation_id = ? RETURNING reservation_id AS reservationId, repo_id AS repoId…`
  - 1 W, 2 R: `INSERT INTO usage (id, storage_bytes, repo_count) VALUES (1, MAX(0, ?), MAX(0, ?)) ON CONFLICT (id) DO UPDATE …`
- **RepoDomain POST /git/receive/start**
  - 2 W, 1 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 2 W, 0 R: `INSERT INTO receives (id, pack_key, reservation, exp, seal_hash, started_at, reserved, listed, upload_id, stag…`
- **TenantDomain POST /usage/reserve**
  - 3 W, 6 R: `INSERT INTO reservations (repo_id, bytes, repo, use_kind, created_at, expires_at) VALUES (?, ?, ?, ?, ?, ?) RE…`
- **RepoDomain POST /packs/jobs/:job_id**
  - 1 W, 2 R: `UPDATE pack_jobs SET state = 'reported', result = ? WHERE job_id = ? AND state = 'running' RETURNING job_id`
  - 2 W, 1 R: `INSERT INTO actor_queue (type, payload, messageId, priority, scheduled) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLIC…`
  - 1 W, 0 R: `storage.setAlarm`
- **EngineDomain POST /receive-pack**
  - 1 W, 0 R: `kv.put`
- **EngineDomain POST /jobs**
  - 1 W, 0 R: `kv.put`
  - 1 W, 0 R: `storage.setAlarm`
- **EngineDomain alarm**
  - 1 W, 0 R: `kv.delete`
