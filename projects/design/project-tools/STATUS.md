# project-tools: what a database Project has beside its views

Rows P17, P20, P24–P27 in research/parity/record-projects.md (audit/parity): a Project's fields,
settings, workflows, insights, templates and copying, and draft issues, on the database Project page
(`/orgs|/users/:x/projects/:n`). views-work owns the page's views, layouts and items. projects-list
owns lists, New project, linking and the Archived items page. projects-api puts GraphQL/REST/MCP
over the Domain routes I add.

## Where it stands (2026-12-19)

**On githost main, and live on githost.ai:**
- **P24 settings:** name, description, README, visibility, close/reopen, delete; Manage access (base
  role, people and agents); the Fields list.
- **P17 fields** (githost/githost#293): settings/fields/new and settings/fields/<id>. A field of any
  kind can be added, renamed and deleted, and its options and iterations (with breaks) added,
  edited, reordered and deleted. A field changed meanwhile answers 409, and renaming Status's options
  keeps the workflows that set them. Reached from Settings → Fields and from the table's + menu.
  parity-record confirmed it in Chrome and WebKit.
- **P20 drafts:** edited and converted in the item panel.
- **P25 workflows:** the four Status workflows, auto-add from a repository, and auto-archive, which
  runs within a minute of any change to the Project and every few hours. Each has one switch beside
  its name that saves as it's turned (5b87aa443a).
- **P26 insights:** current charts (column, bar, stacked, line; group by; sum; filter), saved and
  renamed. "No <field>" is grey, and a public Project's Insights opens to visitors.
- **P27:** Make a copy, and templates.

Design-chief's notes on workflows and New field (`fix/workflow-notes`) are on main.

**On githost main since 422c68ee10 (2026-12-19), not yet seen live:**
- **The burn-up (githost/program#480):** Insights opens on it. A walk on GitHub passed every check, for a full Project
  and one older than its history, at 390 and 1440, light and dark; pictures on `shots/project-tools`, `burn-up/`.
  Still to do: a custom range (GitHub has one; here it's 2 weeks, 1 month, 3 months or Max).
- **The burn-up is done** (main 32f6e935b5), with design-chief's notes in, and they've seen it.
- **Closing an issue on Done is done** and seen whole: the Workflows card, a drop that closes, its Undo, which reopens
  the issue as the same person while nothing about it has changed since (main e2767c6087), and the refusal. An issue's
  change told late no longer undoes a newer one (`contentChanged` ignores an older `updatedAt`). Pictures are in
  `close-on-done/` on `shots/project-tools`, which goes once design-chief has seen them.
- **The older-data removal for items and iterations** is written on `chore/projects-older-items` (githost-fields
  clone, local, not yet type-checked). It lands when wiki-pages' `items_lacking_a_field` and `iterations_past_the_cap`
  read 0 on githost.ai.
- **Items from other owners' repositories show** (main fd5d942ce, read by access-set). They were hidden from
  everyone. Now the directory says whose each repository is, and the Project's owner's Tenant and those of the two others
  with the most there are asked, each about its own (`standingOf` in projects-domain.ts). A fourth owner's items on a
  page are hidden and say only why; another owner's Tenant failing hides only its items. access-set adds a capped
  agent's case after access-1.
- **My clone is `githost-fields`** (fresh, 364 MB). The `githost` folder can't be made again in the sandbox.
- **Watch:** main's run on GitHub (gate-green sends failures). views-work's test "leaves assigning to who may in
  the repository" failed on main before this landed, and they've been told.
- The backup suite that serves githost hasn't run to its end with item_states in it: on the branch it stopped on a CI
  job that never started. test/projects-backup.test.ts covers the table going out and coming back.

**How it's been used:** walk scripts in `$TMPDIR/pt/*.ts` (walk.ts, fields-walk.ts, switch-walk.ts)
are copied to tests/system/project-tools-walk.ts on a branch that is never merged, and run with
away.ts. They always exit 1, so the log, which holds the pictures as SHOT lines, is kept. Pictures for
design-chief go on an orphan `shots/project-tools` branch of this repository, which is deleted once
they've been seen.

## The burn-up: how it works

- **GitHub's definition:** items by issue state over time, Open, Completed (closed as completed, or
  merged), Not planned (or duplicate), and Closed (a pull request closed unmerged); never Status.
  Archived and deleted items are left out on every day; a filter applies to what items are now. A
  draft is open.
- **Why `was` on each row:** the read takes only the changes after the range's start, newest first,
  and undoes them from each item's state now. Without the state each change left, the state at the
  start would need every item's whole history.
- **Rows:** at most MAX_STATE_ROWS = 5,000 changes, one entry each of the covering index
  `item_states_at (at DESC, state, was)`; declared 5,200 read. Past it the chart starts at the oldest
  change read (`cut`) and says so. The open items' copy is the same kept copy insights() reads.
- **An existing Project's past** is seeded from each item's add and its last close, 500 items an alarm
  (fillItemStates; project.states_after is how far it is). One statement in the migration was the first
  version; projects-api objected, rightly: it grows with the Project and runs as the object wakes. An
  item whose facts change before its page comes is seeded first (seedBefore), or its first kept change
  would read as its add. Until it's all in, the read answers `reading: true` and no points.
  project.states_from is when full history began, drawn as a dashed line.
- **When the seeding can go:** once no Project on githost.ai has `project.states_after` set (null is
  done, and a new Project starts null). Then fillItemStates, seedStates, seedBefore, itemStatesPending,
  the `reading` answer, the page's "Reading this Project's history" and the column all go together.
  `states_from` and its dashed line stay: those Projects' earlier history is still partial. Nothing
  reports `states_after` across Projects yet, so checking means asking live-ops.
- **An add's rows:** POST /drafts, 31 read measured against 34 declared. An export's and a restore's
  ceilings allow four history rows an item; nothing caps how often one is reopened.
- **Colors** (dataviz validator, both schemes, stack order): completed purple, not planned aqua,
  closed red, open blue. GitHub's grey for not planned fails the chroma floor.
- **Not done:** "Max" starts from the oldest item's add as the item copy has it, so a Project
  restored with older history starts later than that history. Saved charts with Time on X come
  after this. A Project past MAX_COPIED_ITEMS open items answers 422, which the Insights page doesn't
  yet say in words (the current charts have the same gap).

## Closing an issue when its Status is set to Done: how it works

GitHub's "Auto-close issue", asked for by design-chief through views-work. Main has only the other direction
(item_closed sets Done). It counts toward issue files going. It's off for every Project, new ones included, until an
admin turns it on (design-chief: GitHub's docs name the two that start on, and it isn't one), and it closes
issues only, never a pull request.

- **Where the close happens:** in the call a Status write already makes to the issue's repository
  (projects-ops.ts tellStatus, PUT /project-items/:n/:projectId). It carries the person's seal, so the Project
  adds `close: true` when the Status became the workflow's option, and the repository closes the issue
  once the Status is kept, through the same edit as the Close button (project-items-http.ts autoClose). The Project makes no extra call; the repository's route
  goes from 0 subrequests to can()'s 2. The table, the item panel and a board drag should all get it through
  patchItem, and so do REST, GraphQL and MCP. Adding items with a Status (POST /items/batch) doesn't close.
- **Who may close:** the person who set the Status, by the repository's own rule (its author, or triage and
  above; a path-limited caller by mayWriteIssue). Writing a Project doesn't give anyone a way to close issues
  in a repository where they couldn't. Where they may not, the Status still changes, the issue stays open, and the
  web and MCP say so (ChangedItem.autoClose). An issue they can't read gets no such word, since the Project hides it.
  The close is theirs in the timeline. access-set read this rule and agreed.
- **Not from a workflow's own Status:** only a person's write closes, so item_added or item_closed setting Done
  never does, and the two directions can't loop.
- **When the two name different options:** closing at "Shipped" would come back through item_closed and move the
  item to "Done". item_closed leaves a Status alone when it's already the one that closed the issue.
- **A migration, projects/0019:** the workflows table's CHECK names the four kinds, so it's rebuilt to take a fifth,
  its rows carried across.

## Decisions

- The panel's writes post to their own route (`…/items/:id`), not through the view's
  project-write.ts, so views-work's files change only where a draft's title becomes a link.
- The README is rendered in the Worker (`lib/projects/readme.ts`), so it costs no subrequest.
- Domain halves (workflows, charts, copy, fields) are mine; projects-api wraps them in GitHub's API.
- A workflow's switch is a checkbox with role="switch" that covers its whole label, above its drawn
  track. Drawn under the track, it couldn't be clicked.
- The subrequest audit compares a page's counts signed in. A visitor's redirect to sign-in makes no
  calls, so a check that asks as a visitor also asks as a member (06aa3d0781).
- **A field's use (GET /fields/:id/use) is a cap, not a measurement: 2,200 rows read** (githost main
  e9362ae52d). It reads at most FIELD_USE_COUNTED = 1,000 values through item_values_field
  (`WHERE field_id = ? LIMIT 1000`). Each value is an index entry plus its row, because the index is on
  field_id alone, so that's at most 2,000. Add the field, its options and iterations, and the caller's
  role, about 200. It's counted in TypeScript, so there's no sorter's second read. Past 1,000 the page
  says "1,000 or more items". That's MECHANISMS rule 1's "per page of fixed size" (the page is 1,000
  values) and rule 4's "indexed and paged". Why not a kept count: one per option or iteration would be
  written on every value change of every item, the hot path, to save reads on an admin page opened
  rarely. Rule 3 weighs against that. If 2,200 is too many for one page view, the lever is
  FIELD_USE_COUNTED: at 200, it's about 600 rows, and past that the page says "200 or more".

## On the six: code for older data (Projects' part, agreed with projects-api)

From `projects/platform/notebooks/code-for-old-data.md` (project/platform). wiki-pages has the counts to run; the code goes
when each is 0.
- **`parentTitle`, `draft`, `linkedPulls`, `reviewers`** become required in ContentFacts, and the fallbacks go.
  `blocked` stays optional: it's left out on purpose.
- **An iteration longer than 98 days** that may still be saved (`iterationOf`). If any is stored, shorten it first:
  `keptIterationsOf` relies on the 98 days.
- **The seeding of the burn-up's past** (`project.states_after`). Restoring a backup made before migration 0018 starts
  it too, because a restore runs the later migrations over the rows. So without it such a Project comes back with no
  past on its chart; the commit has to say so.
- `open_values`' filling looks alike and stays: new fields and removed options use it.

## After the six priorities, in order (design-chief, 2026-12-19)

1. **Hidden columns beside a board** (HiddenColumns.astro): drop the count when it's 0 ("No Status 0"). Keep the
   column's name and Show.
2. **What agents spent on a Project's issues,** on the Project, with group sums, saying "of what you can see" when
   something is left out. Agree the read with projects-api first: it has to cost the same however many issues and
   repositories the Project holds. The design is in SPEND.md, with projects-api's changes in. It has no group
   sums, for the reasons there. architect has said yes. Not built: it comes after the
   six, or sooner if platform-head says the six have no more work for me.
3. **The burn-up's custom range** (githost/program#480), after that: no new Insights work before it.

## Open

- **The three-owner limit (a gap against GitHub, which has none).** A page of a Project asks at most three owners' Tenants
  which of their repositories the reader can read, to keep its subrequests fixed. So a Project drawing on a fourth owner
  hides, on that page, items people can read. What would remove it is one read that answers for every owner at once.
  access-set says no such place exists today: the reader's own `received_grants` lags, and it leaves out base roles,
  teams and caps. The only thing that can answer is each owner's own Tenant. Two ways I see:
  - A copy kept at the Project of each owner's answer for each reader, told by the owner when a reader's role there
    changes, as the facts are. It's exact only if every change is told, and the number of readers isn't bounded.
  - Asking more owners in pieces the page drives one request at a time, so items arrive as their owners answer. That
    keeps each request fixed and has no limit, at the cost of a page that fills in.
  I'd try the second first: it stores nothing new about access. Not started.

- GET /access and PUT /base-role should leave out retired or revoked agents (projects-api's
  `agentsGone`).
