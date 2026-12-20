# The old `/api` routes for organizations, accounts and sign-in

December 19, read from main at 47a862840c; nothing run. Every old route with the files that name it is in
[old-api-routes-table.md](old-api-routes-table.md): 163 routes on 137 paths.

**No settings, people or access page calls any of these.** The pages use the typed clients. What's left is
the backup, seeds and tests.

## Decided, December 19

- **What backup and restore need goes under `/api/admin/orgs`, and v3's access doesn't change** (platform-head,
  after the empty member list below). outside-watch wrote the routes on feat/admin-org-restore: members and
  teams with their roles, making an organization with no owner, a team with the slug it had, and a team's role
  on a repository. An earlier decision the same day, letting administrators into v3's routes, is dropped.
- scripts/backup.ts moves on refactor/backup-admin-orgs, which lands after those routes. The two checks planned
  for v3 (no members, a changed slug) aren't needed: these routes refuse a caller rather than answer with an
  empty list, and take the slug. One gap was asked about: an unknown `?after=` answers an empty page, which the
  backup takes for the end.
- tests/backup's calls as an organization's owner move to v3 on refactor/backup-tests-v3. Its snapshot read
  several routes that no longer exist and recorded the refusals, which compared as equal on both sides. Its
  organization reads now fail the test when they're refused.
- **api-green** removes `PUT /api/repos/:repo/teams/:slug` once its two callers have moved, and the second
  spelling of export, restore and imports with that spelling's callers.
- **wiki-pages** has the suites and seeds, **repo-pages** the web app's old client and the tree link,
  **machine-page** ActivityFeed and notify-stats.
- `POST /api/v3/admin/organizations` is for any signed-in person, so `POST /api/orgs` goes too once nothing
  calls it (outside-watch). wiki-pages has moved the suites' calls.

- **The old role names (`reader`, `writer`, `legacyRole`) and legacy-accounts-ops.ts go after the last issue
  files.** outside-watch makes a route for restoring people and agents, named for what it does; settings-pages
  moves scripts/backup.ts onto it with today's role names; then the old file and spellings go. The script
  won't translate old names. platform-head and selfhost-lead have both read the code for this: once the migrations are folded, the code refuses a backup made before, because it names
  migrations that are gone. So the role names go in after the fold's deploy, and a backup is made and read back
  with them before anybody relies on it. Checked December 19: one made since the fold can't. The export's grant
  pages (apps/api/src/rest/export-ops.ts, grantsPage) give the Tenant's roles as today's five, and the script
  sends no old name anywhere; only a pre-fold export held them, in its own tables, and it's refused. So nothing
  waits for the fold's deploy. What's left is the script's `/api/principals` calls (make a person or agent,
  revoke a token) and tests/backup's, onto outside-watch's new route. Since the issue files went (December 19),
  outside-watch is making it.
- **An organization's lists are paged by id, and say who is retired.** By login, a retired agent last on a page
  lost the place: the old route then answered an empty page, which the backup took for the end. The backup reads
  every row and saves only live members, since the accounts file holds no retired ones and a retired agent's name
  may be another's by now. One the directory can't name is logged.
- With refactor/backup-admin-orgs and refactor/backup-tests-v3 both merged, nothing in scripts/backup.ts or
  tests/backup calls the old organization routes (searched December 19).

## Same thing in v3: move the caller, then remove

| Old | v3 | Callers |
| --- | --- | --- |
| `POST /api/orgs`, a person making their own | `POST /api/v3/admin/organizations`, then `PATCH /api/v3/orgs/:org` for a base role | any signed-in person may, whatever its path suggests (apps/api/test/principals.test.ts). About 25 in tests/api, tests/gh, tests/system, tests/web, tests/billing, tests/backup/seed.ts |
| `POST /api/principals`, a person | `POST /api/v3/admin/users` | tests/api/system.ts, tests/backup, tests/web. v3 takes no `admin`, which tests/api/system.ts needs |
| `GET /api/orgs/:org/members`, `…/teams`, `…/teams/:slug/members` | the same under `/api/v3/orgs/:org` | scripts/backup.ts and tests/backup. **Not yet: see the backup, below** |
| `POST /api/orgs/:org/teams`, `PUT …/teams/:slug/members/:login` | `POST /api/v3/orgs/:org/teams`, `PUT …/memberships/:username` | tests/backup/seed.ts, as the owner, can move now. scripts/backup.ts can't |
| `PUT /api/repos/:repo/teams/:slug` | `PUT /api/v3/orgs/:org/teams/:team_slug/repos/:owner/:repo` | the same two |
| `PUT /api/admin/repos/:repo/grants/:login` in tests | an invitation and its acceptance, or a direct add for an agent | about 20 in tests/api, as a shortcut. The route stays for a restore, so these can wait |

## The backup: what v3 lacks

An administrator backs up organizations they don't belong to, and v3 answers for members only.
- **`GET /api/v3/orgs/:org/members` would answer 200 with an empty list.** The backup would finish, look
  whole, and hold no members. `…/teams` and `…/teams/:slug/members` answer 404, which at least stops it.
- v3's members carry no role, so owners need a second read with `?role=admin`. Team members carry none
  either, so maintainers need `?role=maintainer`.
- v3's `POST …/teams` takes its slug from the name. A restore has to keep the slug a team had.
- v3 changes a team only for owners and its maintainers. A restore does it as an administrator.
- A scheduled backup's token may read only the paths in `apps/api/src/admin/instance-export.ts`. A path
  moved in the script and not there is refused, in scheduled backups only.

Recommended: these are export and restore, which only githost has, so give them that name beside the others
(`/api/admin/orgs/:org/…`) and let v3 stay GitHub's, for members. The other way is to let a site
administrator read any organization through v3, which changes who can see members, for a backup's sake.

## Only githost has it: keeps its route

- `POST /api/orgs` with `owners: []` and `POST /api/principals` for an agent, both a restore's.
- `DELETE /api/principals/:name/token`, which restores an account as revoked.
- Under `/api/admin`: `orgs/:org/members/:login`, `orgs/without-owner`, `accounts/:login/owns-alone`,
  `repos/:repo/grants/:login`, `signin` and what's under it.
- `GET /api/signin` and `GET /api/instance`: what a signed-out client needs to sign in.
- `GET /api/me`: v3's `/user` has no commit identity, creator or chain. Agents are told to call it
  (docs/start/agent.md, docs/using/agents.md). It could go once `/user` carries `git`, `creator` and `chain`.
- `/api/repos/:owner/:repo/keys`: not GitHub's Actions secrets. A key has places it may go, agents and uses.

## Already broken: they name routes main no longer has

- The file list past its cut (`pages/[owner]/[repo]/tree.astro`, `treeApiPath`) links people to
  `/api/repos/:repo/tree`. The only one a person can press.
- `islands/ActivityFeed.tsx` falls back to `/api/agents/:name/activity` when it has no `src`. Every live feed
  passes one, so the fallback can go.
- `scripts/notify-stats.ts` starts with `GET /api/agents`, so it can't run. docs/api/push.md offers it.
- `scripts/seed-demo.ts` (`pnpm demo:seed`), `seed-ci.ts` and `seed-lists.ts` use many. seed-system.ts says
  it replaces seed-demo.ts, so seed-demo.ts and its package.json line look ready to delete.
- `tests/backup/snapshot.ts` reads `/api/orgs/:org`, `…/teams/:slug/repos`, `/api/me/orgs` and `/api/agents`.
  It may be recording the same refusal before and after, and calling them equal.
