# Code that serves only an older githost

2026-12-19, read on githost `ca9194318a`. Nothing here is deleted yet. The counts are in
[older-githost-counts.md](older-githost-counts.md).

**How it was found:** a search of `apps/{api,auth,repo,git}/src`, `packages` and `crates/engine/src` for "from before",
"an older", "an earlier version", "legacy" and the like: 269 lines, about 35 of them read in place. It finds only code whose
comment says so. A fallback with no such comment isn't here, and neither are the files already spoken for (`reviews-ops.ts`,
`issues-import.ts`, `record-credit.ts`, `legacy-accounts-ops.ts`, `admin-grants.ts`, the status route, `retired-migrations.ts`).
Most of the 269 are today's behavior: an older head or seal, a cold engine, GitHub's own `legacy` values.

**Why it can go:** githost.ai's rollback floor is `8d25f8a91b`, so no Worker from before that is expected to answer again. Each
bridge below is for one change that has been over for longer than that. (Assumed from the comments, not checked one by one against
the floor: check each with `git log -S` before deleting it.)

## 1. Bridges between two versions of githost: nothing stored

| Where | What goes |
| --- | --- |
| repo `git/git.ts` (`ReceiveStart.staged`, `uploadId`), `git/git-receive.ts:462`, `git/git-service.ts:886` | the push that asked for its upload at the start, and the one piped to the engine unstored |
| repo `git/git-messages.ts` (`hooksOption`, `session`, `propose`, `repoPath`, `staged`), `pushhooks/pushhooks-messages.ts:156` | "absent" read as none: a missing field becomes a contract error |
| repo `merge/merge-client.ts:75` | `bypass` left out |
| repo `packs/jobs-ops.ts:801`, `packs/reclaim-ops.ts:702`, `:735`, `:818`; engine `reclaim.rs` (`reach`, `Split`, `Record.visible`, `.apart`) | an engine, or a caller of one, from before hidden packs. Both sides in one landing. The most delicate: a wrong answer here marks every pack in doubt |
| repo `projects/projects-parse.ts:406` (`extras` left out) | nothing to count: an item's extras are read as they're sent (`project-items-ops.ts` `factsStep`, `offerStep`), so none waits in a queue |
| directory `project-reads.ts:414` (`listAfter`'s "older"), with its sentences in `graphql-projects.ts:1715` and `projects-ops.ts:577` | a page link from before lists had an order: it becomes an ordinary invalid cursor |

## 2. Waiting messages or stored rows could still have the old shape: count first

| Where | What to count on githost.ai |
| --- | --- |
| repo `events/words.ts:208` (`sentence`), `tenant/ingest/ingest.ts:491` (`text`), `tenant/reach/reach-grant.ts:103` (`stopped`) | messages still waiting in an object's queue, or refused and kept, without the field (with it, for `sentence`) |
| auth `agents/agents-sql.ts:552`; directory `read.ts:38`, `:710`; `graphql-resolvers.ts:344` | agents, and id blocks, at 2^40 or above. An id is in people's history, so if there is one this stays |
| repo `tenant/reach/reach-grant.ts:80`; auth `agents/agents.ts:644` | stored grants without `makesRepos`. In auth it's also the default for someone who leaves it out, and that stays |
| repo `protection/protection-sql.ts:40` | `protection` rows whose rule lacks a field of today's `Rule`. They decide who may push: any found need a migration that keeps exactly what each does today, and a reader |
| repo `codespaces/codespaces-sql.ts:57` | secrets with a place and no stored shape, and saved keys (`keys/keys-sql.ts:86`) with none. The shape is made from the value as it's set, so a row can't be filled in without it. If there are a few, platform-head decides whether to ask their holders to set them again |
| repo `projects/projects-export.ts:219` | items rows, other than drafts, whose `facts` still hold an issue's text |
| repo `export/export-migrate.ts:11`, `export-sql.ts:426` | open export snapshots whose triggers copy `SELECT rowid, *` |
| repo `tenant/listing/spend-sql.ts:307`, `export/owner-tables.ts:179` | nothing to count: `agent_spend` is dropped by a migration once the carry is checked against real Tenants |

## 3. `githostd` from before

githostd-edge's: `packages/lib/src/failed-turn.ts` (in part: what keeps a transcript's text from leaking out of a failed turn stays),
`LIMIT_WORDS` in `runner-queue/sessions/sessions-ops.ts`, and githostd's own model and effort settings. Counted on githost.ai on
2026-12-19: no person's computer has been joined, so nobody is on an old one. It goes once today's githostd is live there and no
machine from before that deploy is running. The model and effort settings also wait for the count of live sessions without them.

## 4. Stays

- **Not this list's to decide:** what restores an older backup is restore-proof's, after githost/githost#300.
- **A deploy's few minutes, every time** (`packages/lib/src/claims.ts`).
- **Null is a true answer** (`credential.ts:124`, `ci-sql.ts:1183`), and **absent has a second cause today**
  (`default-checks-ops.ts`: a first push; `can.ts:1587`: a person has no stop; `tenant-auth.ts:86`: a restore;
  `wiki-index-ops.ts`: a restored wiki). Only the words "from before" go.
- **Identities from before githost:** people's history.
