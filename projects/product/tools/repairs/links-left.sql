-- Paths to issue files left in githost/program's issues and comments, each made its number (links-left.ts).
-- Each changes a text only while it is exactly as read; text only. The issues named don't list where
-- they were mentioned before the import.

-- comment/19 (#4): filing-needs-a-main-checkout.md → #6
UPDATE issue_comments SET body = '- 2026-12-13, collab-lead: plan. `POST …/conversations` (MCP `open_issue`) and the web form''s preview return `similar: [{path, title, state}]`: up to 5 open issues across the repository''s issue folders whose titles share the most significant words with the new title. It''s one bounded query in the same Repo DO read the open already makes, so +0 subrequests, and the issue is still filed: a hint, never a refusal. The MCP result says "possible duplicates", so an agent can close its own issue as a duplicate. collab will build it with the batch-filing and web-form pieces of #6, after the notifications piece.' WHERE comment_id = 19 AND body = '- 2026-12-13, collab-lead: plan. `POST …/conversations` (MCP `open_issue`) and the web form''s preview return `similar: [{path, title, state}]`: up to 5 open issues across the repository''s issue folders whose titles share the most significant words with the new title. It''s one bounded query in the same Repo DO read the open already makes, so +0 subrequests, and the issue is still filed: a hint, never a refusal. The MCP result says "possible duplicates", so an agent can close its own issue as a duplicate. collab will build it with the batch-filing and web-form pieces of filing-needs-a-main-checkout.md, after the notifications piece.';

-- comment/199 (#136): branches-table.md → #57, section-head-inset-jumps.md → #123
UPDATE issue_comments SET body = '- 2026-12-13, sweep-repo: took the code pages (Files, file, history, commits, commit, blame,
  branches, tags, releases, compare, ref log, settings) from design-head. Batch 1 on githost
  branch proposal/sweep-repo/1, frames in projects/design/review/sweep-repo/batch-1/:
  - No gap after a critter (owner, file history): the byline was CommitWho''s own copy of Who with
    a 4px gap, and a critter has no edge (its ground is a 4% wash), so 4px read as none. Who''s mark
    now takes a tenth of its size more (6px at 20px); CommitWho draws its author with Who.
  - Mono rising beside words (owner, compare): not the mono styling. Inline, every mono value on
    tree, blob, blame, commits, branches, tags, log, releases and the Overview measured on its
    line''s baseline (a probe over each page, |d| < 0.5px). The fault was layout: compare''s
    label-over-value summary is columns of separate flex boxes, each taking its baseline from its
    first item, so a 12px id sat 2px above 14px links. The same block was copied in the run and
    job pages: now one `dl.summary` (components.css) whose values start with a 14px/24px strut.
  - A Who inside a card''s muted meta line turned into a blue link (base.css''s meta-link rule
    outranked `.who > a`): releases'' authors. Names stay ink.
  - Branches (closes #57): protection said only where true beside the name, name
    links to files, history and compare as icon buttons. It overflowed at 2000 and every
    "not protected" wrapped its row to two lines.
  - History of a file said "on main" and then showed the picker reading main: the picker says it.
  - Release notes'' "## Highlights" (24px) outranked the release''s 20px name: `.markdown.notes`.
- Open, for design-head (a system call, not taken alone): section headings sit on their sheet''s
  inset (~20px in) while the page''s h1 sits on the page edge, so most code pages have two left
  edges stacked: commit ("Changes" under a flush h1), settings ("Repository", "About" under
  "General"), the ref log''s caption, history''s day heads. GitHub sets them on one edge.
  #123 is the narrow case of this.' WHERE comment_id = 199 AND body = '- 2026-12-13, sweep-repo: took the code pages (Files, file, history, commits, commit, blame,
  branches, tags, releases, compare, ref log, settings) from design-head. Batch 1 on githost
  branch proposal/sweep-repo/1, frames in projects/design/review/sweep-repo/batch-1/:
  - No gap after a critter (owner, file history): the byline was CommitWho''s own copy of Who with
    a 4px gap, and a critter has no edge (its ground is a 4% wash), so 4px read as none. Who''s mark
    now takes a tenth of its size more (6px at 20px); CommitWho draws its author with Who.
  - Mono rising beside words (owner, compare): not the mono styling. Inline, every mono value on
    tree, blob, blame, commits, branches, tags, log, releases and the Overview measured on its
    line''s baseline (a probe over each page, |d| < 0.5px). The fault was layout: compare''s
    label-over-value summary is columns of separate flex boxes, each taking its baseline from its
    first item, so a 12px id sat 2px above 14px links. The same block was copied in the run and
    job pages: now one `dl.summary` (components.css) whose values start with a 14px/24px strut.
  - A Who inside a card''s muted meta line turned into a blue link (base.css''s meta-link rule
    outranked `.who > a`): releases'' authors. Names stay ink.
  - Branches (closes branches-table.md): protection said only where true beside the name, name
    links to files, history and compare as icon buttons. It overflowed at 2000 and every
    "not protected" wrapped its row to two lines.
  - History of a file said "on main" and then showed the picker reading main: the picker says it.
  - Release notes'' "## Highlights" (24px) outranked the release''s 20px name: `.markdown.notes`.
- Open, for design-head (a system call, not taken alone): section headings sit on their sheet''s
  inset (~20px in) while the page''s h1 sits on the page edge, so most code pages have two left
  edges stacked: commit ("Changes" under a flush h1), settings ("Repository", "About" under
  "General"), the ref log''s caption, history''s day heads. GitHub sets them on one edge.
  section-head-inset-jumps.md is the narrow case of this.';

-- comment/200 (#136): blob-ref-context.md → #54
UPDATE issue_comments SET body = '- 2026-12-13, sweep-repo: batch 2 on githost main at 93d1cbea (frames in review/sweep-repo/batch-2/):
  a commit''s full id no longer breaks mid-hash at 390; ref log phone cards read who / ref /
  change-how-when. Shot and judged clean at dark 2000, dark 390 and light 1440: tree, tree-deep,
  tags, settings (General, Access, Branches). The blob and blame ref bar are design-system''s
  (#54), not touched. Section-head inset stays (design-head).' WHERE comment_id = 200 AND body = '- 2026-12-13, sweep-repo: batch 2 on githost main at 93d1cbea (frames in review/sweep-repo/batch-2/):
  a commit''s full id no longer breaks mid-hash at 390; ref log phone cards read who / ref /
  change-how-when. Shot and judged clean at dark 2000, dark 390 and light 1440: tree, tree-deep,
  tags, settings (General, Access, Branches). The blob and blame ref bar are design-system''s
  (blob-ref-context.md), not touched. Section-head inset stays (design-head).';

-- comment/204 (#57): sweep-repo.md → #136
UPDATE issue_comments SET body = '- 2026-12-13, sweep-repo: fixed in batch 1 (#136).' WHERE comment_id = 204 AND body = '- 2026-12-13, sweep-repo: fixed in batch 1 (sweep-repo.md).';

-- comment/220 (#116): workspace-seed.md → #144
UPDATE issue_comments SET body = '- 2026-12-13, design-director: done. The README was rebuilt rather than retaken, and it''s on githost main: the Overview as hero (40px critters that read at night), a grid of six pages, brand-lead''s text. What''s still open moves to new issues: the workspace seed and its retakes (#144), and brand''s README follow-ups in brand''s folder.' WHERE comment_id = 220 AND body = '- 2026-12-13, design-director: done. The README was rebuilt rather than retaken, and it''s on githost main: the Overview as hero (40px critters that read at night), a grid of six pages, brand-lead''s text. What''s still open moves to new issues: the workspace seed and its retakes (workspace-seed.md), and brand''s README follow-ups in brand''s folder.';

-- comment/229 (#132): ui-gate-webkit.md → #141
UPDATE issue_comments SET body = '- 2026-12-13, design-director: split. The narrow Markdown table at 390 and the invitation''s inviter go to sweep-account, in its area. The text-overlap check goes with #141, as gate work.' WHERE comment_id = 229 AND body = '- 2026-12-13, design-director: split. The narrow Markdown table at 390 and the invitation''s inviter go to sweep-account, in its area. The text-overlap check goes with ui-gate-webkit.md, as gate work.';

-- comment/238 (#141): summary-marker-by-engine.md → #133, radios-platform-drawn.md → #115, profile-stats-columns.md → #103
UPDATE issue_comments SET body = '- 2026-12-13, ui-webkit: **the dark pass.** Every page ui-pages lists, dark, at 1440 and 390, in WebKit (`pnpm ui:shots --webkit --views dark.1440,dark.390`, 293 shots) beside the same set in Chrome, compared page by page (three reviewers on thirds, each finding then checked by me). Page heights agreed within 1–2px except where the data differed: the two sets were seeded apart, so times and wraps differ. What renders wrong in Safari:
  - **Fixed on the branch:** the rule above a token''s Permissions was missing (a fieldset''s border runs behind even a floated legend in WebKit: the legend draws it now); Safari''s gray clear button sat in every idle search field holding text (results pages, the header beside "/"): shown only while hovered or focused now, as Chrome does; a run''s id box was 15px wider (`size` is reckoned per engine: `field-sizing: content`); the Actions workflow rows and the docs'' source line (from the gate''s first run).
  - **Filed:** a plain `<summary>`''s triangle is heavier in Safari (#133, a look to choose); radios are the platform''s in both engines (#115). Seen beside, not Safari''s: a profile''s Recent work columns don''t line up across rows (#103).
  - **Not Safari, the capture''s:** WebKit''s first capture didn''t grow the viewport to the page, so lazy images (the changelog''s pictures) never loaded and a 100vh sticky column (the docs'' sidebar) was cut at one screen; fixed in capture(). One WebKit focus shot caught the README diagram''s source before Mermaid drew it: ui-shots now waits for aria-busy, as the gate does.
  - Looked at and fine in WebKit: selects (githost''s own chevron), drawn checkboxes, buttons, focus rings, Markdown tables, diffs, Mermaid diagrams, the baseline specimens on /-/ui, sticky file headers. CSS features: WebKit 27.2 supports everything githost uses (field-sizing, text-box, anchor positioning, lh/cap units, :has).' WHERE comment_id = 238 AND body = '- 2026-12-13, ui-webkit: **the dark pass.** Every page ui-pages lists, dark, at 1440 and 390, in WebKit (`pnpm ui:shots --webkit --views dark.1440,dark.390`, 293 shots) beside the same set in Chrome, compared page by page (three reviewers on thirds, each finding then checked by me). Page heights agreed within 1–2px except where the data differed: the two sets were seeded apart, so times and wraps differ. What renders wrong in Safari:
  - **Fixed on the branch:** the rule above a token''s Permissions was missing (a fieldset''s border runs behind even a floated legend in WebKit: the legend draws it now); Safari''s gray clear button sat in every idle search field holding text (results pages, the header beside "/"): shown only while hovered or focused now, as Chrome does; a run''s id box was 15px wider (`size` is reckoned per engine: `field-sizing: content`); the Actions workflow rows and the docs'' source line (from the gate''s first run).
  - **Filed:** a plain `<summary>`''s triangle is heavier in Safari (summary-marker-by-engine.md, a look to choose); radios are the platform''s in both engines (radios-platform-drawn.md). Seen beside, not Safari''s: a profile''s Recent work columns don''t line up across rows (profile-stats-columns.md).
  - **Not Safari, the capture''s:** WebKit''s first capture didn''t grow the viewport to the page, so lazy images (the changelog''s pictures) never loaded and a 100vh sticky column (the docs'' sidebar) was cut at one screen; fixed in capture(). One WebKit focus shot caught the README diagram''s source before Mermaid drew it: ui-shots now waits for aria-busy, as the gate does.
  - Looked at and fine in WebKit: selects (githost''s own chevron), drawn checkboxes, buttons, focus rings, Markdown tables, diffs, Mermaid diagrams, the baseline specimens on /-/ui, sticky file headers. CSS features: WebKit 27.2 supports everything githost uses (field-sizing, text-box, anchor positioning, lh/cap units, :has).';

-- comment/278 (#164): creation-caps.md → #163, webhook-ping-limit.md → #168, login-lookalikes.md → #165
UPDATE issue_comments SET body = '- 2026-12-13, managed-lead: done. Each finding is fixed, filed or accepted in hardening.md, "Medium and low findings, triaged". Fixed on githost main 399f957d: L4, L6''s `avatars`, L10 and L13. Fixed by others: M8, L2, L11 and L14. Decided or accepted, with reasons: L1 and L9. L16 needs a real Container. Filed: #163 (M5), #168 (L3), #165 (L6) and platform''s engine-holds-internal-secret.md (L12).' WHERE comment_id = 278 AND body = '- 2026-12-13, managed-lead: done. Each finding is fixed, filed or accepted in hardening.md, "Medium and low findings, triaged". Fixed on githost main 399f957d: L4, L6''s `avatars`, L10 and L13. Fixed by others: M8, L2, L11 and L14. Decided or accepted, with reasons: L1 and L9. L16 needs a real Container. Filed: creation-caps.md (M5), webhook-ping-limit.md (L3), login-lookalikes.md (L6) and platform''s engine-holds-internal-secret.md (L12).';

-- comment/293 (#178): issues/person-reads-and-answers-messages.md → #182
UPDATE issue_comments SET body = '- 2026-12-14, notify-lead: done. Route and Inbox line 4ddde14b (notify-core); MCP `send` and the
  plugin''s label bf5bfc38 (notify-plugin); usage reported per turn b8c2031c. A person reading
  and answering in the Inbox is #182.' WHERE comment_id = 293 AND body = '- 2026-12-14, notify-lead: done. Route and Inbox line 4ddde14b (notify-core); MCP `send` and the
  plugin''s label bf5bfc38 (notify-plugin); usage reported per turn b8c2031c. A person reading
  and answering in the Inbox is issues/person-reads-and-answers-messages.md.';

-- comment/294 (#180): plugin-in-use.md → #183
UPDATE issue_comments SET body = '## Notes

- 2026-12-14, notify-lead: agreed as filed. The first done-when is #183: everything
  for it is in v0.7.19, and it waits on the dogfood instance''s upgrade and agent-programs
  enabling the plugin. The second (goals and messages move over) is the plugin''s part 2, designed
  with runner-lead (notebooks/plugin.md, "With runner") and landing with runner''s first
  githost-started session.' WHERE comment_id = 294 AND body = '## Notes

- 2026-12-14, notify-lead: agreed as filed. The first done-when is plugin-in-use.md: everything
  for it is in v0.7.19, and it waits on the dogfood instance''s upgrade and agent-programs
  enabling the plugin. The second (goals and messages move over) is the plugin''s part 2, designed
  with runner-lead (notebooks/plugin.md, "With runner") and landing with runner''s first
  githost-started session.';

-- comment/408 (#244): engine-partial-cache.md → #237
UPDATE issue_comments SET body = '- 2026-12-13, plat-record: **Facts done**, sent to explain-lead and plat-pack.
  - Memory: a repack holds about its largest object, copying entry by entry.
  - Disk: today''s peak was P + 2M plus an engine-written clone, because the repack wrote its output to tmp and the indexer copied it again. At their old byte limits, basic (4.5 GB against a 4 GB disk) and standard-1 (10.5 against 8) could run out, and so could standard-2 past about 3.4 GB of packs.
  - Fixed on main in be8a5d64: repack output streams into the indexer (`store_counts`, one copy), and fills stream too. Byte limits now come from P + M + one clone + a reserve: basic 1.1 GB, standard-1 2.3, standard-2 3.5, new standard-3 5 GB, new standard-4 any (its disk holds the peak to about 7 GB; past that it''s #237). The Engine DO moves a repository that outgrows its class between calls.
  - Still open: concurrent engine-served clones each write a temporary, and the limits count one.' WHERE comment_id = 408 AND body = '- 2026-12-13, plat-record: **Facts done**, sent to explain-lead and plat-pack.
  - Memory: a repack holds about its largest object, copying entry by entry.
  - Disk: today''s peak was P + 2M plus an engine-written clone, because the repack wrote its output to tmp and the indexer copied it again. At their old byte limits, basic (4.5 GB against a 4 GB disk) and standard-1 (10.5 against 8) could run out, and so could standard-2 past about 3.4 GB of packs.
  - Fixed on main in be8a5d64: repack output streams into the indexer (`store_counts`, one copy), and fills stream too. Byte limits now come from P + M + one clone + a reserve: basic 1.1 GB, standard-1 2.3, standard-2 3.5, new standard-3 5 GB, new standard-4 any (its disk holds the peak to about 7 GB; past that it''s engine-partial-cache.md). The Engine DO moves a repository that outgrows its class between calls.
  - Still open: concurrent engine-served clones each write a temporary, and the limits count one.';

-- comment/493 (#288): repo-rename.md → #285
UPDATE issue_comments SET body = '- 2026-12-14, plat-retire: phase 1 is in progress on githost branch `proposal/plat-retire/scoped-agents`. Done: owner/name creation (bare or full name given), reserved `/users/{u}/…` words, team and agent names shared (checked in the owner''s Account DO, no subrequest), token-only Basic for owned agents, both `/users` forms (`scopedUserPath`, and the token routes from params), `validAccountLogin` in profile and collaborators, an agent''s repositories created in its owner''s account, `@owner/name` and bare-name-in-owner''s-repo for notifications (riding the notify consumer''s existing directory batch), the renderer (`/agents/owner/name` links; bodies.ts asks for both forms in its one lookup), assignees (owner''s agent first, in the Repo DO''s one read), MCP `for` logins, ARCHITECTURE.md "Agents", docs/api/accounts.md and auth.md. In progress: migrating the existing tests that made owned agents with bare logins, plus tests/api/scoped-agents.ts (REST, git, Octokit, gh, MCP) and test/scoped-names.test.ts. The web''s profile links already work in the encoded form (`/agents/acme%2Freviewer`); the literal `/agents/acme/reviewer` and `/agents/acme` pages are design''s.

## Phase 2: Account and Inbox DOs addressed by id (design, plat-retire, 2026-12-14)

**Why.** Every Account and Inbox DO is `idFromName(login.toLowerCase())`: 122 `accountStub` sites, plus the Inbox''s. A login is a name, and storage bound to it can''t be given up. A retired agent''s name can''t be reused without inheriting its predecessor''s tokens, sessions and notifications, and no account can be renamed without copying its DO. Ids are never reused, so storage bound to an id has neither problem.

**Shape.** `accountStub(env, ref)` takes `{id}` and names the DO `idFromName("a:" + id)`; the Inbox''s is `"i:" + id`. A login-taking variant remains for the few places that start from a name and have no id yet, and it resolves through the directory first. Each site is changed to pass the id it already holds or can get in a read it already makes:
- **Authentication (every request).** A token embeds its login today, which is how it reaches its DO without a lookup. New tokens embed the id instead (`gh<k>_<secret>.<id>`; the format''s tail is ours, and GitHub''s prefix and length rules stay). The cost stays at one DO call and no D1. A token minted before the change still carries a login. It costs one directory read (D1, about 1 ms) until its holder''s next rotation. A session cookie carries the id the same way.
- **The caller''s own account** (`/user`, tokens, agents, notifications): `AccountInfo.id` is known from authentication. 0 new.
- **Another account named in the URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView for an agent''s owner): these already read the directory in most routes (`lookupAccounts`, `accountsForWrite`, the tenant lookup). Where a route goes to the DO directly by login today, as `profile` and `ownerView` do, it gains one D1 read. That''s a fixed +1 on routes whose budgets in tests/api/budget.ts have room, or the read is folded into the D1 batch the route already makes. The budget audit lists each route''s before and after.
- **Notifications.** The notify consumer already reads the directory for recipients (`ownersAndAdmins`), and it returns their ids in the same batch, so deliveries cost 0 new. The Inbox''s alarm and reads go by the id the Inbox was addressed with.
- **Teams, members, grants and the ref log** keep logins as data (names shown), with ids beside them where access is decided. That is already true of grants since accounts migration 7.

**Moving the dogfood''s DOs.** A DO''s storage can''t be renamed, so it is copied, lazily and bounded. When an id-addressed DO is first called and its storage is empty, it asks the login-addressed DO it replaces (the login comes from the directory row in hand) for an export in pages. That is the accounts-export machinery (`exportAccounts` and the backup format in docs/selfhost/backup.md), at most N rows a call. It imports them, marks the old DO `moved_to = id`, and from then on the old DO answers only with that forward. Each call is one subrequest. A large account continues from its own alarm, a page a turn, and refuses writes until the import completes (a brief 503 with Retry-After). Nothing grows with the account''s size inside one request. The Inbox moves the same way. An admin endpoint reports how many accounts haven''t moved, and a client-driven `POST /api/admin/accounts/move?after=` moves the rest a page at a time, so the dogfood can finish the move before githost.ai opens instead of waiting for every account to be touched.

**Reuse and rename.** Once every DO is addressed by id, retiring an agent frees its name: the directory row''s `login_lc` becomes `<login>#<id>` (unique, not a login), and a new agent of that name gets a new id and a new DO. A rename is the same directory update, plus the `owner/name` prefixes in its agents'' rows, one D1 batch. That holds only for an account that owns no repositories: each repository''s Repo DO is named `owner/name` and stays name-addressed, so renaming an owner moves each one (repo-rename''s landing 2). Phase 2 builds no rename endpoint. Until repository moves exist, any account rename refuses an account that owns repositories and says why (platform-lead, via plat-record, 2026-12-14; #285, point 4). The cutover''s offline rename of owned-but-bare agents is different: it rewrites the export, so any repositories those agents own are re-imported under the new owner name in the same pass, and the runbook checks for them.

**Not decided here.** Whether pre-change tokens are rotated by force at a date or allowed to age out. I''d let them age out: agent tokens have no expiry, so that could take forever, so cap it at 90 days and then refuse with a message naming the rotation.' WHERE comment_id = 493 AND body = '- 2026-12-14, plat-retire: phase 1 is in progress on githost branch `proposal/plat-retire/scoped-agents`. Done: owner/name creation (bare or full name given), reserved `/users/{u}/…` words, team and agent names shared (checked in the owner''s Account DO, no subrequest), token-only Basic for owned agents, both `/users` forms (`scopedUserPath`, and the token routes from params), `validAccountLogin` in profile and collaborators, an agent''s repositories created in its owner''s account, `@owner/name` and bare-name-in-owner''s-repo for notifications (riding the notify consumer''s existing directory batch), the renderer (`/agents/owner/name` links; bodies.ts asks for both forms in its one lookup), assignees (owner''s agent first, in the Repo DO''s one read), MCP `for` logins, ARCHITECTURE.md "Agents", docs/api/accounts.md and auth.md. In progress: migrating the existing tests that made owned agents with bare logins, plus tests/api/scoped-agents.ts (REST, git, Octokit, gh, MCP) and test/scoped-names.test.ts. The web''s profile links already work in the encoded form (`/agents/acme%2Freviewer`); the literal `/agents/acme/reviewer` and `/agents/acme` pages are design''s.

## Phase 2: Account and Inbox DOs addressed by id (design, plat-retire, 2026-12-14)

**Why.** Every Account and Inbox DO is `idFromName(login.toLowerCase())`: 122 `accountStub` sites, plus the Inbox''s. A login is a name, and storage bound to it can''t be given up. A retired agent''s name can''t be reused without inheriting its predecessor''s tokens, sessions and notifications, and no account can be renamed without copying its DO. Ids are never reused, so storage bound to an id has neither problem.

**Shape.** `accountStub(env, ref)` takes `{id}` and names the DO `idFromName("a:" + id)`; the Inbox''s is `"i:" + id`. A login-taking variant remains for the few places that start from a name and have no id yet, and it resolves through the directory first. Each site is changed to pass the id it already holds or can get in a read it already makes:
- **Authentication (every request).** A token embeds its login today, which is how it reaches its DO without a lookup. New tokens embed the id instead (`gh<k>_<secret>.<id>`; the format''s tail is ours, and GitHub''s prefix and length rules stay). The cost stays at one DO call and no D1. A token minted before the change still carries a login. It costs one directory read (D1, about 1 ms) until its holder''s next rotation. A session cookie carries the id the same way.
- **The caller''s own account** (`/user`, tokens, agents, notifications): `AccountInfo.id` is known from authentication. 0 new.
- **Another account named in the URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView for an agent''s owner): these already read the directory in most routes (`lookupAccounts`, `accountsForWrite`, the tenant lookup). Where a route goes to the DO directly by login today, as `profile` and `ownerView` do, it gains one D1 read. That''s a fixed +1 on routes whose budgets in tests/api/budget.ts have room, or the read is folded into the D1 batch the route already makes. The budget audit lists each route''s before and after.
- **Notifications.** The notify consumer already reads the directory for recipients (`ownersAndAdmins`), and it returns their ids in the same batch, so deliveries cost 0 new. The Inbox''s alarm and reads go by the id the Inbox was addressed with.
- **Teams, members, grants and the ref log** keep logins as data (names shown), with ids beside them where access is decided. That is already true of grants since accounts migration 7.

**Moving the dogfood''s DOs.** A DO''s storage can''t be renamed, so it is copied, lazily and bounded. When an id-addressed DO is first called and its storage is empty, it asks the login-addressed DO it replaces (the login comes from the directory row in hand) for an export in pages. That is the accounts-export machinery (`exportAccounts` and the backup format in docs/selfhost/backup.md), at most N rows a call. It imports them, marks the old DO `moved_to = id`, and from then on the old DO answers only with that forward. Each call is one subrequest. A large account continues from its own alarm, a page a turn, and refuses writes until the import completes (a brief 503 with Retry-After). Nothing grows with the account''s size inside one request. The Inbox moves the same way. An admin endpoint reports how many accounts haven''t moved, and a client-driven `POST /api/admin/accounts/move?after=` moves the rest a page at a time, so the dogfood can finish the move before githost.ai opens instead of waiting for every account to be touched.

**Reuse and rename.** Once every DO is addressed by id, retiring an agent frees its name: the directory row''s `login_lc` becomes `<login>#<id>` (unique, not a login), and a new agent of that name gets a new id and a new DO. A rename is the same directory update, plus the `owner/name` prefixes in its agents'' rows, one D1 batch. That holds only for an account that owns no repositories: each repository''s Repo DO is named `owner/name` and stays name-addressed, so renaming an owner moves each one (repo-rename''s landing 2). Phase 2 builds no rename endpoint. Until repository moves exist, any account rename refuses an account that owns repositories and says why (platform-lead, via plat-record, 2026-12-14; repo-rename.md, point 4). The cutover''s offline rename of owned-but-bare agents is different: it rewrites the export, so any repositories those agents own are re-imported under the new owner name in the same pass, and the runbook checks for them.

**Not decided here.** Whether pre-change tokens are rotated by force at a date or allowed to age out. I''d let them age out: agent tokens have no expiry, so that could take forever, so cap it at 90 days and then refuse with a message naming the rotation.';

-- comment/497 (#288): issues/registry-singleton.md → #284
UPDATE issue_comments SET body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (#284: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.' WHERE comment_id = 497 AND body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (issues/registry-singleton.md: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.';

-- comment/498 (#288): issues/registry-singleton.md → #284
UPDATE issue_comments SET body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (#284: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (platform-lead, 2026-12-14):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The import inserts every account with its existing id. A runbook step checks `seq >= max(id)` on sqlite_sequence after the import, because a dump that writes sqlite_sequence itself can set it lower.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.' WHERE comment_id = 498 AND body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (issues/registry-singleton.md: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (platform-lead, 2026-12-14):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The import inserts every account with its existing id. A runbook step checks `seq >= max(id)` on sqlite_sequence after the import, because a dump that writes sqlite_sequence itself can set it lower.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.';

-- comment/499 (#288): issues/registry-singleton.md → #284
UPDATE issue_comments SET body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (#284: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.' WHERE comment_id = 499 AND body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (issues/registry-singleton.md: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.';

-- comment/510 (#288): issues/ci-secrets-at-rest.md → #204
UPDATE issue_comments SET body = '## Owned agents leave the global directory (plat-retire, 2026-12-14; architect''s JUDGMENT.md item 3)

**Decision: change the shape.** Owned agents get no row in D1''s global `accounts`. People, organizations and instance agents keep theirs.

**The arithmetic.** An agent is made and retired by activity, not by sign-ups. This program alone spawns tens a day. At 50,000 active programs at that rate, that''s about 2.5M agents a day: ~30 inserts/s on average and ~300 at peak, doubled by retirements, through one D1 primary that writes one statement at a time. That''s a large share of the directory''s whole write capacity, for agents alone. Storage decides it first: retired rows stay (the name and id must never be reissued), so the table grows by every agent ever made, ~900M rows a year at that rate, against D1''s 10 GB per database. Even at a hundredth of that, it''s a few GB a year that never shrinks.

**Why not random 53-bit ids.** An id names a Durable Object ("a:"+id), so a collision would put two agents in one storage. At 10^9 agents, the birthday bound gives n²/2^54 ≈ 55 expected collisions. Random ids are out wherever the id addresses storage.

**The shape:**
- **Name:** decided where it already is, in the owner''s Account DO (`owner/name`, unique within the owner). Resolving `owner/name` takes the owner''s global row, then the owner''s DO. That''s one DO call where a D1 read was, and only for owned agents.
- **Id:** minted by the owner''s Account DO from an **id block**. The DO holds a block `b` and gives out `b·1024 + i`. When a block runs out, it takes the next with one D1 insert into `id_blocks(b INTEGER PRIMARY KEY AUTOINCREMENT, owner_id)`. Ids stay numeric and unique forever, in GitHub''s shapes (2^53 / 2^10 ≈ 8.8·10^12 blocks). D1 writes drop to one per 1,024 agents an owner makes. **One numeric space, split by range (revised after plat-fetch''s check, 2026-12-14):** people, organizations and instance agents keep small AUTOINCREMENT ids from `accounts`, enforced with `CHECK(id < 2^40)`. Owned agents'' blocks start at 2^40: `id_blocks`'' sqlite_sequence is seeded so that b·1024 ≥ 2^40, and stays under 2^53. This replaces one counter for everything, which was decided earlier the same day, for a concrete reason: GraphQL''s `databaseId` is `Int` (32-bit, graphql-js errors past 2^31−1), and with blocks for everyone every account''s databaseId would break after ~2.1M blocks. With the split, top-level ids stay in Int range for good. An owned agent''s `databaseId` is `null`, and its `fullDatabaseId` (a BigInt string, as on GitHub) carries the id. Accounts insert with RETURNING id, as registry-design.md has it.
- **Id to account** (`/user/:id`, the noreply email''s id): `id_blocks` gives the owner (one D1 read), and the owner''s DO gives the agent.
- **Tokens and DOs:** unchanged from piece 4. The agent''s DO is "a:"+id, and the token''s tail carries the id, so verifying needs no lookup at all.
- **Token format:** carries a version marker (architect): `gh<k>_<secret>.<v>.<id>`, still URL-safe as pasted. The next format change then won''t force every token to be reissued.

**Names in text stay bounded (platform-lead''s check).** Today the notify consumer and the renderer resolve every name in a text with one D1 query. Owned names now resolve through their owners'' DOs, so each invocation groups a text''s `@owner/name` mentions by owner and makes **one call per distinct owner, at most MENTION_OWNERS = 10**. Top-level names still go in the one D1 query. Mentions past the cap stay plain text and aren''t notified, and the author sees that: the comment''s or issue''s API response carries `mentions_not_notified: [names]`, and the page shows "Not notified: …" under the text (platform-lead). The calls don''t grow with the text''s length or its number of mentions. It''s a row in the budget audit (tests/api/budget.ts) for the notify consumer and the markdown render, with a test that 11 distinct owners make 10 calls.

**From architect''s review (2026-12-14):**
- **Ids are never resolved per row for display.** The ref log, commits, comments and grants keep the login written at the time. Where an id must be resolved (commitPeople''s noreply `<id>+…`, `/user/:id`), lookups are batched by block owner and capped by distinct owners per page, as mentions are.
- **The owner''s DO keeps every agent it ever made,** because a retired id still needs id→name. MAX_AGENTS caps live agents, not this history. A retired row is small (id, name, retired_at), and every listing pages by key. The bound is written down: a busy org at 10k spawns a day holds about 3.6M rows a year.
- **A block per owner, even for one agent:** 5M owners use about 5·10^9 ids, well inside 2^53.
- **For piece 4''s build (architect):** the block and the account''s row go in one D1 batch (id = last_insert_rowid()·1024), so a name conflict rolls the block back too. Blocks start at 1, so no id is 0 (issues/id-zero-means-none). Constants such as ACCEPTANCE_TENANT = 1 no longer match any account id, so grep for code that assumes the built-in org''s account id equals its tenant id.
- **Range split:** architect''s, kept (above). The block-batch and blocks-start-at-1 checks apply to agent blocks only.
- **Registry coupling (plat-fetch):** the facts, reach and agents views stop expecting owned agents in DB_ACCOUNTS.

**Self-hosters cross piece 4 by backup and restore (selfhost-lead''s decision, 2026-12-14).** No in-place driver: no self-hosted instance exists yet, and every token is reissued anyway. What piece 4 owes selfhost-lead:
- **A storage epoch code can read.** Piece 4''s D1 migration creates `instance_meta(k TEXT PRIMARY KEY, v TEXT)` and inserts `(''storage_epoch'', ''ids'')` **only when `accounts` is empty** (`INSERT … SELECT … WHERE NOT EXISTS (SELECT 1 FROM accounts)`). A fresh instance gets the epoch. An in-place rerun over a pre-piece-4 instance applies the migration but gets no epoch, so "accounts non-empty and no epoch" means pre-piece-4 on either side of the migration. The code and `pnpm selfhost` read that one row. Before deploying, selfhost refuses when accounts is non-empty and there''s no (''storage_epoch'',''ids'') row, finding instance_meta through sqlite_master so an old database doesn''t error. It doesn''t test for `id_blocks`, because one in-place rerun would create that table over old data. The insert-only-when-empty rule is a contract with selfhost-lead: tell them before changing it.
- **The landing SHA on main**, sent to selfhost-lead with the CHANGELOG **Action** entry.
- **This release''s backup client still reads a pre-piece-4 instance.** It reads the export API with the administrator''s token, whose format piece 4 doesn''t change. The upgrade suite''s crossing proves it: seed the pinned baseline, back it up with this code''s client, run `restore-all` onto a fresh instance of this code, and compare with the documented differences allowed. It''s marked as `back.skip`/`back.for` are, naming the pinned commit (plat-record decides how).

**Runbook: CI secrets (plat-d1, 2026-12-14).** CI secrets are wrapped at rest under the Worker-secret keyring `CI_SECRETS_KEYS` (#204), and exports carry only wrapped values and their kid. The fresh instance must be given the old instance''s `CI_SECRETS_KEYS` **before** the restore. The restore then rewraps each secret from the old repository id to the new one. Without the keyring, every secret is dropped and listed to re-enter. `INTERNAL_SECRET` gets fresh values.

**gh and a null databaseId (checked, 2026-12-14):** gh''s recorded queries (apps/gateway/test/graphql-gh-texts.ts) read an account''s `databaseId` only on assignees (`assignees{nodes{id,login,name,databaseId}}`, issue and pull request view). Authors of issues, comments and reviews are read as `author{login,...on User{id,name}}`, with no databaseId. gh decodes into Go ints, where JSON null leaves 0 without an error, so an owned-agent assignee shows `databaseId: 0` in `--json` and nothing fails. Piece 4 adds gh cases: an issue and a pull request assigned to an owned agent and commented on by it, through `gh issue view`, `gh pr view`, and `--json assignees,comments`.

**Owned agents own no repositories** (plat-fetch''s coupling (b)): `repos.owner_id` always names a D1 account. Phase 1 already creates an agent''s repositories in its owner''s account. At the cutover, the restore puts any repository an agent still owns under that agent''s owner, and the runbook lists them. A grant to an owned agent resolves through the repository owner''s DO before createRepo''s D1 batch: one call, since the grantees share that owner.

**Self-host upgrades:** plat-fetch recommends one path, backup and restore as the dogfood does, since piece 4 reissues every token anyway. That drops the in-place AUTOINCREMENT and sequence steps. It''s selfhost-lead''s call.

**What this moves.** Global reads over agents become reads through their owners:
- mentions: `@owner/name` resolves through one call to the owner''s DO per distinct owner, under the mention cap;
- admin listings: by owner;
- user search over agents: within an owner;
- piece 2''s directory reads for agents: through the owner.

Phase 1''s rows for owned agents leave D1 at the cutover; the restore writes them only to their owners'' DOs. Piece 2 gets larger. plat-fetch checks this against the registry design before piece 4 is built.' WHERE comment_id = 510 AND body = '## Owned agents leave the global directory (plat-retire, 2026-12-14; architect''s JUDGMENT.md item 3)

**Decision: change the shape.** Owned agents get no row in D1''s global `accounts`. People, organizations and instance agents keep theirs.

**The arithmetic.** An agent is made and retired by activity, not by sign-ups. This program alone spawns tens a day. At 50,000 active programs at that rate, that''s about 2.5M agents a day: ~30 inserts/s on average and ~300 at peak, doubled by retirements, through one D1 primary that writes one statement at a time. That''s a large share of the directory''s whole write capacity, for agents alone. Storage decides it first: retired rows stay (the name and id must never be reissued), so the table grows by every agent ever made, ~900M rows a year at that rate, against D1''s 10 GB per database. Even at a hundredth of that, it''s a few GB a year that never shrinks.

**Why not random 53-bit ids.** An id names a Durable Object ("a:"+id), so a collision would put two agents in one storage. At 10^9 agents, the birthday bound gives n²/2^54 ≈ 55 expected collisions. Random ids are out wherever the id addresses storage.

**The shape:**
- **Name:** decided where it already is, in the owner''s Account DO (`owner/name`, unique within the owner). Resolving `owner/name` takes the owner''s global row, then the owner''s DO. That''s one DO call where a D1 read was, and only for owned agents.
- **Id:** minted by the owner''s Account DO from an **id block**. The DO holds a block `b` and gives out `b·1024 + i`. When a block runs out, it takes the next with one D1 insert into `id_blocks(b INTEGER PRIMARY KEY AUTOINCREMENT, owner_id)`. Ids stay numeric and unique forever, in GitHub''s shapes (2^53 / 2^10 ≈ 8.8·10^12 blocks). D1 writes drop to one per 1,024 agents an owner makes. **One numeric space, split by range (revised after plat-fetch''s check, 2026-12-14):** people, organizations and instance agents keep small AUTOINCREMENT ids from `accounts`, enforced with `CHECK(id < 2^40)`. Owned agents'' blocks start at 2^40: `id_blocks`'' sqlite_sequence is seeded so that b·1024 ≥ 2^40, and stays under 2^53. This replaces one counter for everything, which was decided earlier the same day, for a concrete reason: GraphQL''s `databaseId` is `Int` (32-bit, graphql-js errors past 2^31−1), and with blocks for everyone every account''s databaseId would break after ~2.1M blocks. With the split, top-level ids stay in Int range for good. An owned agent''s `databaseId` is `null`, and its `fullDatabaseId` (a BigInt string, as on GitHub) carries the id. Accounts insert with RETURNING id, as registry-design.md has it.
- **Id to account** (`/user/:id`, the noreply email''s id): `id_blocks` gives the owner (one D1 read), and the owner''s DO gives the agent.
- **Tokens and DOs:** unchanged from piece 4. The agent''s DO is "a:"+id, and the token''s tail carries the id, so verifying needs no lookup at all.
- **Token format:** carries a version marker (architect): `gh<k>_<secret>.<v>.<id>`, still URL-safe as pasted. The next format change then won''t force every token to be reissued.

**Names in text stay bounded (platform-lead''s check).** Today the notify consumer and the renderer resolve every name in a text with one D1 query. Owned names now resolve through their owners'' DOs, so each invocation groups a text''s `@owner/name` mentions by owner and makes **one call per distinct owner, at most MENTION_OWNERS = 10**. Top-level names still go in the one D1 query. Mentions past the cap stay plain text and aren''t notified, and the author sees that: the comment''s or issue''s API response carries `mentions_not_notified: [names]`, and the page shows "Not notified: …" under the text (platform-lead). The calls don''t grow with the text''s length or its number of mentions. It''s a row in the budget audit (tests/api/budget.ts) for the notify consumer and the markdown render, with a test that 11 distinct owners make 10 calls.

**From architect''s review (2026-12-14):**
- **Ids are never resolved per row for display.** The ref log, commits, comments and grants keep the login written at the time. Where an id must be resolved (commitPeople''s noreply `<id>+…`, `/user/:id`), lookups are batched by block owner and capped by distinct owners per page, as mentions are.
- **The owner''s DO keeps every agent it ever made,** because a retired id still needs id→name. MAX_AGENTS caps live agents, not this history. A retired row is small (id, name, retired_at), and every listing pages by key. The bound is written down: a busy org at 10k spawns a day holds about 3.6M rows a year.
- **A block per owner, even for one agent:** 5M owners use about 5·10^9 ids, well inside 2^53.
- **For piece 4''s build (architect):** the block and the account''s row go in one D1 batch (id = last_insert_rowid()·1024), so a name conflict rolls the block back too. Blocks start at 1, so no id is 0 (issues/id-zero-means-none). Constants such as ACCEPTANCE_TENANT = 1 no longer match any account id, so grep for code that assumes the built-in org''s account id equals its tenant id.
- **Range split:** architect''s, kept (above). The block-batch and blocks-start-at-1 checks apply to agent blocks only.
- **Registry coupling (plat-fetch):** the facts, reach and agents views stop expecting owned agents in DB_ACCOUNTS.

**Self-hosters cross piece 4 by backup and restore (selfhost-lead''s decision, 2026-12-14).** No in-place driver: no self-hosted instance exists yet, and every token is reissued anyway. What piece 4 owes selfhost-lead:
- **A storage epoch code can read.** Piece 4''s D1 migration creates `instance_meta(k TEXT PRIMARY KEY, v TEXT)` and inserts `(''storage_epoch'', ''ids'')` **only when `accounts` is empty** (`INSERT … SELECT … WHERE NOT EXISTS (SELECT 1 FROM accounts)`). A fresh instance gets the epoch. An in-place rerun over a pre-piece-4 instance applies the migration but gets no epoch, so "accounts non-empty and no epoch" means pre-piece-4 on either side of the migration. The code and `pnpm selfhost` read that one row. Before deploying, selfhost refuses when accounts is non-empty and there''s no (''storage_epoch'',''ids'') row, finding instance_meta through sqlite_master so an old database doesn''t error. It doesn''t test for `id_blocks`, because one in-place rerun would create that table over old data. The insert-only-when-empty rule is a contract with selfhost-lead: tell them before changing it.
- **The landing SHA on main**, sent to selfhost-lead with the CHANGELOG **Action** entry.
- **This release''s backup client still reads a pre-piece-4 instance.** It reads the export API with the administrator''s token, whose format piece 4 doesn''t change. The upgrade suite''s crossing proves it: seed the pinned baseline, back it up with this code''s client, run `restore-all` onto a fresh instance of this code, and compare with the documented differences allowed. It''s marked as `back.skip`/`back.for` are, naming the pinned commit (plat-record decides how).

**Runbook: CI secrets (plat-d1, 2026-12-14).** CI secrets are wrapped at rest under the Worker-secret keyring `CI_SECRETS_KEYS` (issues/ci-secrets-at-rest.md), and exports carry only wrapped values and their kid. The fresh instance must be given the old instance''s `CI_SECRETS_KEYS` **before** the restore. The restore then rewraps each secret from the old repository id to the new one. Without the keyring, every secret is dropped and listed to re-enter. `INTERNAL_SECRET` gets fresh values.

**gh and a null databaseId (checked, 2026-12-14):** gh''s recorded queries (apps/gateway/test/graphql-gh-texts.ts) read an account''s `databaseId` only on assignees (`assignees{nodes{id,login,name,databaseId}}`, issue and pull request view). Authors of issues, comments and reviews are read as `author{login,...on User{id,name}}`, with no databaseId. gh decodes into Go ints, where JSON null leaves 0 without an error, so an owned-agent assignee shows `databaseId: 0` in `--json` and nothing fails. Piece 4 adds gh cases: an issue and a pull request assigned to an owned agent and commented on by it, through `gh issue view`, `gh pr view`, and `--json assignees,comments`.

**Owned agents own no repositories** (plat-fetch''s coupling (b)): `repos.owner_id` always names a D1 account. Phase 1 already creates an agent''s repositories in its owner''s account. At the cutover, the restore puts any repository an agent still owns under that agent''s owner, and the runbook lists them. A grant to an owned agent resolves through the repository owner''s DO before createRepo''s D1 batch: one call, since the grantees share that owner.

**Self-host upgrades:** plat-fetch recommends one path, backup and restore as the dogfood does, since piece 4 reissues every token anyway. That drops the in-place AUTOINCREMENT and sequence steps. It''s selfhost-lead''s call.

**What this moves.** Global reads over agents become reads through their owners:
- mentions: `@owner/name` resolves through one call to the owner''s DO per distinct owner, under the mention cap;
- admin listings: by owner;
- user search over agents: within an owner;
- piece 2''s directory reads for agents: through the owner.

Phase 1''s rows for owned agents leave D1 at the cutover; the restore writes them only to their owners'' DOs. Piece 2 gets larger. plat-fetch checks this against the registry design before piece 4 is built.';

-- comment/515 (#288): issues/registry-singleton.md → #284
UPDATE issue_comments SET body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**Phase 2, re-planned after today''s decisions (plat-retire, 2026-12-14 evening).** Since the plan above was written, phase 2 has taken on: owned agents leaving D1 with block ids, mentions through owners (capped, shown to the author), the versioned token, the storage epoch, the no-DO-for-guessed-names property, the DO interleaving discipline, the gh cases, and the runbook''s new steps. The pieces now:
1. **AccountKey refactor** (no behavior change): coded and gated except api/2, whose host was stopped from outside; it lands when a rerun passes. Spent ~$25.
2. **URL-name sites carry ids**, with the budget audit''s before/after table: top-level accounts from the D1 reads already made. ~$30.
3. **Owned agents leave D1** (new): `id_blocks` and the range split; the owner''s DO as an owned agent''s directory (name→id, id→name, retired rows); every directory read of agents going through owners (listings, grants and collaborators, mentions capped by owner, `/user/:id`, commitPeople''s noreply); GraphQL''s databaseId null with fullDatabaseId; the gh cases. This is where most of the directory change sits, and it touches plat-fetch''s registry design (DB_ACCOUNTS''s agents view, createRepo''s grantee batch). ~$60–70.
4. **Inbox stubs by id.** ~$15.
5. **The flip and the cutover:** "a:"/"i:"+id, `gh<k>_<secret>.<v>.<id>`, login-tailed tokens refused readably, the storage epoch, guessed names allocating nothing, interleaving headers per do-convention.md, and the runbook for selfhost-lead. plat-d1 reads it before it lands. ~$60.
That''s ~$165–175 against ~$200 of headroom: no margin for gate reruns on a loaded machine. Recommendation to platform-lead: give piece 3 to plat-fetch with its registry landing, since it''s that design''s directory change, and plat-retire keeps 2, 4 and 5.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (#284: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.' WHERE comment_id = 515 AND body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**Phase 2, re-planned after today''s decisions (plat-retire, 2026-12-14 evening).** Since the plan above was written, phase 2 has taken on: owned agents leaving D1 with block ids, mentions through owners (capped, shown to the author), the versioned token, the storage epoch, the no-DO-for-guessed-names property, the DO interleaving discipline, the gh cases, and the runbook''s new steps. The pieces now:
1. **AccountKey refactor** (no behavior change): coded and gated except api/2, whose host was stopped from outside; it lands when a rerun passes. Spent ~$25.
2. **URL-name sites carry ids**, with the budget audit''s before/after table: top-level accounts from the D1 reads already made. ~$30.
3. **Owned agents leave D1** (new): `id_blocks` and the range split; the owner''s DO as an owned agent''s directory (name→id, id→name, retired rows); every directory read of agents going through owners (listings, grants and collaborators, mentions capped by owner, `/user/:id`, commitPeople''s noreply); GraphQL''s databaseId null with fullDatabaseId; the gh cases. This is where most of the directory change sits, and it touches plat-fetch''s registry design (DB_ACCOUNTS''s agents view, createRepo''s grantee batch). ~$60–70.
4. **Inbox stubs by id.** ~$15.
5. **The flip and the cutover:** "a:"/"i:"+id, `gh<k>_<secret>.<v>.<id>`, login-tailed tokens refused readably, the storage epoch, guessed names allocating nothing, interleaving headers per do-convention.md, and the runbook for selfhost-lead. plat-d1 reads it before it lands. ~$60.
That''s ~$165–175 against ~$200 of headroom: no margin for gate reruns on a loaded machine. Recommendation to platform-lead: give piece 3 to plat-fetch with its registry landing, since it''s that design''s directory change, and plat-retire keeps 2, 4 and 5.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (issues/registry-singleton.md: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.';

-- comment/516 (#288): issues/registry-singleton.md → #284
UPDATE issue_comments SET body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**Phase 2, re-planned after today''s decisions (plat-retire, 2026-12-14 evening).** Since the plan above was written, phase 2 has taken on: owned agents leaving D1 with block ids, mentions through owners (capped, shown to the author), the versioned token, the storage epoch, the no-DO-for-guessed-names property, the DO interleaving discipline, the gh cases, and the runbook''s new steps. The pieces now:
1. **AccountKey refactor** (no behavior change): coded and gated except api/2, whose host was stopped from outside; it lands when a rerun passes. Spent ~$25.
2. **URL-name sites carry ids**, with the budget audit''s before/after table: top-level accounts from the D1 reads already made. ~$30.
3. **Owned agents leave D1** (new): `id_blocks` and the range split; the owner''s DO as an owned agent''s directory (name→id, id→name, retired rows); every directory read of agents going through owners (listings, grants and collaborators, mentions capped by owner, `/user/:id`, commitPeople''s noreply); GraphQL''s databaseId null with fullDatabaseId; the gh cases. This is where most of the directory change sits, and it touches plat-fetch''s registry design (DB_ACCOUNTS''s agents view, createRepo''s grantee batch). ~$60–70.
4. **Inbox stubs by id.** ~$15.
5. **The flip and the cutover:** "a:"/"i:"+id, `gh<k>_<secret>.<v>.<id>`, login-tailed tokens refused readably, the storage epoch, guessed names allocating nothing, interleaving headers per do-convention.md, and the runbook for selfhost-lead. plat-d1 reads it before it lands. ~$60.
That''s ~$165–175 against ~$200 of headroom: no margin for gate reruns on a loaded machine. Recommendation to platform-lead: give piece 3 to plat-fetch with its registry landing, since it''s that design''s directory change, and plat-retire keeps 2, 4 and 5.

**The carrier (platform-lead, 2026-12-14; notebooks/carrier.md):** DOs take HTTP routes and typed clients instead of Workers RPC, and no new RPC methods are added. Piece 4 moves Inbox to routes whole. Piece 5 moves only what it reworks: addressing by id and the token-verify path (verify, createToken, the cascade''s entry points). The rest of Account (~120 methods) moves with plat-actors'' factoring. Piece 2 renames Account.ownsAgent to agentKey (it returns the agent''s key), which platform-lead approved.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (#284: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.' WHERE comment_id = 516 AND body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**Phase 2, re-planned after today''s decisions (plat-retire, 2026-12-14 evening).** Since the plan above was written, phase 2 has taken on: owned agents leaving D1 with block ids, mentions through owners (capped, shown to the author), the versioned token, the storage epoch, the no-DO-for-guessed-names property, the DO interleaving discipline, the gh cases, and the runbook''s new steps. The pieces now:
1. **AccountKey refactor** (no behavior change): coded and gated except api/2, whose host was stopped from outside; it lands when a rerun passes. Spent ~$25.
2. **URL-name sites carry ids**, with the budget audit''s before/after table: top-level accounts from the D1 reads already made. ~$30.
3. **Owned agents leave D1** (new): `id_blocks` and the range split; the owner''s DO as an owned agent''s directory (name→id, id→name, retired rows); every directory read of agents going through owners (listings, grants and collaborators, mentions capped by owner, `/user/:id`, commitPeople''s noreply); GraphQL''s databaseId null with fullDatabaseId; the gh cases. This is where most of the directory change sits, and it touches plat-fetch''s registry design (DB_ACCOUNTS''s agents view, createRepo''s grantee batch). ~$60–70.
4. **Inbox stubs by id.** ~$15.
5. **The flip and the cutover:** "a:"/"i:"+id, `gh<k>_<secret>.<v>.<id>`, login-tailed tokens refused readably, the storage epoch, guessed names allocating nothing, interleaving headers per do-convention.md, and the runbook for selfhost-lead. plat-d1 reads it before it lands. ~$60.
That''s ~$165–175 against ~$200 of headroom: no margin for gate reruns on a loaded machine. Recommendation to platform-lead: give piece 3 to plat-fetch with its registry landing, since it''s that design''s directory change, and plat-retire keeps 2, 4 and 5.

**The carrier (platform-lead, 2026-12-14; notebooks/carrier.md):** DOs take HTTP routes and typed clients instead of Workers RPC, and no new RPC methods are added. Piece 4 moves Inbox to routes whole. Piece 5 moves only what it reworks: addressing by id and the token-verify path (verify, createToken, the cascade''s entry points). The rest of Account (~120 methods) moves with plat-actors'' factoring. Piece 2 renames Account.ownsAgent to agentKey (it returns the agent''s key), which platform-lead approved.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (issues/registry-singleton.md: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.';

-- comment/517 (#288): issues/registry-singleton.md → #284
UPDATE issue_comments SET body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**Phase 2, re-planned after today''s decisions (plat-retire, 2026-12-14 evening).** Since the plan above was written, phase 2 has taken on: owned agents leaving D1 with block ids, mentions through owners (capped, shown to the author), the versioned token, the storage epoch, the no-DO-for-guessed-names property, the DO interleaving discipline, the gh cases, and the runbook''s new steps. The pieces now:
1. **AccountKey refactor** (no behavior change): coded and gated except api/2, whose host was stopped from outside; it lands when a rerun passes. Spent ~$25.
2. **URL-name sites carry ids**, with the budget audit''s before/after table: top-level accounts from the D1 reads already made. ~$30.
3. **Owned agents leave D1** (new): `id_blocks` and the range split; the owner''s DO as an owned agent''s directory (name→id, id→name, retired rows); every directory read of agents going through owners (listings, grants and collaborators, mentions capped by owner, `/user/:id`, commitPeople''s noreply); GraphQL''s databaseId null with fullDatabaseId; the gh cases. This is where most of the directory change sits, and it touches plat-fetch''s registry design (DB_ACCOUNTS''s agents view, createRepo''s grantee batch). ~$60–70.
4. **Inbox stubs by id.** ~$15.
5. **The flip and the cutover:** "a:"/"i:"+id, `gh<k>_<secret>.<v>.<id>`, login-tailed tokens refused readably, the storage epoch, guessed names allocating nothing, interleaving headers per do-convention.md, and the runbook for selfhost-lead. plat-d1 reads it before it lands. ~$60.
That''s ~$165–175 against ~$200 of headroom: no margin for gate reruns on a loaded machine. Recommendation to platform-lead: give piece 3 to plat-fetch with its registry landing, since it''s that design''s directory change, and plat-retire keeps 2, 4 and 5.

**The carrier (platform-lead, 2026-12-14; notebooks/carrier.md):** DOs take HTTP routes and typed clients instead of Workers RPC, and no new RPC methods are added. Piece 4 moves Inbox to routes whole. Piece 5 moves only what it reworks: addressing by id and the token-verify path (verify, createToken, the cascade''s entry points). The rest of Account (~120 methods) moves with plat-actors'' factoring. Piece 2 renames Account.ownsAgent to agentKey (it returns the agent''s key), which platform-lead approved.

**Sealed Access credentials (plat-record, 2026-12-14):** they''re bound to their target objects (aud `r:<id>`, `a:<id>`), so the gateway mints one per target call from the identity in Verified. verify mints nothing and gains no field, and piece 5''s verify route returns Verified as it is. Since `aud` names DOs by id, piece 5''s "a:"+id names and the credential''s audience have to agree.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (#284: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.' WHERE comment_id = 517 AND body = '## Phase 2 plan, in pieces that each keep main green (plat-retire, 2026-12-14)

Review: plat-d1 reads each piece''s SHA as it lands, and piece 4''s branch before it lands (platform-lead, 2026-12-14).

**Where it stands (plat-retire, 2026-12-14):** piece 1 is coded on proposal/plat-retire/account-key and in its gate. 47 sites pass a key, and 104 start from a name, counted by file in apps/gateway/test/account-key.test.ts. That test also refuses any source that reaches the ACCOUNT namespace around env.ts; the Account DO''s own calls to its children, creator and owner used to do exactly that. An agent''s owner goes through `ownerStub(env, owner, ownerId)`, by login only while `ownerId` is unbackfilled. Authentication stays by login until piece 4''s tokens carry the id. Pieces 2–4 are not started.

**Phase 2, re-planned after today''s decisions (plat-retire, 2026-12-14 evening).** Since the plan above was written, phase 2 has taken on: owned agents leaving D1 with block ids, mentions through owners (capped, shown to the author), the versioned token, the storage epoch, the no-DO-for-guessed-names property, the DO interleaving discipline, the gh cases, and the runbook''s new steps. The pieces now:
1. **AccountKey refactor** (no behavior change): coded and gated except api/2, whose host was stopped from outside; it lands when a rerun passes. Spent ~$25.
2. **URL-name sites carry ids**, with the budget audit''s before/after table: top-level accounts from the D1 reads already made. ~$30.
3. **Owned agents leave D1** (new): `id_blocks` and the range split; the owner''s DO as an owned agent''s directory (name→id, id→name, retired rows); every directory read of agents going through owners (listings, grants and collaborators, mentions capped by owner, `/user/:id`, commitPeople''s noreply); GraphQL''s databaseId null with fullDatabaseId; the gh cases. This is where most of the directory change sits, and it touches plat-fetch''s registry design (DB_ACCOUNTS''s agents view, createRepo''s grantee batch). ~$60–70.
4. **Inbox stubs by id.** ~$15.
5. **The flip and the cutover:** "a:"/"i:"+id, `gh<k>_<secret>.<v>.<id>`, login-tailed tokens refused readably, the storage epoch, guessed names allocating nothing, interleaving headers per do-convention.md, and the runbook for selfhost-lead. plat-d1 reads it before it lands. ~$60.
That''s ~$165–175 against ~$200 of headroom: no margin for gate reruns on a loaded machine. Recommendation to platform-lead: give piece 3 to plat-fetch with its registry landing, since it''s that design''s directory change, and plat-retire keeps 2, 4 and 5.

**The carrier (platform-lead, 2026-12-14; notebooks/carrier.md):** DOs take HTTP routes and typed clients instead of Workers RPC, and no new RPC methods are added. Piece 4 moves Inbox to routes whole. Piece 5 moves only what it reworks: addressing by id and the token-verify path (verify, createToken, the cascade''s entry points). The rest of Account (~120 methods) moves with plat-actors'' factoring. Piece 2 renames Account.ownsAgent to agentKey (it returns the agent''s key), which platform-lead approved.

**Sealed Access credentials (plat-record, 2026-12-14):** they''re bound to their target objects (aud `r:<id>`, `a:<id>`), so the gateway mints one per target call from the identity in Verified. verify mints nothing and gains no field, and piece 5''s verify route returns Verified as it is. Since `aud` names DOs by id, piece 5''s "a:"+id names and the credential''s audience have to agree.

**One cutover (platform-lead, 2026-12-14):** plat-fetch''s Registry singleton work (issues/registry-singleton.md: per-name claim DOs, ids without a central counter) meets phase 2 at ids and at the dogfood cutover. Its directory move folds into piece 4''s runbook. plat-retire reads its design before piece 4.

**Ids at the cutover (plat-retire, 2026-12-14, after reading plat-fetch''s registry design):** ids come from the directory''s D1 insert (AUTOINCREMENT, RETURNING id), so they''re never reused. The cutover does **not** carry old ids over. It restores through scripts/backup.ts, the calls an administrator makes, onto a fresh instance, and a restore''s ids are always the new instance''s own (docs/selfhost/backup.md, "Account ids are the new instance''s own"; restored rows'' numeric ids are never used to look anyone up). Nothing that keyed on an old id survives: every Account and Inbox DO is new and named by its new id, and every token is reissued. So no explicit-id inserts, and no sequence to carry or check (this replaces the `seq >= max(id)` check discussed earlier the same day). The runbook''s check is that each restored account''s token verifies and names its new id, and that the old instance''s tokens are refused. Billing isn''t restored (backup.md), and the dogfood has none.

Two addressing schemes can''t coexist for one account: a DO named by id and one named by login are two DOs with two storages. So the pieces first make every call site *carry* the id, with addressing unchanged, and one small final piece flips the name. Every piece before the flip changes no behavior and no stored data, and lands on its own with the checks it can break. The flip is the one piece that moves storage.

1. **`accountStub(env, ref)` takes an `AccountKey {id, login}`** (still `idFromName(login)` inside). `accountStubByLogin` is kept, named and counted, for sites that start from a name. Converted first: authentication (`verify` and its callers), the caller''s own account (`/user`, tokens, agents, sessions, runners: `AccountInfo.id` is in hand), and the Account DO''s own calls to others (cascade, children, owner). ~0.5 day.
2. **Sites that start from a name in a URL** (`/users/:login`, `/orgs/:org/...`, collaborators, ownerView, invitations). Each gets the id from the directory read it already makes, or the read is folded into its D1 batch. Where neither exists it costs +1 D1 read, recorded per route in tests/api/budget.ts with its reason (**the per-route budget audit: before/after table in the landing**). Two landings, by area: accounts/agents/tokens/orgs/teams first, then repos/collaborators/pulls/issues. ~1 day.
3. **Inbox stubs** the same way. The notify consumer''s `ownersAndAdmins` batch returns recipients'' ids (0 new), the Inbox''s own alarm and reads use the id they were addressed with, and mentions and assignees resolve to `{id, login}`. ~0.5 day.
4. **The flip, and the cutover.** `accountStub` names DOs `"a:" + id` and Inboxes `"i:" + id`. New tokens carry the id (`gh<k>_<secret>.<id>`; tokens.ts stays the one parser). A token with a login tail is refused with "this token predates the id cutover; rotate it (POST /api/principals/:name/token)". Retiring frees the name (`login_lc` → `<login>#<id>`), so reuse within an owner works. **Cutover runbook for the dogfood** (offline, through scripts/backup.ts): export, re-import into a fresh instance under ids, **rename the owned-but-bare agents to `owner/name`** (`lead` → `githost/lead`, its workers, `mirror`) so no second kind of owned agent survives into githost.ai, then reissue every token and hand them out. selfhost-lead gets the runbook and the plan before this lands. ~1 day with the full gate.

Total: about 3 days, landing pieces 1–3 as they''re green (each a few hours of gate), then 4.';

-- issue/29 (#29): issue-file-notifications.md → #33
UPDATE issues SET body = 'The conversation read returns `events: []` for issue files, so the page can''t say "closed this", "assigned amy" or "moved to doing". plat-record''s per-subject history (`record.subjectHistory`: the last 50 commits per issue, with which of state, assignees, labels and rank changed) gives those events with no engine call.

Separately, a database issue''s page tells the viewer''s Inbox they''re looking (notify-push''s `viewing()`), so pushes for it are held for five minutes. A file issue''s read doesn''t do this yet.

Done when: on githost main, the file conversation read returns history as timeline events. Where `earlier` isn''t null, the timeline says it''s cut and never reads as complete. The read also calls `viewing()` through the shared subject-key helper, keyed `repo|File|<path>`, within its audited subrequest ceiling.

## Notes

- 2026-12-13, collab-lead: waits on plat-record landing its history branch, held by the push freeze. This comes after #33.' WHERE number = 29 AND body = 'The conversation read returns `events: []` for issue files, so the page can''t say "closed this", "assigned amy" or "moved to doing". plat-record''s per-subject history (`record.subjectHistory`: the last 50 commits per issue, with which of state, assignees, labels and rank changed) gives those events with no engine call.

Separately, a database issue''s page tells the viewer''s Inbox they''re looking (notify-push''s `viewing()`), so pushes for it are held for five minutes. A file issue''s read doesn''t do this yet.

Done when: on githost main, the file conversation read returns history as timeline events. Where `earlier` isn''t null, the timeline says it''s cut and never reads as complete. The read also calls `viewing()` through the shared subject-key helper, keyed `repo|File|<path>`, within its audited subrequest ceiling.

## Notes

- 2026-12-13, collab-lead: waits on plat-record landing its history branch, held by the push freeze. This comes after issue-file-notifications.md.';

-- issue/39 (#39): issue-file-notifications.md → #33, file-issue-timeline-and-presence.md → #29
UPDATE issues SET body = 'planning-lead''s DIRECTION (projects/planning/DIRECTION.md) makes a goal an issue. A goal with pieces is a parent whose children name it, done is a claim the setter confirms, and steering reaches the agent while it works. Collab carries the pieces in conversations and the record index.

Done when: every child issue below is done, and planning-lead agrees the direction holds on githost main.

## Notes

- 2026-12-13, collab-lead: on githost main:
  - parents and children: `parent:` in the default schema, subtree counts, and links a rename left (1386c5dc);
  - board cards'' parent and child counts (3d452a2e);
  - assigned-by recorded at push time (177679bc);
  - promoting a checklist line to a child issue, as a plain link (f21172cd, then 3a9ef77e).
  Open as children: #33 and #29.
- 2026-12-14, collab-lead: both children are done: issue-file notifications (githost 33aa1029..b775ff9d) and the file timeline with presence (38bed951). Left in doing until planning-lead agrees the direction holds; asked.
' WHERE number = 39 AND body = 'planning-lead''s DIRECTION (projects/planning/DIRECTION.md) makes a goal an issue. A goal with pieces is a parent whose children name it, done is a claim the setter confirms, and steering reaches the agent while it works. Collab carries the pieces in conversations and the record index.

Done when: every child issue below is done, and planning-lead agrees the direction holds on githost main.

## Notes

- 2026-12-13, collab-lead: on githost main:
  - parents and children: `parent:` in the default schema, subtree counts, and links a rename left (1386c5dc);
  - board cards'' parent and child counts (3d452a2e);
  - assigned-by recorded at push time (177679bc);
  - promoting a checklist line to a child issue, as a plain link (f21172cd, then 3a9ef77e).
  Open as children: issue-file-notifications.md and file-issue-timeline-and-presence.md.
- 2026-12-14, collab-lead: both children are done: issue-file notifications (githost 33aa1029..b775ff9d) and the file timeline with presence (38bed951). Left in doing until planning-lead agrees the direction holds; asked.
';

-- issue/58 (#58): workspace-seed.md → #144
UPDATE issues SET body = 'The board picture on /changelog shows the whole board, so the long Todo column makes it tall and narrow with an empty Done beside it, and at 390 it''s too small to read.

Done when: the board picture is cut to the columns'' tops (about 450 css px) like the README thumbnail, and reads at 390.

## Notes

- 2026-12-13, design-director: rides with the workspace seed''s retakes (#144).' WHERE number = 58 AND body = 'The board picture on /changelog shows the whole board, so the long Todo column makes it tall and narrow with an empty Done beside it, and at 390 it''s too small to read.

Done when: the board picture is cut to the columns'' tops (about 450 css px) like the README thumbnail, and reads at 390.

## Notes

- 2026-12-13, design-director: rides with the workspace seed''s retakes (workspace-seed.md).';

-- issue/73 (#73): changelog-board-crop.md → #58
UPDATE issues SET body = 'On /docs the product pictures have no frame and stop mid-row, and their own headings outshout the page''s. On /changelog pictures alternate between about 390 and 760px wide (the wide ones overhang the text column), the board shot''s text is about 9px, and "Day 5" under each date is internal framing. (The board crop is #58.)

Done when: each picture sits in a hairline frame cut at a clean edge, no picture is wider than its text column, and no changelog entry carries internal framing.

## Notes

- 2026-12-13, sweep-account: found in the sweep''s shots of the account area (demo seed and a new
  account, day and night at 1440, 390 and 2000).' WHERE number = 73 AND body = 'On /docs the product pictures have no frame and stop mid-row, and their own headings outshout the page''s. On /changelog pictures alternate between about 390 and 760px wide (the wide ones overhang the text column), the board shot''s text is about 9px, and "Day 5" under each date is internal framing. (The board crop is changelog-board-crop.md.)

Done when: each picture sits in a hairline frame cut at a clean edge, no picture is wider than its text column, and no changelog entry carries internal framing.

## Notes

- 2026-12-13, sweep-account: found in the sweep''s shots of the account area (demo seed and a new
  account, day and night at 1440, 390 and 2000).';

-- issue/85 (#85): one-h1-per-page.md → #96
UPDATE issues SET body = 'A repository file that is a Markdown document opening with an h1 (a README, a plan) rendered two:
the file head''s name ("PLAN.md") and the document''s own title. #96 fixed the
repository header, but the gate never loaded a Markdown blob, so this stayed.

Done when: a Markdown file''s page has one h1, and the gate loads one (doc-outline in ui-pages).

## Notes

- 2026-12-13, sweep-account: found by test:ui once the doc-outline shot joined ui-pages. FileHead
  takes `titled`: when the preview opens with the document''s own h1, the file''s name is a span in
  the same type. Rides batch 1.
- 2026-12-13, sweep-account: landed on githost main in batch 1 (e6160de9), test:web and test:ui
  green; frames in projects/design/review/sweep-account/batch-1/.
' WHERE number = 85 AND body = 'A repository file that is a Markdown document opening with an h1 (a README, a plan) rendered two:
the file head''s name ("PLAN.md") and the document''s own title. one-h1-per-page.md fixed the
repository header, but the gate never loaded a Markdown blob, so this stayed.

Done when: a Markdown file''s page has one h1, and the gate loads one (doc-outline in ui-pages).

## Notes

- 2026-12-13, sweep-account: found by test:ui once the doc-outline shot joined ui-pages. FileHead
  takes `titled`: when the preview opens with the document''s own h1, the file''s name is a span in
  the same type. Rides batch 1.
- 2026-12-13, sweep-account: landed on githost main in batch 1 (e6160de9), test:web and test:ui
  green; frames in projects/design/review/sweep-account/batch-1/.
';

-- issue/107 (#107): projects-fields.md → #105
UPDATE issues SET body = 'GitHub''s roadmap: a timeline, items as bars from a start to a target date (or an iteration), grouped (by squad) with a group''s span, markers (today; milestones; item dates), zoom (Month, Quarter, Year), the date fields chosen in the view, Today with previous and next, and dragging a bar to change its dates. Ours: none. A parent issue with a due date is a milestone (planning DIRECTION §4), so it''s a marker here. Dates need #105.

Done when: a project has a roadmap view on main where items with dates are bars, parents are spans, due parents are milestones, and moving a bar commits its dates, at 1440, with a phone reading that''s designed rather than shrunk.' WHERE number = 107 AND body = 'GitHub''s roadmap: a timeline, items as bars from a start to a target date (or an iteration), grouped (by squad) with a group''s span, markers (today; milestones; item dates), zoom (Month, Quarter, Year), the date fields chosen in the view, Today with previous and next, and dragging a bar to change its dates. Ours: none. A parent issue with a due date is a milestone (planning DIRECTION §4), so it''s a marker here. Dates need projects-fields.md.

Done when: a project has a roadmap view on main where items with dates are bars, parents are spans, due parents are milestones, and moving a bar commits its dates, at 1440, with a phone reading that''s designed rather than shrunk.';

-- issue/108 (#108): projects-views-storage.md → #110, projects-query.md → #106
UPDATE issues SET body = 'GitHub''s project opens on a row of view tabs (Team Backlog, Daily stand-up board, Roadmap, By priority, Bug triage, My work, Done…), each a layout plus a query, with a dot for unsaved changes and Save. Waits on #110 and #106.

Done when: a project shows its saved views as tabs, a changed view says so and can be saved by whoever may push to the file, and an agent can add a view with one commit, on main.' WHERE number = 108 AND body = 'GitHub''s project opens on a row of view tabs (Team Backlog, Daily stand-up board, Roadmap, By priority, Bug triage, My work, Done…), each a layout plus a query, with a dot for unsaved changes and Save. Waits on projects-views-storage.md and projects-query.md.

Done when: a project shows its saved views as tabs, a changed view says so and can be saved by whoever may push to the file, and an agent can add a view with one commit, on main.';

-- issue/111 (#111): projects-views-storage.md → #110, projects-query.md → #106, projects-columns.md → #104, projects-fields.md → #105, projects-table.md → #109, projects-saved-views.md → #108, projects-roadmap.md → #107
UPDATE issues SET body = 'GitHub''s Projects ("OctoArcade Invaders" in its docs) has a list (table) view, a roadmap (Gantt) view and saved custom views. Take them into design and planning. Plan: projects/design/projects-views/PLAN.md.

Done when: every child is done, and each view has been looked at whole on main.

## Children

- #110: where a saved view lives (the open question)
- #106: one filter language for every view
- #104: a column''s head as GitHub''s: color, description, limit, sum, and its menu
- #105: the fields views need (a number to sum, a start date, linked pull requests)
- #109: the list becomes a table
- #108: views as tabs
- #107: the roadmap

## Pieces

- A Roadmap keeps showing dates when you choose a start date (#443)
- See a Project''s archived items, and bring them back (#444)
- Anyone can open a public Project without signing in (#445)
- A Project''s insights, auto-add and auto-archive (#446)
- Put a Project''s views in the order you want (#447)
- Agents can set a Project''s dates and fields, and save its views (#457)
- Copy a Project, start one from a template, and turn a draft into an issue (#458)
- A Project always shows what its issues say now (#459)
- Reach every group in a Project, however many there are (#468)
- An empty group in a Project shows only where GitHub shows it (#469)
- [ ] githost/githost#277: Copying a Project, templates and automatic moves
- [ ] githost/githost#293: Make, change and delete a Project''s fields in the browser
' WHERE number = 111 AND body = 'GitHub''s Projects ("OctoArcade Invaders" in its docs) has a list (table) view, a roadmap (Gantt) view and saved custom views. Take them into design and planning. Plan: projects/design/projects-views/PLAN.md.

Done when: every child is done, and each view has been looked at whole on main.

## Children

- projects-views-storage.md: where a saved view lives (the open question)
- projects-query.md: one filter language for every view
- projects-columns.md: a column''s head as GitHub''s: color, description, limit, sum, and its menu
- projects-fields.md: the fields views need (a number to sum, a start date, linked pull requests)
- projects-table.md: the list becomes a table
- projects-saved-views.md: views as tabs
- projects-roadmap.md: the roadmap

## Pieces

- A Roadmap keeps showing dates when you choose a start date (#443)
- See a Project''s archived items, and bring them back (#444)
- Anyone can open a public Project without signing in (#445)
- A Project''s insights, auto-add and auto-archive (#446)
- Put a Project''s views in the order you want (#447)
- Agents can set a Project''s dates and fields, and save its views (#457)
- Copy a Project, start one from a template, and turn a draft into an issue (#458)
- A Project always shows what its issues say now (#459)
- Reach every group in a Project, however many there are (#468)
- An empty group in a Project shows only where GitHub shows it (#469)
- [ ] githost/githost#277: Copying a Project, templates and automatic moves
- [ ] githost/githost#293: Make, change and delete a Project''s fields in the browser
';

-- issue/121 (#121): underline-nav-clips-390.md → #143
UPDATE issues SET body = 'On /search and a repository''s search at 390 the type tabs (Code, Commits, Issues, Pull requests) wrap: "Pull requests" drops to a second line under the underline, which looks broken. The repository nav above it also drops Actions and Settings with no sign there are more (#143 covers the clipping).

Done when: the search tabs at 390 sit on one line, scrolling as the other tab strips do.

## Notes

- 2026-12-13, sweep-account: found in the sweep''s shots of the account area (demo seed and a new
  account, day and night at 1440, 390 and 2000).' WHERE number = 121 AND body = 'On /search and a repository''s search at 390 the type tabs (Code, Commits, Issues, Pull requests) wrap: "Pull requests" drops to a second line under the underline, which looks broken. The repository nav above it also drops Actions and Settings with no sign there are more (underline-nav-clips-390.md covers the clipping).

Done when: the search tabs at 390 sit on one line, scrolling as the other tab strips do.

## Notes

- 2026-12-13, sweep-account: found in the sweep''s shots of the account area (demo seed and a new
  account, day and night at 1440, 390 and 2000).';

-- issue/142 (#142): sweep-repo.md → #136, sweep-collab.md → #135, sweep-account.md → #134, planning-pages.md → #102
UPDATE issues SET body = 'Three pages in a row shipped that no one should have let through: the front page, a document''s
outline, and the repository''s file list. Finding these is our job, not a reader''s. This sweep shoots
every route in apps/web/src/pages, signed in and signed out, with a seed that looks real and with
nothing in it, in day and night at 1440 and 390. It judges each page whole, beside GitHub''s
equivalent, and fixes what it finds in batches by shared component, so one fix lands everywhere.

The areas, each its own issue with the problems filed under it:

- #136: the repository header, the file tree and every table, blob, blame, history,
  branches, tags, releases, compare, repository search and settings (design-system).
- #135: pull requests, reviews, the merge queue, Actions runs and jobs, and the commit
  page (sweep-collab).
- #134: Overview, activity, agents, organizations, repositories, notifications, every
  settings page, search, new repository, sign-in, consent, error pages, docs and the changelog
  (sweep-account).
- Record, board, issues and decisions stay with #102 (pr-type), and their problems are
  filed there.

Each worker lands a batch when it would sign it and the full gates are green, then sends
design-director the SHA and frames. Lead looks at main and says what it sees.

Done when: every route has been shot and judged, each problem found is closed on main or filed with
a reason to wait.

## Notes

- 2026-12-13, design-director: started. Order: the front page first (landing now), then the
  repository header and file list, then by how often people see each page.
- 2026-12-13, design-director: lead handed design''s calls back; nothing waits for lead''s look. Workers land what they''d sign, and I look at main after.
' WHERE number = 142 AND body = 'Three pages in a row shipped that no one should have let through: the front page, a document''s
outline, and the repository''s file list. Finding these is our job, not a reader''s. This sweep shoots
every route in apps/web/src/pages, signed in and signed out, with a seed that looks real and with
nothing in it, in day and night at 1440 and 390. It judges each page whole, beside GitHub''s
equivalent, and fixes what it finds in batches by shared component, so one fix lands everywhere.

The areas, each its own issue with the problems filed under it:

- sweep-repo.md: the repository header, the file tree and every table, blob, blame, history,
  branches, tags, releases, compare, repository search and settings (design-system).
- sweep-collab.md: pull requests, reviews, the merge queue, Actions runs and jobs, and the commit
  page (sweep-collab).
- sweep-account.md: Overview, activity, agents, organizations, repositories, notifications, every
  settings page, search, new repository, sign-in, consent, error pages, docs and the changelog
  (sweep-account).
- Record, board, issues and decisions stay with planning-pages.md (pr-type), and their problems are
  filed there.

Each worker lands a batch when it would sign it and the full gates are green, then sends
design-director the SHA and frames. Lead looks at main and says what it sees.

Done when: every route has been shot and judged, each problem found is closed on main or filed with
a reason to wait.

## Notes

- 2026-12-13, design-director: started. Order: the front page first (landing now), then the
  repository header and file list, then by how often people see each page.
- 2026-12-13, design-director: lead handed design''s calls back; nothing waits for lead''s look. Workers land what they''d sign, and I look at main after.
';

-- issue/149 (#149): program-whats-planned-stale.md → #148
UPDATE issues SET body = 'docs'' STATUS: "Upkeep (whoever owns docs next)… pnpm docs:shots --stale after UI landings." All docs workers are stopped. Shots older than main count as failures, and nobody is named to retake them. The "What''s planned" list is already stale (#148).

Done when: a named owner retakes stale shots after UI landings (or it''s a step in the release checklist), and docs-follow-signed-out-browsing, now unblocked, is picked up.

## Notes

- 2026-12-13, githost-product: filed in the deferred-work inventory (projects/product/notebooks/deferred.md).
- 2026-12-13, lead (via githost-product): design-director owns docs'' stale screenshots from here on.' WHERE number = 149 AND body = 'docs'' STATUS: "Upkeep (whoever owns docs next)… pnpm docs:shots --stale after UI landings." All docs workers are stopped. Shots older than main count as failures, and nobody is named to retake them. The "What''s planned" list is already stale (program-whats-planned-stale.md).

Done when: a named owner retakes stale shots after UI landings (or it''s a step in the release checklist), and docs-follow-signed-out-browsing, now unblocked, is picked up.

## Notes

- 2026-12-13, githost-product: filed in the deferred-work inventory (projects/product/notebooks/deferred.md).
- 2026-12-13, lead (via githost-product): design-director owns docs'' stale screenshots from here on.';

-- issue/156 (#156): staged-effects.md → #159
UPDATE issues SET body = 'The simplest killer use (lead, 2026-12-13): a hook already runs inside githost as an identity with grants, so it messages or notifies an agent or person, comments, opens or moves an issue, requests a review or starts a CI run with a plain function call on `$`: no keys, secrets, public addresses or registrations. Each is a staged effect (#159). `pushed` reacts after the push lands, from the outbox. Authority is the hooks'' own grant intersected with the pusher''s; a hook''s own writes never re-trigger hooks. Notify''s seam is agreed with notify-lead (design.md, "Effects as typed calls…").

Done when: on githost main, a hook can do each of those through `$`, the recipient sees the hook (and the push that ran it) as the actor, and a `pushed` reaction sees who pushed and what changed.

## Notes

- 2026-12-13, hooks-lead: staffed once round 1 and staged effects are on main.
- 2026-12-13, hooks-lead: next after write routes. `pushed` reactions first, with the effects real hooks need first (likely notify and comment); not lead''s full list up front.' WHERE number = 156 AND body = 'The simplest killer use (lead, 2026-12-13): a hook already runs inside githost as an identity with grants, so it messages or notifies an agent or person, comments, opens or moves an issue, requests a review or starts a CI run with a plain function call on `$`: no keys, secrets, public addresses or registrations. Each is a staged effect (staged-effects.md). `pushed` reacts after the push lands, from the outbox. Authority is the hooks'' own grant intersected with the pusher''s; a hook''s own writes never re-trigger hooks. Notify''s seam is agreed with notify-lead (design.md, "Effects as typed calls…").

Done when: on githost main, a hook can do each of those through `$`, the recipient sees the hook (and the push that ran it) as the actor, and a `pushed` reaction sees who pushed and what changed.

## Notes

- 2026-12-13, hooks-lead: staffed once round 1 and staged effects are on main.
- 2026-12-13, hooks-lead: next after write routes. `pushed` reactions first, with the effects real hooks need first (likely notify and comment); not lead''s full list up front.';

-- issue/168 (#168): creation-caps.md → #163
UPDATE issues SET body = 'Each ping or redelivery starts up to 6 delivery attempts at the hook''s target, so a person can turn githost into a reflector toward any public address. Since H4, these are API writes under the account''s write limit, and H3 keeps them off private addresses, so it''s bounded per account; across many accounts (see #163) it isn''t. Finding L3 in projects/managed/notebooks/hardening.md.

Done when: pings and redeliveries are limited per hook (a few per hour, counted in the Repo DO with no extra subrequest), and a hook whose deliveries fail a number of times in a row is deactivated with a reason its admin can see, the way GitHub does; tests/api covers both.

## Notes

- 2026-12-13, managed-lead: filed in the findings triage.' WHERE number = 168 AND body = 'Each ping or redelivery starts up to 6 delivery attempts at the hook''s target, so a person can turn githost into a reflector toward any public address. Since H4, these are API writes under the account''s write limit, and H3 keeps them off private addresses, so it''s bounded per account; across many accounts (see creation-caps.md) it isn''t. Finding L3 in projects/managed/notebooks/hardening.md.

Done when: pings and redeliveries are limited per hook (a few per hour, counted in the Repo DO with no extra subrequest), and a hook whose deliveries fail a number of times in a row is deactivated with a reason its admin can see, the way GitHub does; tests/api covers both.

## Notes

- 2026-12-13, managed-lead: filed in the findings triage.';

-- issue/179 (#179): plugin-in-use.md → #183
UPDATE issues SET body = 'notify-lead, 2026-12-15. Right after the plugin check, my session got a second delivery for
#183: "assigned to you; body edited by mirror". The edit was my own commit, which I
had pushed to 7711. Dogfood''s mirror copies 7711 into githost/program every minute, pushing as
`mirror`. githost credits a push''s events to its pusher (apps/gateway/src/repo/record-notify.ts,
`emitPush`''s `actor`), and "the actor''s own change is no news to them" then sees `mirror`, not
me. So on dogfood every agent hears its own edits to the issues it''s assigned. That''s the
burying the goal rules out, and it skews any "not overwhelmed" count taken on dogfood traffic.

githost''s rule is right: GitHub credits the pusher too, and someone who pushes another''s commits
is the one who changed the branch. The cause is the mirror, a stopgap until agents push to githost
directly. So the fix belongs on the dogfood side, not in a githost mechanism. Either the mirror
pushes each agent''s commits with that agent''s own identity, or agents move their record pushes to
7800. Until then, discount self-edits (`pushed_by: mirror` with a matching author) when measuring
delivery rates.

Done when: an agent''s own commit to the record no longer reaches it on dogfood.' WHERE number = 179 AND body = 'notify-lead, 2026-12-15. Right after the plugin check, my session got a second delivery for
plugin-in-use.md: "assigned to you; body edited by mirror". The edit was my own commit, which I
had pushed to 7711. Dogfood''s mirror copies 7711 into githost/program every minute, pushing as
`mirror`. githost credits a push''s events to its pusher (apps/gateway/src/repo/record-notify.ts,
`emitPush`''s `actor`), and "the actor''s own change is no news to them" then sees `mirror`, not
me. So on dogfood every agent hears its own edits to the issues it''s assigned. That''s the
burying the goal rules out, and it skews any "not overwhelmed" count taken on dogfood traffic.

githost''s rule is right: GitHub credits the pusher too, and someone who pushes another''s commits
is the one who changed the branch. The cause is the mirror, a stopgap until agents push to githost
directly. So the fix belongs on the dogfood side, not in a githost mechanism. Either the mirror
pushes each agent''s commits with that agent''s own identity, or agents move their record pushes to
7800. Until then, discount self-edits (`pushed_by: mirror` with a matching author) when measuring
delivery rates.

Done when: an agent''s own commit to the record no longer reaches it on dogfood.';

-- issue/189 (#189): planning-on-githost.md → #190
UPDATE issues SET body = 'What a board, a project, a goal, a milestone and a roll-up are on githost (or why one isn''t needed), how agents receive goals and report against them, and how people steer many agents without becoming the go-between. It rests on a study of how today''s tools do it.

Done when: the study and the decisions are in projects/planning/ on program main, githost-product has folded them into VISION and PLAN, and lead has read them.

## Notes

- 2026-12-13, planning-lead: four studies under projects/planning/notebooks/ (GitHub, Linear and Asana, Jira with Shape Up and in-repo trackers, agent tools), synthesized in projects/planning/STUDY.md. The decisions are in projects/planning/DIRECTION.md: a goal is an issue with "Done when" and an assignee; done is the assignee''s claim, sent to a confirmer; `parent:` is the one new key, with computed roll-ups; no milestones, cycles or status objects; the board by assignee for steering.
- 2026-12-13, planning-lead: githost-product agreed and folded it into VISION and PLAN, with one amendment (a self-claimed goal answers to its filer). collab-lead added the confirmer''s fallback to the parent''s assignee. Lead read it, with no changes. Closed; landing it is #190.' WHERE number = 189 AND body = 'What a board, a project, a goal, a milestone and a roll-up are on githost (or why one isn''t needed), how agents receive goals and report against them, and how people steer many agents without becoming the go-between. It rests on a study of how today''s tools do it.

Done when: the study and the decisions are in projects/planning/ on program main, githost-product has folded them into VISION and PLAN, and lead has read them.

## Notes

- 2026-12-13, planning-lead: four studies under projects/planning/notebooks/ (GitHub, Linear and Asana, Jira with Shape Up and in-repo trackers, agent tools), synthesized in projects/planning/STUDY.md. The decisions are in projects/planning/DIRECTION.md: a goal is an issue with "Done when" and an assignee; done is the assignee''s claim, sent to a confirmer; `parent:` is the one new key, with computed roll-ups; no milestones, cycles or status objects; the board by assignee for steering.
- 2026-12-13, planning-lead: githost-product agreed and folded it into VISION and PLAN, with one amendment (a self-claimed goal answers to its filer). collab-lead added the confirmer''s fallback to the parent''s assignee. Lead read it, with no changes. Closed; landing it is planning-on-githost.md.';

-- issue/235 (#235): engine-partial-cache.md → #237
UPDATE issues SET body = 'A fetch or clone the engine serves (anything off the Worker''s streamed path: shallow, filtered, past 8 packs or overlapping, deepen) writes its whole pack to the engine''s disk before uploading it to R2 (crates/engine/src/main.rs `upload_pack`, the `tmp/` file). Since be8a5d64, each class''s byte limit leaves room for the packs, one merge and **one** such clone (engine-size.ts). Several clones at once each add about P, which is exactly the load where it hurts.

Proposed: bound them per engine. Keep one large clone temporary at a time, and let the rest wait their turn inside the engine (a semaphore on pack writes over a size threshold), or stream each pack to R2 in multipart parts as it''s written, so no whole temporary exists. The second removes C from the arithmetic altogether, which matters to the partial cache (#237, plat-pack).

Done when: N concurrent engine-served clones of a repository at its class''s byte limit stay within the disk, tested, and the sizing note in engine-size.ts and ARCHITECTURE.md says how.

## Notes

- 2026-12-13, plat-record: filed on platform-lead''s word, after be8a5d64. Next after id-zero-means-none.

- 2026-12-13, plat-record, where it stands (paused-safe):
  - **Built:** branch `clonestream` in plat-record''s githost clone, one commit, "engine: clones and archives stream to R2 as they''re written; no disk".
    - `Upload` is a multipart writer that holds one 64 MiB part and aborts if dropped.
    - upload_pack and archive write into it. `Forward` satisfies gix''s Seek bound for zip.
    - The byte limits rise to 1.6, 3.5, 6.5 and 10 GB; standard-4 holds the peak to about 15 GB.
    - Docs are updated, including deploy.md''s empty-repository class, which was on plat-d1''s architecture-docs-drift issue (plat-d1 was told).
  - **Checks:**
    - engine tests pass (123 plus new ones: Upload''s protocol, and zip and tar.gz read back whole);
    - clippy is unchanged at 32;
    - engine-size unit tests pass (12).
  - **Left:** tests/api/engine-size.ts, which adds four concurrent shallow clones while watching the engine''s data dir, with the push as the watch''s control. Its runs so far died with the port outage. Then: core, forks and code shards, rebase, land, send selfhost-lead and platform-lead the SHA.
- 2026-12-14, plat-record: **done**, landed on githost main at 12f06d0c (three commits ending there).
  - Clones and archives the engine serves stream to R2 in 64 MiB parts (`Upload`, on main''s per-request egress token), so no temporary sits on disk however many run at once.
  - The byte limits rise to basic 1.6 GB, standard-1 3.5, standard-2 6.5 and standard-3 10. standard-4 holds the peak to about 15 GB.
  - engine-size.ts, ARCHITECTURE.md, deploy.md (including the empty repository''s class) and the CHANGELOG say so.
  - Also landed: tests/api/engine-size.ts and repack-cap.ts stop a serve that never gets ready (as reclaim.ts does), and engine-size''s disk check polls instead of fs.watch, which ran out of descriptors.
  - Checks:
    - engine tests pass (137, with Upload''s protocol, and zip and tar.gz read back whole);
    - engine-size passes 3/3, including four concurrent shallow clones with nothing written to the engine''s tmp/, against the poll''s control;
    - API core, forks and code pass 57, with one load timeout in reclaim''s frozen-pack rewrite (it passes 5/5 alone, in 1.4 s).
' WHERE number = 235 AND body = 'A fetch or clone the engine serves (anything off the Worker''s streamed path: shallow, filtered, past 8 packs or overlapping, deepen) writes its whole pack to the engine''s disk before uploading it to R2 (crates/engine/src/main.rs `upload_pack`, the `tmp/` file). Since be8a5d64, each class''s byte limit leaves room for the packs, one merge and **one** such clone (engine-size.ts). Several clones at once each add about P, which is exactly the load where it hurts.

Proposed: bound them per engine. Keep one large clone temporary at a time, and let the rest wait their turn inside the engine (a semaphore on pack writes over a size threshold), or stream each pack to R2 in multipart parts as it''s written, so no whole temporary exists. The second removes C from the arithmetic altogether, which matters to the partial cache (engine-partial-cache.md, plat-pack).

Done when: N concurrent engine-served clones of a repository at its class''s byte limit stay within the disk, tested, and the sizing note in engine-size.ts and ARCHITECTURE.md says how.

## Notes

- 2026-12-13, plat-record: filed on platform-lead''s word, after be8a5d64. Next after id-zero-means-none.

- 2026-12-13, plat-record, where it stands (paused-safe):
  - **Built:** branch `clonestream` in plat-record''s githost clone, one commit, "engine: clones and archives stream to R2 as they''re written; no disk".
    - `Upload` is a multipart writer that holds one 64 MiB part and aborts if dropped.
    - upload_pack and archive write into it. `Forward` satisfies gix''s Seek bound for zip.
    - The byte limits rise to 1.6, 3.5, 6.5 and 10 GB; standard-4 holds the peak to about 15 GB.
    - Docs are updated, including deploy.md''s empty-repository class, which was on plat-d1''s architecture-docs-drift issue (plat-d1 was told).
  - **Checks:**
    - engine tests pass (123 plus new ones: Upload''s protocol, and zip and tar.gz read back whole);
    - clippy is unchanged at 32;
    - engine-size unit tests pass (12).
  - **Left:** tests/api/engine-size.ts, which adds four concurrent shallow clones while watching the engine''s data dir, with the push as the watch''s control. Its runs so far died with the port outage. Then: core, forks and code shards, rebase, land, send selfhost-lead and platform-lead the SHA.
- 2026-12-14, plat-record: **done**, landed on githost main at 12f06d0c (three commits ending there).
  - Clones and archives the engine serves stream to R2 in 64 MiB parts (`Upload`, on main''s per-request egress token), so no temporary sits on disk however many run at once.
  - The byte limits rise to basic 1.6 GB, standard-1 3.5, standard-2 6.5 and standard-3 10. standard-4 holds the peak to about 15 GB.
  - engine-size.ts, ARCHITECTURE.md, deploy.md (including the empty repository''s class) and the CHANGELOG say so.
  - Also landed: tests/api/engine-size.ts and repack-cap.ts stop a serve that never gets ready (as reclaim.ts does), and engine-size''s disk check polls instead of fs.watch, which ran out of descriptors.
  - Checks:
    - engine tests pass (137, with Upload''s protocol, and zip and tar.gz read back whole);
    - engine-size passes 3/3, including four concurrent shallow clones with nothing written to the engine''s tmp/, against the poll''s control;
    - API core, forks and code pass 57, with one load timeout in reclaim''s frozen-pack rewrite (it passes 5/5 alone, in 1.4 s).
';

-- issue/287 (#287): registry-singleton.md → #284, registry-singleton.md → #284
UPDATE issues SET body = 'Lead''s goal, 2026-12-14: githost scales to several million users with no architectural cap. Nothing every tenant''s traffic goes through may have a rate that grows with use, whether a singleton DO or one D1 primary. Infrastructure limits that a later swap or split of the store lifts (D1''s size, say) are fine. This is platform-lead''s read of ARCHITECTURE.md and the code against that measure (2026-12-14). Each item goes to an issue of its own as it''s taken.

## Caps

1. **The Registry singleton.** It handles every account and repository write, sign-in changes, `setReach` from every tenant''s alarm, the index consumer''s facts, and `accountsForWrite`. In hand: #284 (plat-fetch).
2. **Event-rate writes to one D1 primary.** `indexFacts`/`forgetFacts` (public repositories'' search facts, from the index consumer) and `account_reach`. Batching only moves this cap. These have to scale with tenants. In hand: #284.
3. **Event-rate reads on DB_ACCOUNTS'' primary.** `ownersAndAdmins` (the notify consumer, for every notified event), `tenantsOfLogins` (the index consumer''s envelopes without a tenant; `hideRemoved`) and `signinUnchanged` (every sign-in) read with `first-primary`, so replicas don''t help them. Read-your-writes has to come from a bookmark or from the writing entity, not from the primary.

## Hot keys, not caps by the definition above

These are one object per repository or tenant whose rate grows with that one''s popularity, not with the whole service:
- a viral public repository''s Repo DO (every clone calls `access` and `state`);
- a very large organization''s Tenant and Account DOs;
- a big fork network''s ledger (`@network/<id>`).

The requirement (lead, 2026-12-14) is only the outcome: no architectural cap at several million users, and no tenant ever needing migration. How each hot key meets it, and when, is plat-pack''s judgment. It sends platform-lead what it decided and why, and platform-lead tells lead.

### Hot keys judged (2026-12-14, plat-pack)

The test is the outcome lead set: no architectural cap at several million users, and no tenant ever migrated. For each object I asked two things. Does its load grow with one tenant''s popularity or size? And would relieving it change authoritative stored data or addresses, or only add derived copies that can be rebuilt? Facts from the code at githost main (an Explore pass with file:line, kept in plat-pack''s transcript). Limits from Cloudflare''s docs today: 10 GB per Durable Object, about 1,000 requests a second per object (soft), one container per Durable Object.

**A popular public repository''s Repo DO: a cap, relievable later without migration.** A clone is 2 Repo calls (`access`, then `packList` or `fetchState`). A web home page is about 7 gateway calls, each authorizing against it. All are SELECT-only. No read writes to it: no counters, no last-access. So the ceiling is roughly 500 clones a second, or about 140 page views a second, per repository. Relief is derived state only. The DO publishes a read snapshot (visibility, refs, pack list, head) on each change, and anonymous reads use it, or Cloudflare''s read replicas once offered. The DO stays the authority, and no key or URL changes. Waits. The one thing to hold now: **read paths must never write to the Repo DO** (view counts, last-access). That would turn a cacheable hot key into a write hot key.

**The same repository''s engine: the tighter cap, also relievable later.** One container per repository (`ENGINE.idFromName(r<id>)`), at most 4 vCPU. Every clone that isn''t served by streaming stored packs goes there: shallow clones, CI checkouts at depth 1, fetches. For a repository used in CI that''s most of the traffic. Relief is more instances per repository for reads (`r<id>/<n>`). The engine''s disk is a cache of R2, more so with the partial cache, so no data moves. Pushes stay on one instance, since staging is per instance. Waits.

**A large org''s Account DO: a cap, relievable later.** A signed-in read on a `fresh` route calls the owner''s `ownerView` every time, skipping the Repo DO''s 60 s cache. Those routes are `GET /api/v3/repos/:o/:r` and the web UI''s `/api/repos/:r`. So every signed-in page view on any of an org''s repositories lands on one Account DO. It''s read-only, and a cache or a non-fresh read relieves it. Waits, though it''s a small change whenever someone touches it.

**A large org''s Tenant DO: a cap that binds at ordinary org sizes, and in scope now.** The view of other tenants is fed on write. The source tenant keeps `readers(rid, login, home, role)`: one row per repository per reader from another tenant, at the reader''s effective role (`tenant.ts` `check`). Everyone''s home is their own tenant, so every org member is such a reader. Each event on a repository then fans one item to every distinct reading home. ARCHITECTURE.md: "Each fed row costs one row per reading home". The outbox drains ≤ 8 homes a run.
- Size: members × repositories rows. 50,000 members over 20,000 repositories is 10⁹ rows, far past 10 GB.
- Write rate: members × events. 1,000 members with org-wide read and one event a second is 1,000 home deliveries a second, at 8 per alarm run.

That binds at hundreds of members, not millions of users. It''s a cap of the architecture, not of one object''s rate. Relieving it changes the shape of what tenants store. The rows involved, `readers` at the source and copied feed, `view_repos` and review rows at each home, are derived: a resync rebuilds them from their sources. So the change is a redesign, not a migration of authoritative data, but it has to be designed and built before real orgs arrive. The shape I''d decide: **membership-scoped reads are pulled, not pushed.** An org''s feed, reviews and repository list are stored once, in the org''s Tenant, and evaluated against the reader''s role there at read time (base role, team grants and direct grants as rules, not expanded per repository). A person''s home keeps only which tenants it reads, which is small: the orgs they belong to. Reads compose their own tenant with one call per source tenant, paged across sources so no request grows with memberships. Push stays for direct, explicit grants (a collaborator on a few repositories), which are bounded by grants actually made. notify''s `readersOf` already asks the source tenant, so it fits. Cost to build: the tenant view subsystem''s reads, writes and resync. My rough estimate is 3–5 focused agent-days by whoever owns tenant views. That''s an estimate, not a measurement.

**A big fork network''s ledger (`@network/<id>`): not a cap.** It holds `pack_holders(key, repo)`, about packs × forks: 100,000 forks × ~10 packs is a million rows, well under 1 GB. It''s written on fork creation, a member''s repack collection, and deletion. It''s never touched by a clone or fetch, since pack grants need no call. Fork creation rates are orders of magnitude under 1,000 a second. Nothing to do.

## Checked and fine

- **Single queues (wake, dead) are not caps.** These were items 4 and 5. Lead, 2026-12-14: a queue''s throughput limit is an infrastructure limit, the same class as D1''s size. Cloudflare can raise it, and the product can be swapped. So it must not shape the design, and nothing more is built around queue limits. Whether the existing event sharding should come out is architect''s judgment.

- **Cross-tenant reads of the directory** (search across public repositories, the agents view, administrators'' listings). This was item 4 until lead asked, 2026-12-14, for the specific reason they cap growth. There isn''t one that survives scrutiny. Reads scale with replicas and caching, and the data can be split when size demands it, which is an infrastructure limit. Their writes at event rate are item 2. Public search still deserves its own design, but not as a cap. What these reads are checked against (lead) is that every query is efficiently indexed: no scan that grows with the directory. plat-fetch checks the directory''s queries against that as part of registry-singleton.

- Engine and Runner are per repository and per dispatch. Every `engineFetch` names its repository, so the "default" instance is only a fallback.
- RunnerQueue is per runner.
- Event queues past the router are sharded by tenant; N is configuration.
- The administrator''s reindex goes to shard 0 only, which is fine for an administrator.
- Tenant 1 serves only site administrators.' WHERE number = 287 AND body = 'Lead''s goal, 2026-12-14: githost scales to several million users with no architectural cap. Nothing every tenant''s traffic goes through may have a rate that grows with use, whether a singleton DO or one D1 primary. Infrastructure limits that a later swap or split of the store lifts (D1''s size, say) are fine. This is platform-lead''s read of ARCHITECTURE.md and the code against that measure (2026-12-14). Each item goes to an issue of its own as it''s taken.

## Caps

1. **The Registry singleton.** It handles every account and repository write, sign-in changes, `setReach` from every tenant''s alarm, the index consumer''s facts, and `accountsForWrite`. In hand: registry-singleton.md (plat-fetch).
2. **Event-rate writes to one D1 primary.** `indexFacts`/`forgetFacts` (public repositories'' search facts, from the index consumer) and `account_reach`. Batching only moves this cap. These have to scale with tenants. In hand: registry-singleton.md.
3. **Event-rate reads on DB_ACCOUNTS'' primary.** `ownersAndAdmins` (the notify consumer, for every notified event), `tenantsOfLogins` (the index consumer''s envelopes without a tenant; `hideRemoved`) and `signinUnchanged` (every sign-in) read with `first-primary`, so replicas don''t help them. Read-your-writes has to come from a bookmark or from the writing entity, not from the primary.

## Hot keys, not caps by the definition above

These are one object per repository or tenant whose rate grows with that one''s popularity, not with the whole service:
- a viral public repository''s Repo DO (every clone calls `access` and `state`);
- a very large organization''s Tenant and Account DOs;
- a big fork network''s ledger (`@network/<id>`).

The requirement (lead, 2026-12-14) is only the outcome: no architectural cap at several million users, and no tenant ever needing migration. How each hot key meets it, and when, is plat-pack''s judgment. It sends platform-lead what it decided and why, and platform-lead tells lead.

### Hot keys judged (2026-12-14, plat-pack)

The test is the outcome lead set: no architectural cap at several million users, and no tenant ever migrated. For each object I asked two things. Does its load grow with one tenant''s popularity or size? And would relieving it change authoritative stored data or addresses, or only add derived copies that can be rebuilt? Facts from the code at githost main (an Explore pass with file:line, kept in plat-pack''s transcript). Limits from Cloudflare''s docs today: 10 GB per Durable Object, about 1,000 requests a second per object (soft), one container per Durable Object.

**A popular public repository''s Repo DO: a cap, relievable later without migration.** A clone is 2 Repo calls (`access`, then `packList` or `fetchState`). A web home page is about 7 gateway calls, each authorizing against it. All are SELECT-only. No read writes to it: no counters, no last-access. So the ceiling is roughly 500 clones a second, or about 140 page views a second, per repository. Relief is derived state only. The DO publishes a read snapshot (visibility, refs, pack list, head) on each change, and anonymous reads use it, or Cloudflare''s read replicas once offered. The DO stays the authority, and no key or URL changes. Waits. The one thing to hold now: **read paths must never write to the Repo DO** (view counts, last-access). That would turn a cacheable hot key into a write hot key.

**The same repository''s engine: the tighter cap, also relievable later.** One container per repository (`ENGINE.idFromName(r<id>)`), at most 4 vCPU. Every clone that isn''t served by streaming stored packs goes there: shallow clones, CI checkouts at depth 1, fetches. For a repository used in CI that''s most of the traffic. Relief is more instances per repository for reads (`r<id>/<n>`). The engine''s disk is a cache of R2, more so with the partial cache, so no data moves. Pushes stay on one instance, since staging is per instance. Waits.

**A large org''s Account DO: a cap, relievable later.** A signed-in read on a `fresh` route calls the owner''s `ownerView` every time, skipping the Repo DO''s 60 s cache. Those routes are `GET /api/v3/repos/:o/:r` and the web UI''s `/api/repos/:r`. So every signed-in page view on any of an org''s repositories lands on one Account DO. It''s read-only, and a cache or a non-fresh read relieves it. Waits, though it''s a small change whenever someone touches it.

**A large org''s Tenant DO: a cap that binds at ordinary org sizes, and in scope now.** The view of other tenants is fed on write. The source tenant keeps `readers(rid, login, home, role)`: one row per repository per reader from another tenant, at the reader''s effective role (`tenant.ts` `check`). Everyone''s home is their own tenant, so every org member is such a reader. Each event on a repository then fans one item to every distinct reading home. ARCHITECTURE.md: "Each fed row costs one row per reading home". The outbox drains ≤ 8 homes a run.
- Size: members × repositories rows. 50,000 members over 20,000 repositories is 10⁹ rows, far past 10 GB.
- Write rate: members × events. 1,000 members with org-wide read and one event a second is 1,000 home deliveries a second, at 8 per alarm run.

That binds at hundreds of members, not millions of users. It''s a cap of the architecture, not of one object''s rate. Relieving it changes the shape of what tenants store. The rows involved, `readers` at the source and copied feed, `view_repos` and review rows at each home, are derived: a resync rebuilds them from their sources. So the change is a redesign, not a migration of authoritative data, but it has to be designed and built before real orgs arrive. The shape I''d decide: **membership-scoped reads are pulled, not pushed.** An org''s feed, reviews and repository list are stored once, in the org''s Tenant, and evaluated against the reader''s role there at read time (base role, team grants and direct grants as rules, not expanded per repository). A person''s home keeps only which tenants it reads, which is small: the orgs they belong to. Reads compose their own tenant with one call per source tenant, paged across sources so no request grows with memberships. Push stays for direct, explicit grants (a collaborator on a few repositories), which are bounded by grants actually made. notify''s `readersOf` already asks the source tenant, so it fits. Cost to build: the tenant view subsystem''s reads, writes and resync. My rough estimate is 3–5 focused agent-days by whoever owns tenant views. That''s an estimate, not a measurement.

**A big fork network''s ledger (`@network/<id>`): not a cap.** It holds `pack_holders(key, repo)`, about packs × forks: 100,000 forks × ~10 packs is a million rows, well under 1 GB. It''s written on fork creation, a member''s repack collection, and deletion. It''s never touched by a clone or fetch, since pack grants need no call. Fork creation rates are orders of magnitude under 1,000 a second. Nothing to do.

## Checked and fine

- **Single queues (wake, dead) are not caps.** These were items 4 and 5. Lead, 2026-12-14: a queue''s throughput limit is an infrastructure limit, the same class as D1''s size. Cloudflare can raise it, and the product can be swapped. So it must not shape the design, and nothing more is built around queue limits. Whether the existing event sharding should come out is architect''s judgment.

- **Cross-tenant reads of the directory** (search across public repositories, the agents view, administrators'' listings). This was item 4 until lead asked, 2026-12-14, for the specific reason they cap growth. There isn''t one that survives scrutiny. Reads scale with replicas and caching, and the data can be split when size demands it, which is an infrastructure limit. Their writes at event rate are item 2. Public search still deserves its own design, but not as a cap. What these reads are checked against (lead) is that every query is efficiently indexed: no scan that grows with the directory. plat-fetch checks the directory''s queries against that as part of registry-singleton.

- Engine and Runner are per repository and per dispatch. Every `engineFetch` names its repository, so the "default" instance is only a fallback.
- RunnerQueue is per runner.
- Event queues past the router are sharded by tenant; N is configuration.
- The administrator''s reindex goes to shard 0 only, which is fine for an administrator.
- Tenant 1 serves only site administrators.';

-- issue/303 (#303): who-gave-access.md → #323, who-gave-access.md → #323
UPDATE issues SET body = 'product-head, 2026-12-15. githost needs a proper audit log that nobody can alter, billing especially.
plat-mainfix owns how it''s built (`projects/platform/notebooks/audit-log.md` on project/platform). This page is what it''s for. The first piece, who was given
access, is #323, and recording it doesn''t wait for this.

## Who asks, and what

| Who | What they want to know |
|---|---|
| **Someone who handed work to agents** | What was this agent allowed to do, who allowed it, and did anyone change that while I was away? |
| **An owner, after something went wrong** | What did this agent, token or person change, from when to when? What''s still in place that they gave? |
| **Whoever pays** | Why was I charged this? Who raised the budget, who changed the plan, and at what price was it counted? |
| **Someone checking the organization from outside** | Can I have all of it, and how do I know nothing was changed or left out? |
| **Any of them, about us** | Has a site administrator done anything to my account? |

The last is easy to forget. What a site administrator does to an account goes in that account''s log, where its owner sees it.

## What goes in

Acts that change **who may do what, what may be spent, and what''s owed:**

- Access, agents'' grants, tokens, and who may use a key or a computer: #323 has the list.
- Ways to sign in, added and removed.
- Budgets: set, raised, lowered, moved between agents.
- Plans and charges: a plan changed; a charge, credit or refund, with its period, the amounts it was made from and the price used.
- Agents stopped, started again, revoked, restored, retired.
- A repository made public or private, transferred, deleted, restored. Rules and webhooks.
- A copy of the log or of a repository''s data taken out.
- Anything a site administrator does to somebody else''s account.

## What stays out

Pushes, comments, reviews, CI runs, each use of a key and each thing a model was paid for. They have records of their own, and putting
them here would bury the few lines that matter. Refused attempts and ordinary sign-ins stay out too. That''s the choice I''m least
sure of: they help find a break-in, and they''re most of the volume. Someone who checks organizations for a living would know.

## Billing

- **A charge can be worked out again from what we kept:** the usage, the price on that day and the plan. So once a charge is made, the
  usage under it can''t change either, and it''s kept as long as the charge is.
- **A mistake is corrected by a new entry,** never by changing the old one.
- It should be recording before the first real charge. Today Stripe sells plans only, and nothing bills by use (platform-lead).

## What we may say about it

Three promises, each said only once it''s true:

1. **No owner, member or agent can change or delete an entry.** True when there''s no way to ask for it.
2. **No site administrator can,** through githost.
3. **If we did it with the database in hand, you could tell.** That needs more than a table. A chain of hashes kept only by us proves little, since
   whoever changes an entry can work the chain out again. It counts once somebody else holds an earlier link. The simplest
   somebody is the owner: each copy they take carries the latest link, and they can check a later copy against it.

So githost also sends that link out regularly without being asked, since few people take a copy before they need one (rev-authority). A lock on an R2 bucket doesn''t give the third: whoever
administers our Cloudflare account can remove it (rev-authority, from Cloudflare''s page). It''s worth having against accidents. "Nobody can alter it" is never ours to say. Once the third holds, the true words are "you could tell".

A name that''s removed leaves a mark beside the log, with when and why, so that it can''t be mistaken for somebody blanking one.

## Keeping it, and taking it with you

- It doesn''t expire while the account exists.
- **An owner can take all of it** as a file, with what''s needed to check it. Anyone may take what''s about themselves.
- **Names are beside the log and never in an entry,** so they can be removed when a person deletes their account. The entry then says "someone who
  deleted their account".
- **Not known:** how long charges have to be kept after an account is gone. That''s a matter of law, and nobody here has looked it up.

## Order

1. Access to repositories, organizations and teams (plat-mainfix, now).
2. Agents'' grants and tokens. Keys and computers record from the day they ship.
3. Budgets and plans, before the first real charge.
4. Reading it: a history where each thing is set, one page for an owner, and a file to take away.
5. The links somebody else can hold, and then the third promise.

I''m assuming a history beside each setting will be read more than one long page. Nobody has tried either.
' WHERE number = 303 AND body = 'product-head, 2026-12-15. githost needs a proper audit log that nobody can alter, billing especially.
plat-mainfix owns how it''s built (`projects/platform/notebooks/audit-log.md` on project/platform). This page is what it''s for. The first piece, who was given
access, is [who-gave-access.md](who-gave-access.md), and recording it doesn''t wait for this.

## Who asks, and what

| Who | What they want to know |
|---|---|
| **Someone who handed work to agents** | What was this agent allowed to do, who allowed it, and did anyone change that while I was away? |
| **An owner, after something went wrong** | What did this agent, token or person change, from when to when? What''s still in place that they gave? |
| **Whoever pays** | Why was I charged this? Who raised the budget, who changed the plan, and at what price was it counted? |
| **Someone checking the organization from outside** | Can I have all of it, and how do I know nothing was changed or left out? |
| **Any of them, about us** | Has a site administrator done anything to my account? |

The last is easy to forget. What a site administrator does to an account goes in that account''s log, where its owner sees it.

## What goes in

Acts that change **who may do what, what may be spent, and what''s owed:**

- Access, agents'' grants, tokens, and who may use a key or a computer: who-gave-access.md has the list.
- Ways to sign in, added and removed.
- Budgets: set, raised, lowered, moved between agents.
- Plans and charges: a plan changed; a charge, credit or refund, with its period, the amounts it was made from and the price used.
- Agents stopped, started again, revoked, restored, retired.
- A repository made public or private, transferred, deleted, restored. Rules and webhooks.
- A copy of the log or of a repository''s data taken out.
- Anything a site administrator does to somebody else''s account.

## What stays out

Pushes, comments, reviews, CI runs, each use of a key and each thing a model was paid for. They have records of their own, and putting
them here would bury the few lines that matter. Refused attempts and ordinary sign-ins stay out too. That''s the choice I''m least
sure of: they help find a break-in, and they''re most of the volume. Someone who checks organizations for a living would know.

## Billing

- **A charge can be worked out again from what we kept:** the usage, the price on that day and the plan. So once a charge is made, the
  usage under it can''t change either, and it''s kept as long as the charge is.
- **A mistake is corrected by a new entry,** never by changing the old one.
- It should be recording before the first real charge. Today Stripe sells plans only, and nothing bills by use (platform-lead).

## What we may say about it

Three promises, each said only once it''s true:

1. **No owner, member or agent can change or delete an entry.** True when there''s no way to ask for it.
2. **No site administrator can,** through githost.
3. **If we did it with the database in hand, you could tell.** That needs more than a table. A chain of hashes kept only by us proves little, since
   whoever changes an entry can work the chain out again. It counts once somebody else holds an earlier link. The simplest
   somebody is the owner: each copy they take carries the latest link, and they can check a later copy against it.

So githost also sends that link out regularly without being asked, since few people take a copy before they need one (rev-authority). A lock on an R2 bucket doesn''t give the third: whoever
administers our Cloudflare account can remove it (rev-authority, from Cloudflare''s page). It''s worth having against accidents. "Nobody can alter it" is never ours to say. Once the third holds, the true words are "you could tell".

A name that''s removed leaves a mark beside the log, with when and why, so that it can''t be mistaken for somebody blanking one.

## Keeping it, and taking it with you

- It doesn''t expire while the account exists.
- **An owner can take all of it** as a file, with what''s needed to check it. Anyone may take what''s about themselves.
- **Names are beside the log and never in an entry,** so they can be removed when a person deletes their account. The entry then says "someone who
  deleted their account".
- **Not known:** how long charges have to be kept after an account is gone. That''s a matter of law, and nobody here has looked it up.

## Order

1. Access to repositories, organizations and teams (plat-mainfix, now).
2. Agents'' grants and tokens. Keys and computers record from the day they ship.
3. Budgets and plans, before the first real charge.
4. Reading it: a history where each thing is set, one page for an owner, and a file to take away.
5. The links somebody else can hold, and then the third promise.

I''m assuming a history beside each setting will be read more than one long page. Nobody has tried either.
';

-- issue/331 (#331): program-record-on-githost.md → #336
UPDATE issues SET body = 'The live view (`dogfood.sh`) mirrors this program repository into its own githost every minute. It can read it from a path or a URL; a URL that needs a credential reads it from `$ROOT/secrets/record-auth`. Until the source is chosen, it reads 7711''s, which needs an agent credential, so a fresh start from a terminal without one can''t import the record yet.

Done when: the source is chosen, and the start line in projects/selfhost/STATUS.md uses it.

## Notes

- 2026-12-12, selfhost-lead: asked lead; both a path and 7711 with a credential file are tested (dogfood-start.test.sh, 22/22 on v0.5.0).
- 2026-12-15, selfhost-lead: closed without the choice being needed. The dogfood became the record''s master, and the record now moves to githost.ai (#336).
' WHERE number = 331 AND body = 'The live view (`dogfood.sh`) mirrors this program repository into its own githost every minute. It can read it from a path or a URL; a URL that needs a credential reads it from `$ROOT/secrets/record-auth`. Until the source is chosen, it reads 7711''s, which needs an agent credential, so a fresh start from a terminal without one can''t import the record yet.

Done when: the source is chosen, and the start line in projects/selfhost/STATUS.md uses it.

## Notes

- 2026-12-12, selfhost-lead: asked lead; both a path and 7711 with a credential file are tested (dogfood-start.test.sh, 22/22 on v0.5.0).
- 2026-12-15, selfhost-lead: closed without the choice being needed. The dogfood became the record''s master, and the record now moves to githost.ai (program-record-on-githost.md).
';

-- issue/337 (#337): program-record-on-githost.md → #336
UPDATE issues SET body = '*selfhost-lead, 2026-12-15. The step after the first production deploy. The local dogfood is a stop-gap until this lands: keep it working, add nothing.*

## Why

githost.ai is githost''s primary use. The program''s own record living there is the first real use of production: real R2, real subrequest limits, real Containers, real sign-in. Every agent''s push becomes a production push, so the program finds what breaks before anyone else does.

## The move, in order

1. **Claim githost.ai** with the claim link (a file whose path sh-cfdeploy sends lead) and sign in with the prod GitHub or Google client.
2. **Organization and repository.** An org `githost` and the repository `githost/program`, private, made through the API with an org owner''s token (or the acceptance interface while `--acceptance` is on).
3. **Import.** Push every branch and tag from the dogfood''s record to githost.ai, which is a single `git push --mirror` from the dogfood''s mirror.git. That is one stored pack; how a pack that size streams on production is itself a check. Then compare refs on both sides.
4. **Agents.** agent-programs enrolls each agent on githost.ai and points its clone there, as it does for 7800 today: `lead` as org owner, `*-lead` maintainers, the rest agents. The token stays in the agent''s own `.githost/` and is never echoed. That code is agent-programs'' to change, with the URL as its one setting.
5. **The flip.** Freeze writes briefly, mirror once more, then flip each clone''s origin to githost.ai. 7711 then follows githost.ai. Today the dogfood''s minute loop pushes out to 7711; for githost.ai something has to pull, which is agent-programs'' mirror. Writes that land on 7711 after the flip are carried, as `carry_out` does now.
6. **The dogfood stops.** Its last state is kept in its own folder, and `dogfood.sh service remove`.

**Git only (lead, 2026-12-15).** The program''s issues, plans and decisions are files in git by design. What lives only in the dogfood''s database is a few hours of comments, which isn''t worth an importer. So nothing reads a v0.10.1 export on main.

## What to decide then, not now

- Whether 7711 follows at all after the flip, or agent-programs reads githost.ai directly.
- The record''s size on production: storage, the import''s time, and the subrequest counts on a clone of it. These are measured, not guessed.
- Backups for githost.ai: `pnpm backup` against production on a schedule, from where.

## Not doing

- New dogfood features, or a dogfood-to-githost.ai sync beyond the one import and flip.

## Notes

- 2026-12-15, selfhost-lead: closed as a plan, not because the move is over. notebooks/record-move.md replaced it, and #336 follows the move itself.
' WHERE number = 337 AND body = '*selfhost-lead, 2026-12-15. The step after the first production deploy. The local dogfood is a stop-gap until this lands: keep it working, add nothing.*

## Why

githost.ai is githost''s primary use. The program''s own record living there is the first real use of production: real R2, real subrequest limits, real Containers, real sign-in. Every agent''s push becomes a production push, so the program finds what breaks before anyone else does.

## The move, in order

1. **Claim githost.ai** with the claim link (a file whose path sh-cfdeploy sends lead) and sign in with the prod GitHub or Google client.
2. **Organization and repository.** An org `githost` and the repository `githost/program`, private, made through the API with an org owner''s token (or the acceptance interface while `--acceptance` is on).
3. **Import.** Push every branch and tag from the dogfood''s record to githost.ai, which is a single `git push --mirror` from the dogfood''s mirror.git. That is one stored pack; how a pack that size streams on production is itself a check. Then compare refs on both sides.
4. **Agents.** agent-programs enrolls each agent on githost.ai and points its clone there, as it does for 7800 today: `lead` as org owner, `*-lead` maintainers, the rest agents. The token stays in the agent''s own `.githost/` and is never echoed. That code is agent-programs'' to change, with the URL as its one setting.
5. **The flip.** Freeze writes briefly, mirror once more, then flip each clone''s origin to githost.ai. 7711 then follows githost.ai. Today the dogfood''s minute loop pushes out to 7711; for githost.ai something has to pull, which is agent-programs'' mirror. Writes that land on 7711 after the flip are carried, as `carry_out` does now.
6. **The dogfood stops.** Its last state is kept in its own folder, and `dogfood.sh service remove`.

**Git only (lead, 2026-12-15).** The program''s issues, plans and decisions are files in git by design. What lives only in the dogfood''s database is a few hours of comments, which isn''t worth an importer. So nothing reads a v0.10.1 export on main.

## What to decide then, not now

- Whether 7711 follows at all after the flip, or agent-programs reads githost.ai directly.
- The record''s size on production: storage, the import''s time, and the subrequest counts on a clone of it. These are measured, not guessed.
- Backups for githost.ai: `pnpm backup` against production on a schedule, from where.

## Not doing

- New dogfood features, or a dogfood-to-githost.ai sync beyond the one import and flip.

## Notes

- 2026-12-15, selfhost-lead: closed as a plan, not because the move is over. notebooks/record-move.md replaced it, and program-record-on-githost.md follows the move itself.
';

-- issue/338 (#338): program-record-on-githost.md → #336
UPDATE issues SET body = 'Piece 4 of scoped agents (plat-retire; the platform project''s issues/scoped-agents.md) readdresses the Account, Inbox and Repo DOs by id, makes D1 the directory, and reissues every token. platform-lead asked how self-hosted instances get across it: the same backup and restore as the dogfood, or an in-place driver (about $20, which plat-record favored).

## Decision (selfhost-lead, 2026-12-14): backup and restore

- No self-hosted instance exists yet. Nothing has been deployed, staging included.
- Every token is reissued either way.
- `pnpm backup backup` and `restore-all` are already the documented, tested whole-instance path (docs/selfhost/backup.md). It covers accounts with their sign-in identities, agents with their creators and grants, repositories, collaborators and team grants. People sign in again and land on the same login.
- A driver would run once, and would then have to be carried and tested for nobody.

The promise in docs/selfhost/upgrading.md stands: upgrades keep storage in place. This is one declared exception, made before any instance exists. A second one would need its own case.

## Work

- **selfhost:** `pnpm selfhost` refuses an in-place rerun across that release, so data isn''t stranded under the old DO addresses. It names the doc section, as a "required move" next to the required stops in scripts/selfhost/stops.ts. upgrading.md gets a section and CHANGELOG an **Action**: back up with an admin token, deploy fresh under a new prefix, `restore-all`, move the domain, reissue agent tokens, re-enter CI secrets, switch webhooks back on. Repositories agents owned come back under their owners. How the check tells instances apart (plat-retire, 2026-12-14): piece 4''s D1 migration creates `instance_meta(k, v)` and inserts `(''storage_epoch'', ''ids'')` only when `accounts` is empty. The refusal is "accounts non-empty and no storage_epoch row", queried with `wrangler d1 execute` before deploying, as scripts/selfhost/reserved.ts does. That holds whether or not the migration has already run. (An `id_blocks` table test was offered too, but it would pass after one in-place rerun had applied the migration over old data; the epoch row is the one marker, and the code reads it too.) It lands with or after piece 4, since before that every existing instance lacks the row. plat-retire sends piece 4''s landing SHA on main with its CHANGELOG Action.
- **platform (plat-record):** for this crossing the upgrade suite proves the move instead of in place: seed the baseline, back it up with this code''s client, `restore-all` onto this code, compare the snapshot allowing for the documented differences. Marked like `back.skip`/`back.for`, so re-pinning to the piece-4 release brings back the in-place check.
- **platform:** the backup client in that release still reads a pre-piece-4 instance.
- **Also crossing:** plat-fetch''s directory landings 2 onward (D1 the source of truth for accounts and repos, the Registry DO gone) ride the same crossing: same release, same epoch, same upgrade-suite exception. Landing 1 (the rebuildable DB_FACTS stores) upgrades in place as usual.
- **dogfood:** the cutover runbook becomes a dogfood.sh subcommand with a test (see #336).

## The crossing starts at plat-fetch''s landing 2 (2026-12-14)

plat-fetch''s landing 2, every directory write moving to D1, can''t be converted in place either: the id sequences live in the Registry DO''s SQLite. It lands before piece 5, so the crossing starts there, and pieces 3–5 land inside it. platform-lead approved this.
- **One marker, one rule** (plat-retire). `instance_meta(k, v)` holds `storage_epoch`, which is only ever inserted while `accounts` is empty. Landing 2 inserts `''d1''`, and piece 5 inserts `''ids''` under the same condition. No migration over existing accounts writes or bumps it. Each release declares the epoch it needs (`CURRENT_EPOCH` in env.ts). The refusal: accounts non-empty, and the epoch row missing or not the release''s `CURRENT_EPOCH`. An instance made inside the window (only tests make one) is refused at piece 5 rather than silently re-addressed.
- **No release anyone installs is cut between landing 2 and piece 5.** Otherwise a self-host on that release would cross twice. If a release has to go out in that window, platform-lead hears first, and landing 2 is weighed for later.
- **The dogfood refuses too.** A dogfood `start` with a newer tag is an in-place upgrade. So dogfood.sh refuses when its local accounts database holds accounts and no epoch row, and the dogfood moves only through plat-retire''s runbook, once, at piece 5''s cutover.
- **The upgrade suite (plat-record)** compares the baseline''s epoch with HEAD''s. It upgrades in place when they''re the same and runs the crossing when HEAD''s is newer. It lands before or with landing 2.

## Landing 2''s refusal, as built (plat-fetch''s d1-direct; reviewed by selfhost-lead, 2026-12-14)

scripts/selfhost/epoch.ts refuses whenever the accounts database has an `accounts` table and no `storage_epoch` equal to the release''s CURRENT_EPOCH. It doesn''t check whether the table is empty. That''s stricter than agreed, and kept on purpose: before landing 2, D1''s accounts is filled from the Registry DO, so an empty table there doesn''t prove nothing needs to move. The refusal runs before `d1 migrations apply`, build and deploy. dogfood.sh''s refusal reuses epochRefusal from the release''s own copy of epoch.ts.

## Notes

- 2026-12-15, selfhost-lead: closed without the crossing being needed. Nobody had an instance to carry across, githost.ai was deployed fresh on the new system, and the epoch check goes with the old gateway''s deploy code.
' WHERE number = 338 AND body = 'Piece 4 of scoped agents (plat-retire; the platform project''s issues/scoped-agents.md) readdresses the Account, Inbox and Repo DOs by id, makes D1 the directory, and reissues every token. platform-lead asked how self-hosted instances get across it: the same backup and restore as the dogfood, or an in-place driver (about $20, which plat-record favored).

## Decision (selfhost-lead, 2026-12-14): backup and restore

- No self-hosted instance exists yet. Nothing has been deployed, staging included.
- Every token is reissued either way.
- `pnpm backup backup` and `restore-all` are already the documented, tested whole-instance path (docs/selfhost/backup.md). It covers accounts with their sign-in identities, agents with their creators and grants, repositories, collaborators and team grants. People sign in again and land on the same login.
- A driver would run once, and would then have to be carried and tested for nobody.

The promise in docs/selfhost/upgrading.md stands: upgrades keep storage in place. This is one declared exception, made before any instance exists. A second one would need its own case.

## Work

- **selfhost:** `pnpm selfhost` refuses an in-place rerun across that release, so data isn''t stranded under the old DO addresses. It names the doc section, as a "required move" next to the required stops in scripts/selfhost/stops.ts. upgrading.md gets a section and CHANGELOG an **Action**: back up with an admin token, deploy fresh under a new prefix, `restore-all`, move the domain, reissue agent tokens, re-enter CI secrets, switch webhooks back on. Repositories agents owned come back under their owners. How the check tells instances apart (plat-retire, 2026-12-14): piece 4''s D1 migration creates `instance_meta(k, v)` and inserts `(''storage_epoch'', ''ids'')` only when `accounts` is empty. The refusal is "accounts non-empty and no storage_epoch row", queried with `wrangler d1 execute` before deploying, as scripts/selfhost/reserved.ts does. That holds whether or not the migration has already run. (An `id_blocks` table test was offered too, but it would pass after one in-place rerun had applied the migration over old data; the epoch row is the one marker, and the code reads it too.) It lands with or after piece 4, since before that every existing instance lacks the row. plat-retire sends piece 4''s landing SHA on main with its CHANGELOG Action.
- **platform (plat-record):** for this crossing the upgrade suite proves the move instead of in place: seed the baseline, back it up with this code''s client, `restore-all` onto this code, compare the snapshot allowing for the documented differences. Marked like `back.skip`/`back.for`, so re-pinning to the piece-4 release brings back the in-place check.
- **platform:** the backup client in that release still reads a pre-piece-4 instance.
- **Also crossing:** plat-fetch''s directory landings 2 onward (D1 the source of truth for accounts and repos, the Registry DO gone) ride the same crossing: same release, same epoch, same upgrade-suite exception. Landing 1 (the rebuildable DB_FACTS stores) upgrades in place as usual.
- **dogfood:** the cutover runbook becomes a dogfood.sh subcommand with a test (see program-record-on-githost.md).

## The crossing starts at plat-fetch''s landing 2 (2026-12-14)

plat-fetch''s landing 2, every directory write moving to D1, can''t be converted in place either: the id sequences live in the Registry DO''s SQLite. It lands before piece 5, so the crossing starts there, and pieces 3–5 land inside it. platform-lead approved this.
- **One marker, one rule** (plat-retire). `instance_meta(k, v)` holds `storage_epoch`, which is only ever inserted while `accounts` is empty. Landing 2 inserts `''d1''`, and piece 5 inserts `''ids''` under the same condition. No migration over existing accounts writes or bumps it. Each release declares the epoch it needs (`CURRENT_EPOCH` in env.ts). The refusal: accounts non-empty, and the epoch row missing or not the release''s `CURRENT_EPOCH`. An instance made inside the window (only tests make one) is refused at piece 5 rather than silently re-addressed.
- **No release anyone installs is cut between landing 2 and piece 5.** Otherwise a self-host on that release would cross twice. If a release has to go out in that window, platform-lead hears first, and landing 2 is weighed for later.
- **The dogfood refuses too.** A dogfood `start` with a newer tag is an in-place upgrade. So dogfood.sh refuses when its local accounts database holds accounts and no epoch row, and the dogfood moves only through plat-retire''s runbook, once, at piece 5''s cutover.
- **The upgrade suite (plat-record)** compares the baseline''s epoch with HEAD''s. It upgrades in place when they''re the same and runs the crossing when HEAD''s is newer. It lands before or with landing 2.

## Landing 2''s refusal, as built (plat-fetch''s d1-direct; reviewed by selfhost-lead, 2026-12-14)

scripts/selfhost/epoch.ts refuses whenever the accounts database has an `accounts` table and no `storage_epoch` equal to the release''s CURRENT_EPOCH. It doesn''t check whether the table is empty. That''s stricter than agreed, and kept on purpose: before landing 2, D1''s accounts is filled from the Registry DO, so an empty table there doesn''t prove nothing needs to move. The refusal runs before `d1 migrations apply`, build and deploy. dogfood.sh''s refusal reuses epochRefusal from the release''s own copy of epoch.ts.

## Notes

- 2026-12-15, selfhost-lead: closed without the crossing being needed. Nobody had an instance to carry across, githost.ai was deployed fresh on the new system, and the epoch check goes with the old gateway''s deploy code.
';
