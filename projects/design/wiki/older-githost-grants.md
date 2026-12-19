# Seven grants that don't say whether they may make repositories

A Tenant keeps each agent's grant in `agent_grants.limits`. Seven rows on githost.ai are from before `makesRepos` was a choice. On
every read `reach-grant.ts` works it out: yes with every repository and `administration: write`, otherwise no. This writes that same
answer into the rows, once, so the fallback can go.

**Not run yet.** access-set reads it first; then agent-programs saves the rows, runs it and counts again. Auth's own seven rows stay
as they are: its rule also answers someone who leaves the field out, and every grant it sends has the field.

## 1. Before: the rows to save, on each Tenant

```sql
SELECT account_id, version, limits, given FROM agent_grants WHERE json_valid(limits) AND json_type(limits) = 'object' AND json_type(limits, '$.makesRepos') IS NULL
```

Seven in all. **If it isn't seven, stop:** the first count didn't leave out a row that holds `"unreadable"` in place of a grant, and
this does.

## 2. Fill

```sql
UPDATE agent_grants SET limits = json_set(limits, '$.makesRepos', json(
  CASE WHEN json_extract(limits, '$.repos') = 'all' AND json_extract(limits, '$.scopes.administration') = 'write' THEN 'true' ELSE 'false' END))
WHERE json_valid(limits) AND json_type(limits) = 'object' AND json_type(limits, '$.makesRepos') IS NULL
RETURNING account_id, json_extract(limits, '$.makesRepos') AS makes_repos
```

It answers the rows it wrote, the same ones as step 1.

## 3. After, on each Tenant

```sql
SELECT
  (SELECT count(*) FROM agent_grants WHERE json_type(limits) = 'object' AND coalesce(json_type(limits, '$.makesRepos'), '') NOT IN ('true', 'false')) AS still_without,
  (SELECT count(*) FROM agent_grants WHERE json_type(given) = 'object' AND coalesce(json_type(given, '$.makesRepos'), '') NOT IN ('true', 'false')) AS given_without,
  (SELECT count(*) FROM agent_grants WHERE limits IS NOT NULL AND json_type(limits) <> 'object') AS unreadable
```

`still_without` and `given_without` are 0. An `unreadable` one isn't this statement's: it already allows nothing.

## 4. Before the fallback goes: grants still on their way

One without the field that arrives after the fallback is gone would cut its agent off. On each Account:

```sql
SELECT count(*) AS on_the_way FROM StreamEvent WHERE CASE WHEN json_valid(event) THEN
  json_extract(event, '$.type') = 'account/grant' AND json_type(event, '$.grant') = 'object'
  AND coalesce(json_type(event, '$.grant.makesRepos'), '') NOT IN ('true', 'false') END
```

On each Tenant, where a refused event is tried again after a deploy:

```sql
SELECT count(*) AS on_the_way FROM rejected WHERE CASE WHEN json_valid(event) THEN
  json_extract(event, '$.type') = 'account/grant' AND json_type(event, '$.grant') = 'object'
  AND coalesce(json_type(event, '$.grant.makesRepos'), '') NOT IN ('true', 'false') END
```

Both 0. The first counts asked only about `stopped` in these events, so they don't answer this.

## What was tried

- **Steps 1 and 2,** in `workerd`, on a Tenant built by main's migrations: every mix of repositories (all, none, some),
  administration (none, read, write) and the field (missing, true, false), an `"unreadable"` row and a null one. main's own
  `storedGrant` read each row the same before and after. Only the nine without the field were written, each with a JSON boolean; no
  version changed; a second run wrote nothing.
- **Steps 3 and 4,** in SQLite, as written here, on sample rows and events, one of them cut short. Step 3 also finds a field that
  holds 1 in place of true.
- **The one place that reads the field in SQL** (`reach-sql.ts` `insertMadeRepo`) takes only grants that list their repositories. A
  filled-in yes goes only to a grant with every repository, so that query matches no more rows than before.
