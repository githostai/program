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

**Landing: the burn-up (githost/program#480), in two pieces.**
- `feat/480-burn-up-states` (the Domain half): `item_states (item_id, at, state, was)`, written in
  projects-sql.ts insertItem, convertItem and setFacts (only on a change of state) and dropped by
  deleteItem. GET /insights/burnup (?range=2w|1m|3m|max, ?filter) walks back from each item's state
  now through the changes after the range's start (projects-burnup.ts).
- `feat/480-burn-up-chart` (on top of it): Insights opens on Burn up (a URL naming a chart, or
  `?chart=status`, draws that one), BurnupChart.astro and ProjectBurnup.astro, the side list shared
  (InsightsSide.astro), tests/web updated.
- **Where each stands:** neither is merged. The Domain half is project-tools' own to merge
  (design-chief) with land.ts --away. It's rebased on projects-api's 0017, with its migration as
  projects/0018, and pushed as `feat/480-item-states`. projects-api has read its storage and seeding and has no
  objection (not the arithmetic in projects-ops.ts). Its Domain, backup and rows-declared tests pass
  locally (71); the suites that serve githost (web, rows, backup) are waiting for a machine on GitHub.
  floor-schema, who is folding the migrations, knows 0018 is coming and wants to hear when it's on main.
- **Seen in a browser once** (both widths, both schemes), and that run found a wrong 2-week chart and
  crowded dates at 390, since fixed and not yet seen again. The existing-Project marker and the
  "being read" page haven't been seen at all.
- Walk: `walk/burn-up` (never merged) backdates item_states in the served system's SQLite
  (GITHOST_STATE_DIR) so the picture has months of history, then makes the Project one from before its
  history. Run `node --check` on it before queueing it.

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

## Landing: closing an issue when its Status is set to Done (`feat/close-on-done`, written, nothing run yet)

GitHub's "Auto-close issue", asked for by design-chief through views-work. Main has only the other direction
(item_closed sets Done). It counts toward issue files going. It's off for every Project, new ones included, until an
admin turns it on (design-chief: GitHub's docs name the two that start on, and it isn't one), and it closes
issues only, never a pull request. Stacked on `feat/480-item-states`, whose 0018 comes before its 0019.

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
  The close is theirs in the timeline. This decides who can do something, so it gets a reader before merging.
- **Not from a workflow's own Status:** only a person's write closes, so item_added or item_closed setting Done
  never does, and the two directions can't loop.
- **When the two name different options:** closing at "Shipped" would come back through item_closed and move the
  item to "Done". item_closed leaves a Status alone when it's already the one that closed the issue.
- **A migration, projects/0019:** the workflows table's CHECK names the four kinds, so it's rebuilt to take a fifth,
  its rows carried across. Ask live-ops whether 19 is free, and tell floor-schema when it lands.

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

## Open

- GET /access and PUT /base-role should leave out retired or revoked agents (projects-api's
  `agentsGone`).
