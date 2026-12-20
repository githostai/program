# What a restore doesn't bring back yet (githost/githost#197)

restore-gaps, from December 19, 2026. Public decisions and measurements are comments on #197; this is
what the next person needs to carry on.

## Landed
- **Stopped agents**, d925a45f9e. The stop goes into the agent's construction (auth `StopOps.construct`),
  so it never exists unstopped. It isn't a separate call, because a restore that died between making the
  agent and stopping it would leave it running for its owner to give a token to.
- **Event segments past 90 days**, 67d72378eb. Segment lines hold the source's ids, so RepoService rewrites
  them on the way in (`restore-segment.ts`). Copying the objects as they were, which #197's first comment
  proposed, would have named strangers.

## Still to see
A scheduled backup of githost.ai made after d925a45f9e is deployed: accounts.jsonl should have `stopped`
on every agent's line, and one that isn't null. Then say so on #197.

## Design for the rest: one pair of routes for what an owner keeps (not built)
`GET|POST /api/admin/accounts/:login/saved/:part`, paged, beside the statuses' pair, for the Tenant's
`issue-types`, `limits`, `made`, `invitations` and `audit`. The POST is for the instance's restore alone.
- **Issue types** keep their `type_id`. The id is the Tenant's own counter, so restored issues then name the
  right type with no map. The counter comes too, or a deleted type's id would be given to a new one.
  They go in before the repositories.
- **Made repositories, invitations, limits** go by login and `owner/name`, after the repositories.
- **Audit log:** the Tenant's log holds copies of entries from the objects it owns (audit-copies.ts), so it
  may be the only one to carry. Check whether a Project's log sends copies too. Entries go back as copies
  (`origin` set), so `selectLastEnded`, which reads `origin IS NULL`, never acts on one. They get negative
  seqs, so they list below what the restore itself did; check that `before` takes a negative cursor. An id
  with no match here gets a number past any account's (not `ELSEWHERE`, 2^40, which is where agents' ids
  start), and the name it had then.
- **Rule from githost#172's comment 686:** bring back what people said, nothing that acts or grants by
  itself. An invitation grants nothing until it's accepted, so it comes back, without notifying anyone.

## Found, not fixed
An account named only inside JSON (an event's assignee) isn't in an export's people, so it restores as the
ghost. Architect wants it fixed. Over 200,000 made-up events, `json_tree` took 7 to 11 s and `json_each` 3 to 8 s
(SQLite 3.55 on this Mac, loaded): too long in the transaction that starts an export. Plan: the backup's own
process reads the ids out of the rows it already has, and asks for those logins.
