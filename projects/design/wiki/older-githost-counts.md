# Counting what an older githost left on githost.ai

The counts [older-githost.md](older-githost.md) waits for. Each query only reads, and answers one row of numbers: no names, ids or
contents. Add the rows up by kind of object.

**Tried on:** objects built in `workerd` by `ca9194318a`'s own migrations (the directory's in SQLite), each holding rows of the old
shape and the new. Every query counted the old ones alone and wrote nothing. The Project's
`old_triggers` was tried only where there are none; it's the Repo's, word for word.

**If one fails with "no such table" or "no such column",** that object hasn't run its migrations yet. Count it apart: its rows are
older than any of these. A keys object has the tables of either half, or both.

## What was there

Counted by agent-programs on githost.ai, 2026-12-19 at about 2:35 PM Pacific, on `cfa28abc0c`. Anything not here was 0.

| Objects | Found | What it means |
| --- | --- | --- |
| Directory | `agents_past_2_40` 371 | their ids are in people's history, so the code stays |
| Account (439) | `blocks_past_2_40` 1 | one owner's id block is from before ids fit an Int. |
| | `grants_without` 7 | nothing to change: in auth the same rule also answers someone who leaves the field out, so it stays |
| | `live_sessions` 1, `live_without_model_or_effort` 1 | the one live session runs on githostd's own settings: githostd-edge has it |
| Tenant (5) | `grants_without` 7 | fill them in ([older-githost-grants.md](older-githost-grants.md)), then `reach-grant.ts:80`'s fallback goes |
| Repo (100), Project (4) | all 0 | their code can go |
| Keys (95) | `keys_without_shape` 0, `secrets_without_shape` 1 | settled the same day by keys-lead and secrets-held: the fixed "unknown" shape the code already gave is written into the empty rows, and a recount says 0. 3 objects had no `keys` tables and 6 no `codespaces` tables, which is how an object looks when it has only ever held the other half: each half's first migration makes its table, so without one there are no rows to miss |

## The directory (D1)

```sql
SELECT count(*) AS agents_past_2_40 FROM agents WHERE id >= 1099511627776
```

An agent's id at 2^40 or above, from before ids were kept under GraphQL's Int.

## Each Account object (auth)

```sql
SELECT
  (SELECT count(*) FROM AgentIds WHERE last >= 1099511627776) AS blocks_past_2_40,
  (SELECT count(*) FROM AgentGrant WHERE limits IS NOT NULL AND json_type(limits, '$.makesRepos') IS NULL) AS grants_without,
  (SELECT count(*) FROM AgentGrant WHERE chosen IS NOT NULL AND json_type(chosen, '$.grant.makesRepos') IS NULL) AS chosen_without,
  (SELECT count(*) FROM TreeMove WHERE "grant" IS NOT NULL AND json_type("grant", '$.makesRepos') IS NULL) AS moves_without,
  (SELECT count(*) FROM StreamEvent WHERE json_extract(event, '$.type') = 'account/grant' AND json_type(event, '$.stopped') IS NULL) AS waiting_without_stopped,
  (SELECT count(*) FROM Session WHERE state NOT IN ('ended', 'starting')) AS live_sessions,
  (SELECT count(*) FROM Session WHERE state NOT IN ('ended', 'starting') AND (model IS NULL OR effort IS NULL)) AS live_without_model_or_effort
```

`live_sessions` is there to read the last number against: live sessions that run on githostd's own model or effort setting. One still `starting` has neither yet, which is normal, so it isn't counted.

## Each Repo object, wikis included

```sql
SELECT
  (SELECT count(*) FROM protection WHERE rule IS NOT NULL AND (
    json_type(rule, '$.reviews') IS NULL OR json_type(rule, '$.checks') IS NULL OR json_type(rule, '$.enforceAdmins') IS NULL
    OR json_type(rule, '$.linearHistory') IS NULL OR json_type(rule, '$.forcePushes') IS NULL OR json_type(rule, '$.deletions') IS NULL
    OR json_type(rule, '$.lock') IS NULL OR json_type(rule, '$.conversationResolution') IS NULL OR json_type(rule, '$.bypass') IS NULL
    OR json_type(rule, '$.bypassTeams') IS NULL OR json_type(rule, '$.mergeQueue') IS NULL)) AS rules_lacking_a_field,
  (SELECT count(*) FROM stream_held WHERE json_type(item, '$.payload.sentence') IS NOT NULL) AS held_with_sentence,
  (SELECT count(*) FROM stream_held WHERE json_extract(item, '$.type') = 'review/upsert' AND json_type(item, '$.text') IS NULL) AS held_without_text,
  (SELECT count(*) FROM sqlite_master WHERE type = 'trigger' AND name LIKE '\_x\_%' ESCAPE '\' AND instr(sql, 'SELECT rowid, *') > 0) AS old_triggers
```

A rule whose column is null is the migrated rule, not an old one, so it isn't counted.

## Each Tenant object

```sql
SELECT
  (SELECT count(*) FROM agent_grants WHERE limits IS NOT NULL AND json_type(limits, '$.makesRepos') IS NULL) AS grants_without,
  (SELECT count(*) FROM rejected WHERE NOT json_valid(event)) AS refused_cut_short,
  (SELECT count(*) FROM rejected WHERE CASE WHEN json_valid(event) THEN json_type(event, '$.payload.sentence') IS NOT NULL END) AS refused_with_sentence,
  (SELECT count(*) FROM rejected WHERE CASE WHEN json_valid(event) THEN json_extract(event, '$.type') = 'review/upsert' AND json_type(event, '$.text') IS NULL END) AS refused_without_text,
  (SELECT count(*) FROM rejected WHERE CASE WHEN json_valid(event) THEN json_extract(event, '$.type') = 'account/grant' AND json_type(event, '$.stopped') IS NULL END) AS refused_without_stopped,
  (SELECT count(*) FROM views_out WHERE instr(item, '"sentence":') > 0) AS outbox_with_sentence
```

`rejected` keeps at most 4 KB of an event, so a long one can't be read as JSON: `refused_cut_short` says how many the three after it couldn't look inside. `outbox_with_sentence` looks for the key as text, so it can count one too many, never one too few.

## Each Project object

```sql
SELECT
  (SELECT count(*) FROM items WHERE content_type <> 'DraftIssue' AND json_type(facts, '$.body') IS NOT NULL) AS items_with_text,
  (SELECT count(*) FROM sqlite_master WHERE type = 'trigger' AND name LIKE '\_x\_%' ESCAPE '\' AND instr(sql, 'SELECT rowid, *') > 0) AS old_triggers
```

projects/0007 took the text out of these rows, so this should be 0 wherever it has run.

## Each keys object, its `keys` tables

```sql
SELECT count(*) AS keys_without_shape FROM keys_saved WHERE shape = ''
```

Not in the first list: the same question as codespaces secrets, for saved keys (`keys-sql.ts:86`).

## Each keys object, its `codespaces` tables

```sql
SELECT count(*) AS secrets_without_shape FROM codespaces_secrets WHERE place IS NOT NULL AND shape IS NULL
```

Only those with a place. Without one there's no stand-in, and no shape is right.
