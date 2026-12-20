# Code that serves only an older githost

2026-12-19, read on githost `ca9194318a`. The counts are in [older-githost-counts.md](older-githost-counts.md).

**Where it stands:** the removals are on githost main at `ff487e61259`, one commit for each area: protection rules, items' facts,
feed events' `sentence`, reviews' `text`, a grant's `stopped` and `makesRepos`, the push bridges, the merge answer's `bypass`, and the
old list cursors. Left: hidden packs, on its own with pack-upkeep reading, and `reach/invited` once it's counted. What's left of
githost's own older data is counted by [older-data-counts.md](older-data-counts.md).

**How it was found:** a search of `apps/{api,auth,repo,git}/src`, `packages` and `crates/engine/src` for "from before",
"an older", "an earlier version", "legacy" and the like: 269 lines, about 35 of them read in place. It finds only code whose
comment says so. A fallback with no such comment isn't here, and neither are the files already spoken for (`reviews-ops.ts`,
`issues-import.ts`, `record-credit.ts`, `legacy-accounts-ops.ts`, `admin-grants.ts`, the status route, `retired-migrations.ts`).
Most of the 269 are today's behavior: an older head or seal, a cold engine, GitHub's own `legacy` values.

**Why it can go:** a deploy of githost only goes forward now, so no Worker from before today's code answers again. Each bridge
below is for one change that githost.ai has been past since.

## 1. Bridges between two versions of githost: nothing stored

| Where | What goes |
| --- | --- |
| repo `git/git.ts` (`ReceiveStart.staged`, `uploadId`), `git/git-receive.ts:462`, `git/git-service.ts:886` | the push that asked for its upload at the start, and the one piped to the engine unstored |
| repo `git/git-messages.ts` (`hooksOption`, `session`, `propose`, `repoPath`, `staged`), `pushhooks/pushhooks-messages.ts:156` | "absent" read as none: a missing field becomes a contract error |
| repo `merge/merge-client.ts:75` | `bypass` left out |
| repo `packs/jobs-ops.ts:801`, `packs/reclaim-ops.ts:702`, `:735`, `:818`; engine `reclaim.rs` (`reach`, `Split`, `Record.visible`, `.apart`) | an engine, or a caller of one, from before hidden packs. Both sides in one landing. The most delicate: a wrong answer here marks every pack in doubt |
| repo `projects/projects-parse.ts:406` (`extras` left out) | nothing to count: an item's extras are read as they're sent (`project-items-ops.ts` `factsStep`, `offerStep`), so none waits in a queue |
| directory `project-reads.ts:414` (`listAfter`'s "older"), with its sentences in `graphql-projects.ts:1715` and `projects-ops.ts:577` | a page link from before lists had an order: it becomes an ordinary invalid cursor |

## 2. Stored rows and waiting messages, counted on githost.ai

Counted 2026-12-19 ([older-githost-counts.md](older-githost-counts.md)). platform-head decided who deletes what; nothing goes before
the issue files' removal is on main. Each area's owner reads what touches access or stored data.

| Where | Verdict | Why |
| --- | --- | --- |
| repo `protection/protection-sql.ts:40`: an old rule filled in | **can go** (tell api-green) | 0 rules lack one of the 11 older fields, in 100 Repos. protection/4 writes the twelfth, `blockCreations`, into every stored rule, and had run in the deploy that was counted |
| repo `projects/projects-export.ts:219`: issue text left out of an item's `facts` | **can go** | 0 rows; projects/0007 took it out |
| repo `export/export-migrate.ts`, `export-sql.ts`: triggers that copy `SELECT rowid, *` | **gone** | 0 triggers; taken out with the backup's other older forms |
| repo `events/words.ts:208` (`sentence`), `tenant/ingest/ingest.ts:491` (`text`), `tenant/reach/reach-grant.ts:103` (`stopped`) | **can go** | 0 waiting. The count covers each place one of these is kept whole on its way: an Account's `StreamEvent`, a Repo's `stream_held`, a Tenant's `views_out` and `rejected`. What a Repo hasn't sent yet is read from its log as it's sent: the text is made then, and events/0003 took `sentence` out of the log |
| repo `tenant/reach/reach-grant.ts:80`: a grant without `makesRepos` | **fix the rows first** | 7 in Tenants ([older-githost-grants.md](older-githost-grants.md)), and grants still on their way counted at 0 |
| repo `tenant/reach/reach-actor.ts`: `reach/invited`, the older name of `told/invited` | **count first** | renamed on 2026-12-19, so some may have been waiting when that was deployed. Count `reach/invited` in the Tenants' queues with the grants' recount; it goes at 0 |
| auth `agents/agents.ts:644`: the same rule | **stays** | it also answers someone who leaves the field out. Only its words about old rows go |
| auth `agents/agents-sql.ts:552`; directory `read.ts:38`, `:710`; `graphql-resolvers.ts:344`: ids past 2^40 | **stays** | 371 agents have one |
| repo `codespaces/codespaces-sql.ts:57`: a secret without a shape | **secrets-held's** | the rows are written and a recount says 0 |
| repo `tenant/listing/spend-sql.ts:307`, `export/owner-tables.ts:179`: `agent_spend` | **goes with its own migration** | dropped once the carry is checked against real Tenants |

## 3. `githostd` from before

githostd-edge's: `packages/lib/src/failed-turn.ts` (in part: what keeps a transcript's text from leaking out of a failed turn stays),
`LIMIT_WORDS` in `runner-queue/sessions/sessions-ops.ts`, and githostd's own model and effort settings. Counted on githost.ai on
2026-12-19: no person's computer has been joined, so nobody is on an old one. It goes once today's githostd is live there and no
machine from before that deploy is running. One live session has no model or effort recorded and runs on
githostd's own settings: githostd-edge records what it runs on today before those settings go.

## 4. Stays

- **Not this list's to decide:** what restores an older backup is restore-proof's, after githost/githost#300.
- **A deploy's few minutes, every time** (`packages/lib/src/claims.ts`).
- **Null is a true answer** (`credential.ts:124`, `ci-sql.ts:1183`), and **absent has a second cause today**
  (`default-checks-ops.ts`: a first push; `can.ts:1587`: a person has no stop; `tenant-auth.ts:86`: a restore;
  `wiki-index-ops.ts`: a restored wiki). Only the words "from before" go.
- **Identities from before githost:** people's history.
