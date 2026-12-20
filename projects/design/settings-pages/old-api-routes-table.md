# githost's old `/api` routes and who names them

Every route in `apps/api/src/routes.ts` under `/api/` and not `/api/v3`, read on December 19 from main at
47a862840c. The numbers are lines naming the route, comments included; api's own tests are left out, and at
most nine files are listed. A path built from variables (`${org}/members` in `scripts/backup.ts`) isn't
found this way, so a dash means "look", not "nobody". What to do about the organization, account and
sign-in ones is in [old-api-routes.md](old-api-routes.md).

| Route | Methods | Named in | Docs |
| --- | --- | --- | --- |
| `/api/admin/accounts/:login/grant` | PUT | scripts/backup.ts(3) apps/auth/src/agents/agents-ops.ts(1) tests/system/public-reads.test.ts(1) | api/auth.md(1) selfhost/backup.md(1) |
| `/api/admin/accounts/:login/identities` | POST | apps/auth/src/routes.ts(1) scripts/backup.ts(1) tests/backup/round-trip.ts(1) | api/auth.md(1) |
| `/api/admin/accounts/:login/owns-alone` | GET | - | api/accounts.md(1) api/auth.md(1) |
| `/api/admin/accounts/:name` | GET | scripts/backup.ts(5) tests/backup/client.test.ts(4) tests/backup/export-reads.test.ts(3) packages/directory/src/read.ts(1) | api/auth.md(1) |
| `/api/admin/backup` | GET POST | packages/lib/src/backup-run.ts(4) apps/engine/src/backup-domain.ts(1) apps/engine/src/backup-egress.ts(1) scripts/backup-scheduled.ts(1) | selfhost/backup.md(1) |
| `/api/admin/export/accounts` | GET | scripts/backup.ts(3) tests/backup/client.test.ts(3) tests/backup/export-reads.test.ts(1) | api/auth.md(1) |
| `/api/admin/instance` | GET PUT | apps/engine/src/backup-domain.ts(2) tests/signin/run.ts(2) packages/lib/src/backup-run.ts(1) scripts/backup.ts(1) | api/auth.md(1) selfhost/backup.md(1) |
| `/api/admin/instance/deploy` | POST | scripts/selfhost/deploy-record.ts(3) apps/engine/src/backup-domain.ts(1) packages/lib/src/backup-run.ts(1) scripts/selfhost/deploy-record.test.ts(1) | selfhost/backup.md(1) selfhost/deploy.md(1) |
| `/api/admin/orgs/:org/members/:login` | PUT | tests/web/run.ts(2) scripts/backup.ts(1) tests/backup/seed.ts(1) | api/auth.md(1) api/v3.md(1) |
| `/api/admin/orgs/without-owner` | GET | - | api/accounts.md(1) |
| `/api/admin/pitr` | POST | scripts/backup.ts(1) | api/auth.md(1) selfhost/backup.md(1) |
| `/api/admin/projects` | GET | scripts/backup-projects.ts(2) tests/backup/export-reads.test.ts(1) tests/backup/projects.test.ts(1) | - |
| `/api/admin/projects/:id/export` | POST | scripts/backup-projects.ts(1) tests/backup/export-reads.test.ts(1) tests/backup/projects.test.ts(1) | - |
| `/api/admin/projects/:id/export/:export` | DELETE GET | - | - |
| `/api/admin/projects/:id/export/:export/tables/:table` | GET | - | - |
| `/api/admin/projects/:id/restore/:restore` | DELETE | scripts/backup-projects.ts(1) tests/backup/projects.test.ts(1) | - |
| `/api/admin/projects/:id/restore/:restore/commit` | POST | - | - |
| `/api/admin/projects/:id/restore/:restore/repositories/:repo` | POST | - | - |
| `/api/admin/projects/:id/restore/:restore/tables/:table` | POST | - | - |
| `/api/admin/projects/restore` | POST | tests/backup/projects.test.ts(3) scripts/backup-projects.ts(1) | - |
| `/api/admin/repos` | GET POST | apps/engine/test/backup-egress.test.ts(4) scripts/backup.ts(4) tests/backup/export-reads.test.ts(4) scripts/count-stored-names.ts(2) tests/backup/round-trip.ts(2) | api/auth.md(2) |
| `/api/admin/repos/:repo/check` | GET | scripts/count-stored-names.ts(2) | - |
| `/api/admin/repos/:repo/grants/:login` | PUT | tests/api/run.ts(5) tests/api/mcp.ts(3) scripts/backup.ts(2) tests/api/on-system.ts(2) tests/api/ci.ts(1) tests/api/delegation.ts(1) | api/auth.md(1) |
| `/api/admin/repos/:repo/kept/expire` | POST | apps/repo/src/refs/refs-domain.ts(1) | - |
| `/api/admin/repos/:repo/reclaim` | GET POST | tests/system/kept-removed.test.ts(1) tests/system/reclaim-cycle.measure.ts(1) | - |
| `/api/admin/signin` | GET PUT | tests/signin/run.ts(13) scripts/backup.ts(2) tests/web/run.ts(2) apps/engine/test/backup-egress.test.ts(1) tests/backup/export-reads.test.ts(1) | api/auth.md(3) |
| `/api/admin/signin/invites` | POST | tests/backup/round-trip.ts(2) tests/signin/run.ts(2) scripts/backup.ts(1) tests/web/run.ts(1) | api/auth.md(1) |
| `/api/admin/signin/links` | POST | tests/signin/run.ts(6) scripts/seed-system.ts(2) tests/web/run.ts(2) apps/web/src/pages/join/link.astro(1) | api/auth.md(2) |
| `/api/admin/signin/links/:login` | DELETE | tests/signin/run.ts(2) | api/auth.md(1) |
| `/api/events` | GET | tests/api/run.ts(9) tests/api/collab.ts(7) tests/api/tokens.ts(4) packages/rest/src/events.ts(3) tests/api/ci.ts(3) | api/events.md(3) using/notifications.md(3) |
| `/api/graphql` | POST | tests/api/graphql.ts(6) tests/api/limits.ts(4) tests/web/run.ts(4) tests/api/run.ts(3) | api/gh.md(3) api/graphql.md(2) |
| `/api/instance` | GET | tests/signin/run.ts(3) tests/backup/export-reads.test.ts(2) apps/web/src/middleware.ts(1) packages/lib/src/code-version.ts(1) | selfhost/deploy.md(2) api/auth.md(1) |
| `/api/me` | GET | tests/api/files.ts(3) packages/rest/src/me.ts(2) tests/api/oauth.ts(2) | start/agent.md(3) using/agents.md(3) api/auth.md(2) |
| `/api/orgs` | POST | tests/web/run.ts(11) tests/api/run.ts(4) scripts/backup.ts(2) tests/api/agents.ts(2) tests/api/plans.ts(2) tests/api/v3.ts(2) tests/gh/cmd-project.ts(2) | - |
| `/api/orgs/:org/members` | GET | tests/backup/export-reads.test.ts(1) tests/backup/snapshot.ts(1) | api/accounts.md(1) |
| `/api/orgs/:org/teams` | GET POST | tests/backup/export-reads.test.ts(1) tests/backup/seed.ts(1) tests/backup/snapshot.ts(1) | api/accounts.md(1) |
| `/api/orgs/:org/teams/:slug/members` | GET | tests/backup/client.test.ts(2) tests/backup/export-reads.test.ts(2) tests/backup/snapshot.ts(1) | api/accounts.md(1) |
| `/api/orgs/:org/teams/:slug/members/:login` | PUT | tests/backup/seed.ts(1) | - |
| `/api/principals` | POST | scripts/backup.ts(2) tests/api/system.ts(2) tests/backup/round-trip.ts(2) tests/web/run.ts(2) scripts/seed-ci.ts(1) | api/auth.md(2) api/accounts.md(1) |
| `/api/principals/:name/token` | DELETE | scripts/backup.ts(1) scripts/seed-demo.ts(1) tests/backup/seed.ts(1) | api/accounts.md(1) api/auth.md(1) |
| `/api/repos/:owner/:repo/board/columns` | POST | - | api/issues.md(1) |
| `/api/repos/:owner/:repo/board/columns/:value` | DELETE PATCH | - | api/issues.md(2) |
| `/api/repos/:owner/:repo/conversations` | POST | tests/api/conversations.ts(1) tests/api/record.ts(1) | api/issues.md(1) |
| `/api/repos/:owner/:repo/export` | POST | - | - |
| `/api/repos/:owner/:repo/export/:id` | DELETE GET | - | - |
| `/api/repos/:owner/:repo/export/:id/collaborators` | GET | - | - |
| `/api/repos/:owner/:repo/export/:id/keys/:part` | GET | - | - |
| `/api/repos/:owner/:repo/export/:id/object` | GET | - | - |
| `/api/repos/:owner/:repo/export/:id/objects` | GET | - | - |
| `/api/repos/:owner/:repo/export/:id/shut-out` | GET | - | - |
| `/api/repos/:owner/:repo/export/:id/tables/:table` | GET | - | - |
| `/api/repos/:owner/:repo/export/:id/teams` | GET | - | - |
| `/api/repos/:owner/:repo/imports` | POST | - | using/repositories.md(1) |
| `/api/repos/:owner/:repo/imports/:id/complete` | POST | - | - |
| `/api/repos/:owner/:repo/imports/:id/parts/:n` | GET PUT | - | - |
| `/api/repos/:owner/:repo/issues/counts` | GET | packages/rest/src/record.ts(1) | api/issues.md(1) api/record.md(1) |
| `/api/repos/:owner/:repo/issues/schema` | GET | crates/engine/src/config.rs(1) packages/rest/src/record.ts(1) | api/issues.md(1) api/mcp.md(1) api/record.md(1) program/issues.md(1) |
| `/api/repos/:owner/:repo/keys/:name` | DELETE GET PUT | tests/web/run.ts(2) apps/repo/src/keys/keys-http.ts(1) tests/backup/seed.ts(1) | api/repositories.md(1) |
| `/api/repos/:owner/:repo/keys/:name/agents/:login` | DELETE PUT | - | - |
| `/api/repos/:owner/:repo/keys/:name/mirror` | DELETE PUT | - | - |
| `/api/repos/:owner/:repo/keys/:name/uses` | GET | - | - |
| `/api/repos/:owner/:repo/keys/:name/workflows` | DELETE PUT | - | - |
| `/api/repos/:owner/:repo/keys/asks` | GET POST | tests/web/run.ts(1) | - |
| `/api/repos/:owner/:repo/keys/asks/:id` | DELETE PUT | - | - |
| `/api/repos/:owner/:repo/mirror` | DELETE GET PUT | - | - |
| `/api/repos/:owner/:repo/mirror/push` | POST | - | - |
| `/api/repos/:owner/:repo/projects` | GET POST | tests/api/record.ts(5) packages/rest/src/record.ts(2) | api/projects.md(3) api/record.md(3) using/overview.md(2) start/agent.md(1) |
| `/api/repos/:owner/:repo/record` | GET | tests/web/run.ts(6) tests/api/files.ts(3) packages/rest/src/record.ts(2) tests/system/session-start.test.ts(2) apps/mcp/src/tools/record-tool.ts(1) | api/mcp.md(3) api/projects.md(1) api/record.md(1) |
| `/api/repos/:owner/:repo/restore` | POST | - | - |
| `/api/repos/:owner/:repo/restore/:id` | DELETE | - | - |
| `/api/repos/:owner/:repo/restore/:id/commit` | POST | - | - |
| `/api/repos/:owner/:repo/restore/:id/keys/:part` | POST | - | - |
| `/api/repos/:owner/:repo/restore/:id/object` | PUT | - | - |
| `/api/repos/:owner/:repo/restore/:id/tables/:table` | POST | - | - |
| `/api/repos/:owner/:repo/restore/:id/uploads` | POST | - | - |
| `/api/repos/:owner/:repo/restore/:id/uploads/:upload/complete` | POST | - | - |
| `/api/repos/:owner/:repo/restore/:id/uploads/:upload/parts/:n` | PUT | - | - |
| `/api/repos/:owner/:repo/restore/publish` | POST | - | - |
| `/api/repos/:repo/export` | POST | tests/backup/client.test.ts(3) apps/engine/test/backup-egress.test.ts(2) apps/engine/test/backup-egress-workerd.test.ts(1) | api/repositories.md(1) |
| `/api/repos/:repo/export/:id` | DELETE GET | packages/lib/test/backup-run.test.ts(5) tests/backup/client.test.ts(5) apps/engine/test/backup-egress.test.ts(1) apps/repo/src/export/export.ts(1) | - |
| `/api/repos/:repo/export/:id/collaborators` | GET | - | - |
| `/api/repos/:repo/export/:id/keys/:part` | GET | packages/lib/test/backup-run.test.ts(2) | - |
| `/api/repos/:repo/export/:id/object` | GET | packages/lib/test/backup-run.test.ts(3) apps/engine/test/backup-egress.test.ts(1) | - |
| `/api/repos/:repo/export/:id/objects` | GET | - | - |
| `/api/repos/:repo/export/:id/shut-out` | GET | - | - |
| `/api/repos/:repo/export/:id/tables/:table` | GET | tests/backup/client.test.ts(1) | - |
| `/api/repos/:repo/export/:id/teams` | GET | - | - |
| `/api/repos/:repo/imports` | POST | - | api/repositories.md(1) |
| `/api/repos/:repo/imports/:id/complete` | POST | - | - |
| `/api/repos/:repo/imports/:id/parts/:n` | GET PUT | - | - |
| `/api/repos/:repo/restore` | POST | - | api/repositories.md(1) |
| `/api/repos/:repo/restore/:id` | DELETE | - | - |
| `/api/repos/:repo/restore/:id/commit` | POST | - | - |
| `/api/repos/:repo/restore/:id/keys/:part` | POST | - | - |
| `/api/repos/:repo/restore/:id/object` | PUT | - | - |
| `/api/repos/:repo/restore/:id/tables/:table` | POST | - | - |
| `/api/repos/:repo/restore/:id/uploads` | POST | - | - |
| `/api/repos/:repo/restore/:id/uploads/:upload/complete` | POST | - | - |
| `/api/repos/:repo/restore/:id/uploads/:upload/parts/:n` | PUT | - | - |
| `/api/repos/:repo/teams/:slug` | PUT | - | api/repositories.md(1) |
| `/api/runner` | DELETE GET | apps/engine/test/container-life.test.ts(11) crates/githostd/src/api.rs(9) apps/engine/test/agent-egress.test.ts(3) apps/engine/src/routes.ts(2) tests/runner/container/gateway.ts(2) tests/runner/githostd.ts(2) | api/runners.md(3) |
| `/api/runner/channel` | GET | crates/githostd/src/socket.rs(6) crates/githostd/tests/support/mod.rs(2) tests/runner/githostd.ts(2) | api/runners.md(2) |
| `/api/runner/ci/jobs/:repoId/:jobId` | POST | tests/api/ci.ts(6) apps/engine/test/runner-egress.test.ts(2) crates/runner/src/gateway.rs(2) crates/runner/tests/e2e.rs(2) apps/engine/src/routes.ts(1) crates/runner/src/main.rs(1) tests/api/fake-runner.ts(1) | - |
| `/api/runner/ci/jobs/:repoId/:jobId/artifacts` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/artifacts/:artifactId/abort` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/artifacts/:artifactId/complete` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/artifacts/:artifactId/parts/:n` | PUT | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/artifacts/:artifactId/zip` | GET | tests/api/ci.ts(1) | - |
| `/api/runner/ci/jobs/:repoId/:jobId/caches` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/caches/:cacheId` | GET | tests/api/ci.ts(1) | - |
| `/api/runner/ci/jobs/:repoId/:jobId/caches/:cacheId/abort` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/caches/:cacheId/complete` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/caches/:cacheId/parts/:n` | PUT | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/caches/lookup` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/log` | POST | apps/engine/test/runner-egress.test.ts(2) | - |
| `/api/runner/ci/jobs/:repoId/:jobId/log/parts/:seq` | POST | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/runs/:runId/artifacts` | GET | - | - |
| `/api/runner/ci/jobs/:repoId/:jobId/summary` | PUT | - | - |
| `/api/runner/claude` | POST | apps/engine/test/agent-egress.test.ts(3) apps/engine/test/container-life.test.ts(3) apps/engine/src/agent-githost.ts(1) | - |
| `/api/runner/claude-login` | POST PUT | apps/engine/src/agent-login.ts(2) apps/engine/test/agent-login.test.ts(2) | - |
| `/api/runner/claude-login/carry` | POST PUT | apps/engine/test/agent-login.test.ts(4) apps/engine/src/agent-login.ts(2) | - |
| `/api/runner/claude-login/lease` | DELETE POST | apps/engine/test/agent-login.test.ts(4) apps/engine/src/agent-login.ts(3) | - |
| `/api/runner/claude/used` | POST | apps/engine/test/agent-egress.test.ts(4) apps/engine/src/agent-githost.ts(1) | - |
| `/api/runner/ended` | POST | apps/engine/test/container-life.test.ts(3) apps/engine/src/container-life.ts(1) apps/engine/test/agent-egress.test.ts(1) apps/repo/src/runner-queue/runner-queue-client.ts(1) | - |
| `/api/runner/jobs/:id/ack` | POST | crates/githostd/tests/e2e.rs(8) tests/api/plugin.ts(5) crates/githostd/tests/walls.rs(2) tests/api/roles.ts(2) apps/engine/test/agent-egress.test.ts(1) crates/githostd/src/api.rs(1) | api/runners.md(1) |
| `/api/runner/jobs/take` | POST | tests/api/plugin.ts(5) apps/engine/test/agent-egress.test.ts(2) tests/system/rows-world.ts(2) tests/system/transcript-private.test.ts(2) apps/engine/test/runner-egress.test.ts(1) crates/githostd/src/api.rs(1) | api/runners.md(2) |
| `/api/runner/keys` | GET | apps/engine/src/agent-keys.ts(4) apps/engine/test/agent-keys.test.ts(1) | - |
| `/api/runner/keys/use` | POST | apps/engine/src/agent-keys.ts(8) apps/engine/test/agent-keys.test.ts(1) | - |
| `/api/runner/ran` | POST | apps/engine/src/container-life.ts(1) apps/engine/test/container-life.test.ts(1) apps/repo/src/runner-queue/runner-queue-client.ts(1) | - |
| `/api/runner/report` | POST | crates/githostd/tests/e2e.rs(7) apps/engine/test/agent-egress.test.ts(2) crates/githostd/src/api.rs(1) scripts/demo-team.ts(1) tests/runner/container/gateway.ts(1) | api/runners.md(1) |
| `/api/runner/secrets` | POST | apps/engine/src/codespace-secrets.ts(3) apps/engine/test/codespace-secrets.test.ts(1) | - |
| `/api/runner/secrets/use` | POST | apps/engine/src/secret-use.ts(4) apps/engine/src/agent-keys.ts(3) tests/system/rows-held.ts(1) | - |
| `/api/runner/sessions/:id/state` | POST | crates/githostd/tests/e2e.rs(19) tests/api/plugin.ts(3) crates/githostd/src/api.rs(1) tests/api/wakes.ts(1) tests/system/rows-world.ts(1) tests/system/transcript-private.test.ts(1) | api/runners.md(1) |
| `/api/runner/sessions/:id/token` | POST | tests/system/rows-world.ts(2) apps/engine/test/agent-egress.test.ts(1) crates/githostd/src/api.rs(1) tests/api/plugin.ts(1) tests/system/agents.test.ts(1) tests/system/session-start.test.ts(1) | api/runners.md(2) |
| `/api/runner/sessions/:id/transcript` | PUT | tests/ui/watch-transcript.ts(3) tests/system/transcript-private.test.ts(2) apps/engine/test/agent-egress.test.ts(1) crates/githostd/src/api.rs(1) crates/githostd/tests/e2e.rs(1) tests/system/rows-world.ts(1) | api/runners.md(2) |
| `/api/signin` | GET | tests/signin/run.ts(1) | api/auth.md(1) |
| `/api/user/decisions` | GET | packages/rest/src/decisions.ts(1) | - |
