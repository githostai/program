# projects-list: status

*2026-12-19.* On githost main: the lists of database Projects (`/orgs/<org>/projects`, `/users/<user>/projects`, the repository's
Projects tab), unlinking, reading a public Project signed out, the archive, deleting an item, a board column's menu, a table heading's
menu with links to a field's settings, linked pull requests and reviewers, and the archive for signed-out visitors. Reviewers who only
commented, templates in New project, and a repository's Deployments pages. Left: what looking at the Deployments pages changed is in
team-pages' round for main (`fix/deployments-looked-at`), and the keyboard check of Add item is to pass once on the real page.

## Where it stands

| Piece | Where | State |
| --- | --- | --- |
| The three lists, New project, linking, unlinking | on main | Live. Walked in a browser |
| Public Projects for a visitor, signed out | on main | Seen on githost.ai signed out; githost/program#445 closed |
| Archive: one item, several, Archived items, bringing back | on main (ed410c53bd; its index 19386c8e12) | Walked. A person's archive is requested by the web suite too (96b054952a) |
| Delete from project, asked first (P21) | on main (ce69d740b7, ceae29a34d) | Walked. The Domain's DELETE answers the item as it was, so deleting from the archive stays at 4 subrequests |
| A board column's menu (githost/program#104) | on main (6d16c0924f, 97bea52700, 065e26b9e3) | Walked; issue closed |
| A table heading's menu (githost/program#109) | on main (515d611fc6) | Walked; issue closed |
| Linked pull requests and Reviewers (githost/program#105) | on main (b5e9e2d7bb) | Walked; issue closed. Migrations issues/0022 (an index) and project-items/0005 (one facts message per item) |
| Field settings and Delete field from a heading; an empty select keeps its dot's room; docs for both menus | on main (840991f7b6) | Web-checked |
| The archive for signed-out visitors, and the "⋯" menu for them (no Make a copy) | on main (1941fef929) | Web-checked |
| Reviewers who only commented ("Commented", as GitHub's field has them) | on main (dbd70eb3d6) | Domain-tested |
| Templates in New project, `is:template` (P27) | on main (a6667c5599) | Web-checked, and walked in a browser: pick a template, make a Project from it |
| New project's "Start from" label has room above it | on main (fabe6128e5) | A label is inline, so its top margin did nothing |
| An empty Project goes straight to Add item, with no "0 items" and no "None"; Add item puts the cursor in its field when it opens | on main (fabe6128e5, 8bbc499da2) | The empty page seen at 390 and 1440. The cursor moves within the click: a `toggle` listener came after the first keys, so a quick typist's title went to the button. By mouse it's walked; by Enter and Space it's tried on the component alone in Chrome |
| A list of templates (`is:template`) counts its templates | on main (92a7408d65) | It took the counts of all the owner's Projects from `project_counts` (directory 0018), which came in beside it. The directory test caught it only on main: each side passed alone |
| The Deployments pages: environments with their newest deployment, and the activity log | on main (fabe6128e5) | The web suite passes on them, at most 8 subrequests each. Looked at whole with `tools/deployments-walk.ts`, with none and with many |
| What looking changed: a proper empty page, no link to a deployment taken down, the one that failed named on top, the description leading its row in the log | `fix/deployments-looked-at`, not on main yet | Every check of it in the walk passed, at 390 and 1440, light and dark |

**The walk** is `tools/projects-lists-walk.ts` in this folder. To run it, copy it to `tests/ui/` on a throwaway branch of githost and give
that branch to the shared `away.ts`; delete the branch after. It starts its own githost and Chrome on GitHub's machine and uses every piece
above as an owner, a member who only reads, someone outside and a signed-out visitor, with long names, other scripts, and a Project of 260
items. It prints `ok` or `FAIL` for each thing it tries, and its pictures as `SHOT <name> <base64>` lines. A GraphQL request may make 10
subrequests, so it sends two mutations at a time. Last run: 106 checks, none failing.

## Deployments: what's decided, and what's open

- **Two pages, on the API as it is.** `/deployments` answers "what's running where", a row for each environment with its newest deployment.
  `/deployments/activity_log` answers "what went out, and when", for one environment or all; it's the address GitHub's API gives an
  environment's page. At most 4 subrequests of their own.
- **Nothing is drawn for protection rules** (required reviewers, wait timers, branch limits). The API refuses them, since nothing enforces
  them yet, and a page that offered them would promise a guard that isn't there.
- **A deployment's log link is lost once the next one replaces it** (githost/githost#317): the automatic `inactive` status is written with
  no log, though the status before it has one.
- **Open:** whether a repository's front page should say what's deployed, as GitHub's sidebar does. It costs that page a subrequest.
  Not checked: what a pull request and a commit should say of their deployments.

## What's built

- **One read for every list** (packages/directory/src/project-reads.ts `listedProjects`): scope (an owner or a
  repository), visibility (public, the viewer's own, and the owner's when the viewer is inside it), `is:open`
  or `is:closed`, `is:public` or `is:private`, `is:template`, title words, and a sort by update, creation or title in either
  direction. It reads the page and both counts in one D1 batch, so it's **one subrequest at any number of
  Projects**. The cursor is the last row's id. The query looks that row's sort key up itself, so a title cursor
  needs no long text in the address. GraphQL's `ownerProjects` and `repoProjects` are separate reads. Moving
  `projectsV2(query, orderBy)` onto this one is projects-api's, and needs open and closed listed together.
- **One list on the page** (ProjectList.astro) for all three: the search box holds the state (GitHub's `is:` and `sort:`
  qualifiers), Open / Closed with counts, a Sort menu, rows linking `/…/projects/<n>` (the Project, not a
  view, so the first view stays the Project's choice), 30 to a page. NewProject.astro is the shared New project form.
- **Link a project** lists what's linked already first, closed ones too, each with a check. Choosing one again unlinks it. Before
  this it offered linked Projects as if they weren't, and there was no way to unlink.
- **The archive**: `GET /archive` and `POST /archive` on the Project. One write archives or brings back up to 100 items. The list
  is the latest archived first, with a search by title. On the page: Archive in an item's menu, checkboxes in the table with a bar at
  the foot of the window, Undo in the outcome, and Archived items in the Project's "⋯" (`…/projects/<n>/archive`).
- **Deleting** an item asks first and says what stays: the issue, or nothing of a draft.
- **A column's menu** changes one column (`PATCH /views/:n/column`) or one option (`PATCH /fields/:id/option`), so two people changing
  different columns don't undo each other. **A heading's menu** is links alone: unsaved until Save, and no JavaScript.
- **Linked pull requests and Reviewers** travel with an item's facts, as its parent's title does (`extrasOf` in project-items-ops.ts). A
  pull request that merges, closes or is renamed tells the Projects of each issue it named, at most 100, found by an index. The
  migration tells items that were there already once.
- **Templates**: where an organization has some, New project starts empty or from one of them. It's the same copy as Make a copy, with
  its drafts.
- **Ceilings** (tests/web/budget.ts): an org's list 8, a person's 5, a repository's tab 10, the archive 4.

## Decided, and what it rests on


- **An index on another aspect's table goes in that aspect's migrations.** A restore rebuilds a table with its owner's migrations
  only (restore-sql.ts `changers`), so the cross-reference source index lives in issues/0022, not in project-items. A migration that
  writes to the queue writes in its current shape (lib's actor/0003-coalesced.sql: `messageId`, keyed by type and payload).
- **A change reaches a Project in the repository's next alarm or the one after.** An alarm's budget can go to the event fan-out first, and
  the Project's message waits for the next alarm, due at once (measured: about 15 ms later). So a test runs alarms until no
  `project-items/facts` message waits, at most four, and then looks. One that runs a single alarm passes or fails by what else was queued.
- **project-items/0005 can be deleted once it has run everywhere.** It makes no table; it queues one refresh for each item that was in a
  Project before linked pull requests and reviewers were kept. It's finished when every repository on githost.ai with rows in
  `project_items` has recorded project-items/5 and has none left with `pending = 1`. Not checked yet.
- **A write answers what it changed.** The Domain's `DELETE /items/:id` answers the item as it was, so the web says what went
  without reading it first: one call, not two, and no gap between the read and the delete.
- An org's private Projects show to its members (readOrg's viewerRole). The repository tab
  asks the Tenant's standing instead, which also counts outside collaborators. If that difference matters,
  the org list can ask standing for +1.
- An agent's projects list (Bot owner) shows with a two-tab profile and no New project. GitHub has no such
  page. It exists only because an agent can own Projects through GraphQL.
- `creator:` isn't there: the directory has no creator column on `projects`.
- **A linked pull request is one in the issue's own repository that mentions it**, as the issue's page lists them. That settles who may
  see it: whoever reads the item reads its repository. One in another repository is left out, and so are teams asked to review, whose
  names are their organization's. GitHub counts only closing words ("Fixes #3") and links made by hand. If mentions turn out to be noise
  in a Project, both places should change together. Not checked with anyone who plans in one.
- **The archive's search never says what a hidden item is called.** The repositories the reader can read are asked for first, and the
  search and its count match only drafts and items in those. Without a search, a hidden item is listed as "Redacted item", as in a view.
- **Archiving asks for no `expect`.** It loses nothing and Undo brings the item back, so a change made meanwhile is no reason to refuse it.
- **The bar for checked rows is fixed to the foot of the window**, so checking a row never moves the row under the pointer. CSS alone
  shows it, so it works without JavaScript.
- `archiveByHand` in projects-ops.ts is the one place a person archives or brings back an item. project-tools' auto-archive puts its
  hold on restored items there, so both the single and the batch route get it.
- Signed out, the lists, a public Project and its
  views. A private one answers as a number that names nothing, after the same one call. These pages are never cached, so one made
  private stops showing with the next request. Settings, workflows, archive and copy stay behind sign-in.

## For whoever runs the checks

- In a walk, find a table's row by its link. Each row's closed Delete dialog holds the same title, earlier in the page, so waiting for
  the first text that matches waits on something hidden.
- The web checks alone: `WEB_ONLY="sign-in with a human,projects tab,projects lists,projects v2" pnpm test:web`. Without the sign-in
  check the browser stays signed out.
- [seed-projects.ts](seed-projects.ts) makes eight Projects on a served demo team. It's typechecked by nothing and hasn't been run.
