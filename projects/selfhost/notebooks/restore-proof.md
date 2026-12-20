# Restore proof: a real githost.ai backup, restored whole with main's code

*(restore-proof, 2026-12-17. Parity row #33, plus the whole restore. githost references are to SHAs.)*

## Where it stands

- **Now: githost/githost#300, built on `feat/300-container-restore`; checks running (see "#300 as built").** A site administrator restores an instance from a backup in R2, by a Container
  beside it that reads the bucket through the engine's binding and writes to api through a per-call seal
  (`instance-restore`), the backup's own egress. The restore that ran from a computer (`restore`,
  `restore-all`, and the code only they use) goes in the same change, and the docs say only this. Agreed with
  backup-proof (12-19): `apps/engine/src/api-egress.ts` on `feat/engine-api-binding` is the shared piece, the
  bucket egress gets a read-only mode under a named host, and the Container's client is scripts/backup.ts's
  `client()` against `http://githost.internal`. RestoreDomain keeps each repository's restore id the moment
  it begins, so a Container stopped by a deploy goes on from there.
- **What restore keeps from main, and the Container reuses:** older exports restore, gone aspects keep their
  migration lists (bf427bb8d8, 58220ccc7d); retired agents keep their names (38c0761780, b556818661,
  be413543e7); wikis come back with their repositories, and an administrator can make restored repositories
  public again by name (3d12629b6b, 1b436ec473, 6d1496f034).
- **Left out on purpose:** the acceptance interface's own accounts (27 in the 12-19 backup) and repositories
  (21). They're its fixtures, and a new instance makes its own. Every event with an actor in those 21 was by
  an acceptance agent (589 events; 21 more name no one), so nothing of anyone's is lost.
- **Not landing:** `demo:system --empty` (`feat/188-empty-serve`). It existed only to give the computer
  restore an instance to restore onto.
- **Then:** the notebook's result and row #33 on audit/parity, from a Container restore on a second
  instance of a real githost.ai backup: counts, clones and fsck, wikis, everything private, and no mention
  quoting a stored sentence.

## Plan for #300 (2026-12-19), on githost branch `feat/300-container-restore`

Built on backup-proof's `feat/engine-api-binding` (api-egress.ts `apiEgress(req, url, {ApiService, origin, seal,
methods})`; backup-egress.ts `bucketCall(req, url, bucket, host, writes)`), which lands first. Modelled on the
backup's pieces: engine backup-domain.ts, backup-egress.ts, backup-start.ts, index.ts (BackupEgress,
instanceExportSeal, EngineService /backup), api admin/instance-export.ts (EXPORT_READS, exportReader) and
admin-backup.ts, scripts/backup-scheduled.ts, scripts/backup.Dockerfile.

1. **api, the seal:** `instance-restore`, minted by the engine's RestoreEgress for each call, naming the
   administrator who started the restore; api confirms on every call that they're still a site administrator,
   and takes it only on RESTORE_CALLS, the requests restoreAll makes (accounts, members, teams, identities,
   grants, `POST /api/admin/repos`, a repository's /restore and its uploads, tables and commit, retired names,
   wikis). Beside EXPORT_READS in its own file.
2. **engine:** RestoreDomain ("instance"): `start(backup, by)` refuses while a backup or a restore runs; keeps
   progress in counts and, per repository, its state and restore id the moment it's begun, so a restarted
   Container resumes; IDLE and alarm as the backup's. RestoreEgress: apiEgress with the instance-restore seal
   and methods GET, HEAD, POST, PUT, DELETE; bucketCall with `writes: false` under the backup's host; a
   progress/report route. EngineService `/restore` (GET status, POST start), behind api's
   `GET|POST /api/admin/restore` for a site administrator. The backup schedule waits while it runs.
3. **The Container's script:** `scripts/restore-run.ts` in the backup image: restoreAll with a source that reads
   the backup from the bucket egress instead of a disk (manifest, contents, tables, packs streamed into the
   restore's uploads), asking RestoreDomain where to resume. Where no Container runs (local, tests) it runs as
   a process of its own, as the backup's does.
4. **When it ends:** whoever started it is told (how: githost's notification to that person, to find).
   Publishing stays separate and by name.
5. **Removed in the same change:** `restore`, `restore-all` (and `--only`) and the code only they use in
   scripts/backup.ts; the admin restore routes stop taking a person's token, only the seal. docs/selfhost/
   backup.md says only this: copies may go out of R2 and back in; a restore reads only R2.
6. **Tests:** the round trip in tests/backup moves onto restore-run.ts against a local serve; the acceptance
   tests' restore steps too.
7. **The proof:** a second instance restored by its Container from a real githost.ai backup, with every
   account and repository but the acceptance interface's fixtures back, checked with counts, clones and fsck.
   live-ops deploys it from main (a host of its own, e.g. restore-test.githost.ai, torn down after) once #300
   and the binding's deploy half (outside-watch's) are both on main; its backup schedule is off for the test.
   It's in githost.ai's Cloudflare account, so it reads githost.ai's backups in the same bucket under
   githost.ai's host through the read-only bucket mode: no copy (a copy elsewhere is #301's lost-account case).
   If reading another host's backups needs more than a binding setting, tell selfhost-lead before building
   around it.

**How the restore writes, decided 12-19 (platform-head; selfhost-lead agrees).** The Container's calls carry
the engine's `instance-restore` claim naming the restore's id and the administrator who started it. api takes
it only on RESTORE_CALLS; for each call it gets from auth (a new `POST /service/restore-seal` on
S(api, instance-restore), acting for that administrator) a short-lived principal seal with
`credential: {kind: "instance-restore"}`, which the existing write routes use unchanged as `caller.seal`. It
never leaves api. The alternative, teaching about 18 files of write routes a caller with no seal, was turned
down because it spreads authority out. platform-head's conditions:
- The claim and the seal name the restore by its id. A seal is refused unless that restore is running and was
  started by that administrator, so one that outlives its restore is worth nothing. (Assumption: api checks
  "running and started by" with the engine's RestoreDomain, since api has the engine binding and auth doesn't;
  auth checks they're still a site administrator.)
- RESTORE_CALLS is as narrow as the restore needs, in one place like EXPORT_READS, with a test that a call
  outside it is refused even with a good claim.
- Every write is recorded as that administrator's, marked as a restore, readable afterwards in their audit and
  on what the restore made.
- access-set reads it before it lands.

selfhost-lead's checks:
- On a brand-new instance, the starting administrator's id and site role must survive the accounts step by
  construction (they claimed with their old login), with a test.
- Measure what the per-call mint adds; the export already costs about 240 ms a call.
- Their answers: when it ends, a githost notification to the starting administrator; progress shows on the
  administration page while it runs.

## #300 as built (2026-12-18, githost branch `feat/300-container-restore`, on `feat/engine-api-binding`)

Pushed in pieces; checks on GitHub (away.ts), none locally. What's there:

- **lib/restore-run.ts:** the run (id, who started it, source host and dir, step, counts, starts, end),
  per-repository state (begun with its restore id, done, failed), the Container's progress body and its
  parser, and an administrator's start. `instance-restore` added to ClaimsCredential (lib claims, audit,
  repo acts), so every write's credential names the run.
- **engine:** RestoreDomain ("instance"), RestoreEgress (restore-egress.ts: /api/ through apiEgress
  under a per-call claim, /bucket/ read-only under the run's host, GET /resume, POST /progress),
  restore-start.ts (the backup image with entrypoint `scripts/restore-run.ts`), EngineService
  `/restore` (GET, POST /start, GET /running for api). The backup's schedule refuses while a restore
  runs, and a restore refuses while a backup runs. A Container that exits before the run ends is
  started again by the alarm, up to 5 starts; 24 h limit.
- **The claim names the run in its purpose,** `instance-restore/<run uuid>`, acting `for` the
  administrator. Why: lib's service claims have a fixed key set, and the purpose pattern takes 64
  characters; this keeps the claims format unchanged and still meets platform-head's "names the
  restore by its id". api parses it (admin/instance-restore.ts).
- **api:** restoreWriter before any route (service.ts), and in adminCaller and callerOf: RESTORE_CALLS,
  the engine's running(id, by) (1), auth's new `POST /service/restore-seal` (1) for a principal seal
  with credential `{kind: instance-restore, restore}`; the caller is that administrator on that seal,
  and siteAdmin skips its own check for it (auth just made it). 3 subrequests, = CALLER_CALLS.
  `GET|POST /api/admin/restore` (admin-restore.ts) on S(api, restore).
- **When it ends:** the Container's last write is `POST /api/v3/users/<starter>/messages` (a message to
  their own login, the handover form), on RESTORE_CALLS only for that login. No new mechanism. If the
  engine ends a run itself (time limit, 5 stops), nobody is messaged: status says it.
- **scripts:** restore-run.ts (the Container's run); backup.ts's restoreAll takes a BackupReader and
  where to go on from; `restore`, `restore-all`, `--only`, `publish` and makeOwn are gone.
- **Departure from the plan's item 3, decided:** each repository is brought out of the bucket into the
  Container's scratch disk (one at a time, then deleted) and verified against files.json's sha256s and
  the export's own checksums *before anything of it is written*, rather than streamed straight into the
  restore's uploads. Why: a restore must not write what isn't the backup, and checking first needs the
  bytes in hand; the disk bound is the largest repository (under 2 GB on githost.ai), as the backup's
  read-back already is. Nothing leaves Cloudflare.
- **Acceptance fixtures:** per "How a restore runs", the acceptance org's repositories are now left
  out and counted too (the 12-17 decision to make `acceptance` as an ordinary org is reversed).
- **Resume:** accounts made by a stopped run are taken as made on the next start (their members,
  teams and grants redone); repositories done are passed over; one begun is abandoned (DELETE its
  restore id) and begun again; the accounts step's grants and left-out list are kept in RestoreDomain.
- **Local and tests:** no Container, so `start` records the run and takes the dir as named; the
  process reads its own egress's bucket. tests/backup/restore-local.ts stands in for the intercept,
  the bucket and RestoreDomain's keeping; the instance's own RestoreDomain holds the run, which api
  asks. The round trip now restores through it, stopped after two repositories and started again,
  and judges the whole copy on `uporg/upa-whole` (an ordinary org's), since acceptance repositories
  are left out.
- **Not done yet:** progress on the administration page (the API has it); the selfhost-lead check
  "the starting administrator survives the accounts step, with a test" is by construction (an existing
  login is 409 and left untouched) but has no test of its own; the per-call mint's cost unmeasured.
- *Rests on, unchecked:* routes that demand a signed-in credential (auth's route-guard, caps, signin
  links) aren't among RESTORE_CALLS; if one is, the round trip will say so.

## #300 after selfhost-lead's review (2026-12-19)

Review asked for these, now on the branch (one commit on main):

1. **A restore's writes take only the instance's restore.** api sends the restore routes (a repository's `/restore…` apart from `publish`, a Project's `/restore…`, `/api/admin/projects/restore`) to repo on `S(api, instance-restore)`, only for a caller whose seal credential is `instance-restore`. Anyone else gets 403 `restore-only`, a site administrator's own token included. repo checks this too: `requireRestoreClaims` / `ExportOps.restorer` in `apps/repo/src/export/`, and `RESTORE` in projects-routes. `publish` stays the administrator's. Repository admins can no longer restore into their own repository. The Codespaces-secrets "operators-restore" refusal went with that, since only the instance's restore reaches it now. The general routes the restore also uses (principals, orgs, grants, `POST /api/admin/repos`, wiki make) are unchanged.
2. **The starting administrator across the accounts step, by construction.** Every step after `create` runs only for `fresh` accounts, the ones this run made (or made before a stop). The starter exists before the run, so creating them gets 409 and they're left as they are: same id, same site role, no revocation, identities or plan. Test: `tests/backup/restore-accounts.test.ts`.
3. **Join policy last.** `restoreSignin` (instance name, join policy, invites) moved from restoreAccounts to the end of restoreAll, after repositories, Projects and grants. An open instance opens only once its contents are back. Its repositories stay private until the administrator publishes them.
- The `DELETE /api/principals/:name/token` in RESTORE_CALLS revokes an account the backup has revoked, only for one this run made. Nothing in a restore makes a token.
- access-set's 2 (the bucket is the trust boundary) is written in docs/selfhost/backup.md "Restoring". access-set's 3 (an engine claim outside RESTORE_CALLS gets 403 before anything is asked) is tested in `tests/backup/restore-calls.test.ts`.
- The round trip's single-repository restores (kept-copy, wiki-brought-back, upa-copy, uporg/upa-whole) now go through `restoreSession` (tests/backup/restore-local.ts). It starts a run on the instance with no Container, then makes each request with a fresh engine claim for it, as RestoreEgress does. An administrator's token is refused there now.
- backup-proof's giverRoot (main 8945e879c6) needs nothing more here: `regrant` in scripts/backup.ts sends it on `PUT /api/admin/repos/:r/grants/:login`, which RESTORE_CALLS already has.

For the proof: take its backup after giverRoot and the made_by fix are live on githost.ai (selfhost-lead). Check that a restored agent with a tree-given row still counts as its maker's. Measure the per-call mint cost then.

## The 12-19 local drill, stopped (2026-12-19)

From githost.ai's backup that finished 12-19 04:12Z (89 repositories, 137 accounts), restored with main's
code plus `--empty` on a local serve, on the old computer path.

- **Read back by the backup run:** 89 of 89 verified, 10,928 files, 2.51 GB, 0 problems.
- **Main accepts every manifest:** 0 of 89 name a migration main lacks (192 migrations, 45 aspects). Every
  export has `acts` (1,379 rows, 238 with no role).
- **One repository with `--only`:** restored. (The first one tried was the acceptance org's: see below.)
- **The whole restore:** every account step without a listed failure; 208 retired agents named again for
  history, none left as the ghost. The 21 acceptance repositories failed at once: the admin route answers a
  bare 404 for that owner (a fresh instance's interface already holds the org's login, so making it says
  "name taken" and counts as there; the route gives no reason, worth a line when #300 touches it).
- **Stopped** about 25 minutes into the first large ordinary repository, with free disk at 5.5 GB, below the
  6 GB line, taken by other work (the drill's own state was 0.76 GB). No ordinary repository had finished, so
  counts, clones and fsck didn't run. The copy and the restored state are deleted, as asked.
- **Where a backup's time goes** (55 min, from the copy's timestamps): accounts about 1 min; exports 40.5 min
  one after another, of which one repository took 16 min for 4,052 small CI objects fetched one at a time,
  and 53 small repositories about 15 s each; then verify 7.7 min and read-back 5.6 min. backup-proof is
  building the fixes (several at once, bigger pages, read back as each ends).
- **A backup test, "a repeat export linked 0 of 5 packs":** timing, not a fault. Pack upkeep is still
  swapping when the test exports twice; floor-queue's logged runs showed the same upkeep on both commits.
  My earlier bracketing (4 passes without the queue change, 2 failures with it) was chance in a small sample.

## What 12-17 showed, and why

The 12-17 restore got 6 of 84 back. In the same backup, 78 of the 84 manifests name `answers/1` and 6
don't. I infer that the 6 without it are the 6 that came back; I haven't matched them by name.

1. **answers/1.** The answers aspect's code and its migration file were deleted (record/15 dropped its
   tables). Objects still record answers/1, every export copies the record, and restore treated any
   unknown migration as coming from a newer githost.
2. **acceptance/*, 404.** restore-all leaves out the acceptance interface's own accounts (the
   `acceptance` org, `acceptance-agents` and its 25 agents) and expects the interface to make them. But
   the interface is routed only on the local serve (config/workers.ts: "the local serve's alone"), so on
   any other target the org never exists and its 21 repositories have no owner.
3. **One damaged pack** in githost/selfhost-check: sh-sysdog found it on 12-17, and today's download
   still fails the same pack. That's backup-proof's #32. Its next run re-sends every pack under its
   sha256 key.

## Decisions

**Restore takes an export from an older githost too, not only removed aspects.** The way back from an
upgrade is a backup taken before it, and "done" means restoring with main's code. A backup is always
older than main, and main adds migrations every day, so the old rule ("restores only on the version that
wrote it") refused every real backup within hours, whether or not anything was removed. How it works:
each aspect that owns an exported table is built at the export's own migrations (the list filtered to
what the export names, in the list's order), takes the rows, and then gets the rest of the list applied,
which is exactly what a live object does on its next start. A migration the export names that this
githost doesn't know still refuses it as newer. An export whose migrations of an aspect skip one is
refused as one no githost wrote.
- *Rests on, unchecked:* every shipped migration runs correctly over a populated object. The "schema,
  not data" rule in docs/selfhost/upgrading.md promises it, and live objects depend on it already, but I
  haven't read every migration. The rule has been
  broken once, in auth's ratelimit list (0001 edited in place, 0002 deleted). Restore doesn't replay auth's
  lists, but nothing stops the same in a Repo's.
- *Rests on, unchecked:* the order the export's migrations replay in (the current list's, filtered)
  being one the old object could have had. A migration only ever depends on earlier ones of its own
  aspect or on aspects ahead of it in the list, and those were applied on the old object too.
- *Was wrong:* I assumed no aspect alters another's table. The wiki's migration adds its columns to `repo`,
  and on its branch every restore failed with "no such column: wiki_of" and rolled back. Now an aspect that
  only changes another's tables is rebuilt with them (floor-schema, fb202e51c9). One that also makes a
  lasting table of its own isn't, so keep the two apart.

**One mechanism for a gone aspect: keep its list, ending in a drop** (`apps/repo/src/retired-migrations.ts`).
An aspect's migrations stay in MIGRATIONS after its code goes, with a last one that drops its tables. With
restore replaying older exports forward, that needs no special case: an export from before the drop builds
the tables, fills them, and the drop removes them. The alternative I wrote first was a tombstone list
(aspect, its tables, the migration that dropped them) that restore had to consult. It was a second
mechanism for the same fact, and the decisions removal already kept its lists this way. answers/1 is byte
for byte the file that shipped (3700d59646^), and answers/2 is `DROP TABLE IF EXISTS` for its three tables.
`test/retired-aspects.test.ts` keeps a ledger of every aspect a Repo has had, and fails when one leaves
MIGRATIONS or when a retired list doesn't end by dropping what it made.
- *Checked:* both entries run on every live Repo's next start, so the test starts one that recorded
  answers/1 and lost its tables to record/15, and one that recorded neither. Every table's rows and the
  whole schema come out identical.
- *Cost:* every new Repo makes and drops answers' three tables on its first start. Negligible.

**Only an administrator's own token restores.** `ACCEPTANCE_TOKEN` opens `/acceptance/*` and nothing else, so
a restore with it answers 401 at its first call. An administrator's token gets 401 from `/acceptance/*` in
turn. I had taken the one for the other from comments in the code and never run it, and it reached main
twice: as the local recipe in backup.md, and as a branch in restoreAccounts that made the acceptance agents
through the interface, which no token could ever reach. The suites didn't catch it, since they claim an
administrator and so always took the other branch.

**restore-all makes `acceptance` as an ordinary organization,** so its repositories have their owner. Its 25
agents can't come back, even as placeholders: they belong to the person `acceptance-agents`, a reserved name
no create takes. What they did shows the ghost, and the result counts them separately.
- *Rests on, unchecked:* nothing on a non-interface instance treats `acceptance` specially beyond its
  directory id 1. On such an instance it comes back with a new id.

**A restore names retired agents.** The accounts file holds live agents only. In the 12-17 backup, rows name
311 accounts and 204 of them aren't in it: all agents of organizations, named in 47 of the 84
repositories. Restored as it was, everything they wrote would belong to the ghost, which is most of who did
what. Restore also resolved only live agents, so a restore onto the same instance did this too. Now restore
resolves retired ones, and restore-all first makes each missing agent of an organization a placeholder, the
mechanism imports use for authors from before githost: made already retired, with no token, session, grant
or budget, and refused every path that could revive it. The alternative was exporting retired accounts. It
would keep more (who made them, when they retired), but helps no backup already taken.
- *Rule changed:* auth's POST /agents/placeholders also takes S(api, admin), as POST /agents/restore does.
- *Checked:* auth refuses a new agent any name a retired one had, and no login in this backup belongs to two
  ids, so old words can't move to a different live agent. The exception is a target that already has another
  agent of that name.
- *Left:* a person's retired agents have no placeholder, so they'd show the ghost. This backup has none.
- *Inferred:* that the 204 are retired, from the accounts list leaving out only those. The export doesn't say.

**A wiki is restored into its repository's wiki, never as a repository of its own.** A backup holds a wiki as
`<name>.wiki`. Ordinary creates refuse that name, and the export's ids are the old instance's, so the tie to
the repository has to be made new. restore-all does the repositories first, then asks each one's own object
for an empty wiki, through the same `make` a first page uses, and restores into that.
- An administrator's claim skips the writer check, the archived refusal and the turned-off refusal in `make`:
  the repository may have been either when the backup was taken.
- Who may read the wiki, and whether it's archived or turned off, stay what the repository here says,
  whatever the export's row says. Otherwise a wiki exported a moment apart from its repository could show
  what its repository hides.
- A wiki whose repository wasn't restored in the same run is reported, not attached: a repository of that
  name may be someone else's. The repository is found by its name now, never by an old one.
- *Missing:* an owner who isn't an administrator can't restore a wiki.

**A restored repository comes back private.** backup.md said its visibility comes from the export; no code
does that. The page says so now. Private stays the default: a
backup knows only what was public when it was taken, and publishing a repository made private since can't be
taken back, while one left private is fixed in a minute.

**Publishing again is asked for by name, and stops once anyone has worked in the repository**
(6d1496f034). restore-all lists what the backup had public;
`backup publish <dir> --only …` publishes those named. The instance decides, not the script, and refuses:
- one the backup didn't have public, or that its owner made and the restore only filled;
- one anyone has acted in since. *Changed:* at first only a change of visibility or owner stopped it, so a
  private issue opened between the restore and the publish would have gone public with it. transcript-guard
  saw that;
- a fork, a wiki and an acceptance repository, as an ordinary edit does.
- *Rests on:* the restore's own later steps (collaborators, teams, the wiki) writing nothing to the
  repository's log. Read in the code; the round trip publishes after them, so it checks this.
- *Not checked:* that every write that adds content records an event naming who did it.

## Tests (local, apps/repo)

- export.test.ts, restore: an older export (without pulls/20 and pulls/21, its pulls without
  head_kept_at) restores, and comes out with the column, the index and every pulls migration applied.
  The 12-17 shape (answers/1, no answers/2) restores, and so does a pre-record/15 export with answers
  rows: the tables are dropped after, and answers/2 and record/15 are recorded. A gap is refused, and so
  is an unknown migration (pulls/99).
- retired-aspects.test.ts: 4 of 4 pass.

## Dead ends

- The publish test failed with 401 on a busy machine: it signed its request once and used it minutes
  later, past the signature's life. It signs each request now.

- A first test run "failed" on the answers case because the test staged only the answers table, so the
  repo row came back without default_branch. That was the test's fault, not restore's.
- A test with answers rows *and* record/15 in its migrations can't pass, and shouldn't: record/15 drops
  those tables, so no githost ever wrote that export.

## After the second review of #300, and what comes next (Dec 19)

selfhost-lead read the access part at 68579feb4d and said yes, with one change: `POST /api/principals` now makes a
restore's agent without a token whatever the body asks, so the claim can't get one. Until then only the script said
`token: false`. The branch is held until selfhost-lead has the import trial's copy, which uses
`pnpm backup restore`, the command #300 removes. team-pages lands it.

main moved under it twice: `/api/repos/<owner>/<name>` is two segments now, so RESTORE_CALLS takes that for the
restore routes, while grants and teams still take `owner%2Fname`.

**After #300, in this order, each landing by itself:**
1. Whoever lands second of #300 and settings-pages' refactor/backup-admin-orgs moves RESTORE_CALLS to `/api/admin/orgs…`.
2. The refusal of an export whose migrations this code lacks says "from a newer githost". After floor-schema's fold an
   older one is refused too, so it should name the version the backup records.
3. A whole restore checks every manifest before it makes any account. Accounts carry no migrations, so today a
   backup that can't restore here makes its accounts first and then fails at each repository. Looks cheap; measure it.
4. scripts/backup.ts stops reading formats nothing in the bucket uses.
5. **One repository from a backup**, into the live instance. Decided with selfhost-lead:
   - Its content alone, private, with its owner (made again if they're gone). No grants: someone removed since was
     removed for a reason, and a restore that lets them back in is a mistake nobody would notice. The result lists
     who had access in the backup.
   - A name that's taken is refused, and the administrator can give a new one.
   - An account that's still there is left alone, so this is about repositories, not accounts.
   - It never touches the instance's name, join policy or invites, which a whole restore puts back last.
   - Its statuses' `said` copies come back numbered from Said.RESTORED, but the speaker's home isn't restored, so
     the status they copy is the home's own, said live. Removing it, which is how a secret or a person's details
     come out everywhere, has to find those copies. That depends on backup-proof's index of every status said
     (on githost main as 9eb929e87f); a partial index on restored rows wouldn't reach them.
6. **Progress within a repository, and its files several at a time.** On proof, githost/githost's 4,443 files went one
   call at a time at about 200 a minute. The count and bytes moved only when the repository finished, so for over 20
   minutes progress looked like a stall until api's logs showed the calls. Report files and bytes as they're written.
7. **A restore leaves join closed.** Today its last step puts back the backup's join policy, so an instance that was open opens
   by itself at the end. It should put back the name and invitations, leave join closed, and report the backup's policy, as
   `wasPublic` does for repositories, so the administrator opens it once they've looked. Agreed with selfhost-lead, Dec 19.

**Building an export's tables at its own migrations and bringing them forward stays** (restore-sql.ts). A whole
instance is restored by the version that made the backup, so it looks like code for old versions. But one repository
comes back into an instance deployed since, and without this every storage change would make the earlier backups useless
for that. It reaches back to the fold and no further.

## #300 on main, and the proof on a second instance (Dec 19)

#300 landed on githost main as 5638b6e0d8, with the download folder check as e9453e88f3. Before landing it passed on
GitHub: types, api's and auth's suites, the backup unit tests, the round trip, the scheduled backup, engine's suite and
repo's export, restore and Projects tests. Those runs were on commits just before the last rebases, which touched only
docs and tests. The first GitHub run found the backup image couldn't be built: .dockerignore kept out the restore's
script and a file it imports. tests/backup/image.test.ts now follows both entry points.

**The proof, as planned:** outside-watch deploys main with #300 at proof.githost.ai (`TRY=proof`, the program's `try/`
tools), with its scheduled backup off. It claims it as `operator`, a login that isn't in githost.ai's backup, through
the program's passphrase-locked OIDC provider. It restores from githost.ai's first scheduled backup made once #300 is
live there, with `host: "githost.ai"`: the same Cloudflare account and bucket, and the restore only reads under that
host. I check with an ordinary account and count the claimer apart. The restore's last step reopens join as the backup
had it, so outside-watch closes it again when the restore ends. The instance comes down the same day, and its address
goes to nobody outside the program.

**Not yet tried:** the docs' advice to claim a new instance with your own login from the backup. This proof claims
with a login that isn't in the backup, because signing in as a backup's person needs the owner.

## The proof's first run, and what it found (Dec 19)

**What ran.** proof.githost.ai ran githost 448444405f3b, claimed by `operator`. selfhost-lead took a backup of githost.ai
by hand on the same version (`backups/20261220T004626Z-448444405f3b`: 89 repositories, 198 accounts, 4 Projects,
11,849 files, all with sha256). outside-watch started the restore at 4:56 PM, and it ran on one start (its Container was
never restarted) until 6:03 PM, when it ended not ok. agent-programs wrote what the backup holds, as counts and refs, to
a file outside any repository. I checked with an ordinary account that a grant script (projects/selfhost/tools/proof/)
gave read on every restored repository. Then `proof/check.ts` cloned each repository, ran `git fsck --full`, and compared
its refs with the backup's refs.jsonl. The files that named anything are deleted, and proof was torn down the same evening.

**What came back, in counts:**
- Accounts: 198 in the backup = 171 restored + 27 of the acceptance interface's left out (its two holders and their
  agents). 208 retired accounts named.
- Repositories: 66 of the 68 restorable, plus 21 of the interface's left out. **All 66 cloned, passed fsck, and had
  every branch, tag and landing ref the backup had, at the same commit.** Their only difference is 159 `refs/pull/…` refs
  in 34 of them, which githost serves from pull requests and a backup's refs don't list. 7 have no refs, as in the
  backup.
- Projects: 4 of 4. Invitations: the backup had none, so this run didn't test them.
- Rate: about 200 files a minute, one call each. githost/githost's 4,443 files (mostly CI logs) took about 25 minutes,
  and 4.0 GB went in all.

**What didn't, and why: two bugs in #300 that only a real backup reached.**
1. **githost/githost's commit never took effect** (0 of its 78 refs). Its object's log says `Durable Object storage
   operation exceeded timeout which caused object to be reset`. The commit put all 186,866 staged rows in from JS, one
   INSERT each, rebuilt what's derived, and brought the aspects forward, all in one request. A Durable Object writes a
   request's changes at once, and that outgrew it, so all of it rolled back. The Container had given up at 60 s already.
   Its wiki was then rightly skipped. The repository's mix is 75 tables and 59.2 MB of JSON, led by repo_events (90,836
   rows, 36.4 MB), ref_log (36,013), commit_pushes (35,592) and ci_checks (3,298). The round trip's repositories are a
   few hundred rows each, so nothing there came near it. Fix: fix/restore-commit-steps, below.
2. **The restore stopped at the first agent's grant.** `PUT /api/admin/accounts/:login/grant` asked auth's `GET /tree`
   with S(api, admin), which /tree doesn't take (403 "This route takes other claims"). It asks only when the person who
   chose an agent's grant isn't its owner, i.e. an organization's agent, and the round trip had none. So no agent's
   grant came back, and the steps after it (sign-in, invitations, join) never ran: join stayed `invite`. Fixed on main
   as e203cb691: it asks with the front's `tree` seal, as the backup's export does. admin.test.ts checks the seal, and the
   round trip gives uporg's tr-org a person's choice.
- Not a bug: githost.ai's plan for `githost` couldn't be put back, because proof had no `PLANS` set (404 plans-off). That
  was a setting proof lacked, not something the restore did.

**Every restore route reached.** The round trip now prints the RESTORE_CALLS routes its restore never calls. On
e203cb691 that's 10: PUT accounts/:name, revoke, the principal token's DELETE, plan, rate_limit, DELETE restore/:id,
multipart uploads (start, part, complete), and keys. selfhost-lead's rule for them: where the round trip's data lacks a
case the restore really has, the seed gets it; where the restore never calls a route with any data, the route leaves
RESTORE_CALLS.

## The commit in steps (on githost main: cf9464f89, 632a0d988, 46fbd8b1c)

architect read it before it landed. At its word, the alarm arms in a `finally` (a minute on after a failure), a staging older code left counts as nothing staged and is never upgraded, and `committing` is held in memory, read once a wake. Measured on GitHub's machines at githost/githost's real size for its three largest tables: 162,451 rows in 82 calls, a median of 22 ms a call and 71 ms at most.


`POST …/restore/:id/commit` is now one bounded call, at most 2,000 rows and 4 MB of their staged JSON, answering
`{done, rows}`, and the client asks until it's done. Each call goes on where the last stopped:
- **Begin** (the first call): reserve the bytes at the payer, make the rebuilt aspects at the export's migrations, and
  put the repository's own row back at once, since the object is this repository throughout. Bounded by the migrations:
  the repository is empty.
- **Rows:** each table after every table it references, from PRAGMA foreign_key_list (releases before assets, issue
  numbers before issues, deployments before their statuses; acts reference earlier acts and go in staged order). Each
  row put in leaves staging, so a call asked again takes the next. The references a call's rows make are looked up
  before it ends, because SQLite checks deferred ones only when the request's transaction ends, after we've answered,
  and a whole `foreign_key_check` grows with the tables. In-flight CI ends cancelled, unfinished uploads and automatic
  merges are dropped, and pack keys are moved as each row goes in, not by UPDATEs over whole tables at the end.
- **Forward:** the aspects up to this githost's migrations (schema, as any object's wake after a deploy), the identity
  with the export's settings, and the counters and fan-out.
- **Derive:** the latest check and status, review verdicts, watch globs, open merges and their bases, each a page at a
  time by its key, charged the rows it takes.
- **Last:** the push-hook schedule (one registration), the sweep request, the settle, the `repo.edited` event, and
  staging dropped but for its state, so a done commit asked again answers done.

While a commit holds the repository, every other route answers 503 `restoring`, and the queue waits: RepoDomain arms
its alarm for the staging's end instead. A commit dropped, or still unfinished when its day is up, is **undone** a
step at a time by the alarm, at most 2,000 rows each, referencing tables first. Then its aspects are made again
empty and the reservation released. The first step refuses while a drain is running (503, which the client retries),
so no drain carries on into a half-made repository.

**Why the Container drives it, not the repository's own queue.** The restore already has one driver that survives a
stop: RestoreDomain starts the Container again, and it goes on from what it recorded. The Container now records a
repository as committing before its first commit call, and once started again it goes on committing instead of abandoning
and re-uploading (4,443 files was 25 minutes). A second driver inside the repository would duplicate that and need its
own way to report progress to the run. The repository's alarm also belongs to its queue (scheduleNextAlarm moves and
deletes it), so a self-stepping commit would have to share it. What can't wait for a Container, undoing a commit nobody
will finish, is the alarm's, and only that.

**Assumptions, not yet measured in production:** that 2,000 rows a call sits well inside the storage limit. The staging
pages of 5,000 rows went in fine on proof, but those are one table with no index. That dropping a table emptied a step at a
time is cheap. That migrations stay schema (docs/contributing/storage.md), since a data migration over a restored repository
would be one step. The measurement test (export.test.ts, `RESTORE_SCALE=1`) builds githost/githost's three largest tables
at their real size and times each call locally on GitHub's machines.
