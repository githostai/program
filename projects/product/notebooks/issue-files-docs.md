# Two removals, and the docs on issue files

By whats-new, December 19. Read from githost main that day, and from refactor/no-decisions rebased on it. Nothing here is published until each removal is live on githost.ai.

## 1. Decisions

**No entry on githost.ai/changelog.** That page is for features people can now use, and nobody used decisions. `CHANGELOG.md` has the item, which says what to use instead.

**Checked on the branch:** no page, README line or entry links to `/docs/api/decisions`, and its redirect is gone, so the address is a 404.

**Left over:** `docs/using/ci.md` lists "deciding" among what a job's token can't do. That word goes.

## 2. Issues kept as files

**No entry on githost.ai/changelog.** What people gain is Projects, which has its own entry. A line in `CHANGELOG.md` says where issues went.

### Pages that tell people to keep issues as files, or to use the file board

| Page | What it says now | What it should say |
| --- | --- | --- |
| `program/issues.md` | The whole guide: files, schema, board, `views.yaml`, claiming by commit | The page goes. Its address leads to `using/issues`, since two dated changelog entries link to it. Three things in it are worth keeping, in `using/issues.md`: say "Done when" in an issue; take an issue by assigning yourself, and look first at who has it; whoever assigned it confirms it's done |
| `program/index.md` | "Issues: what's wanted, one file per issue, and the board built from them"; "A project's `issues/` folder holds its issues"; `issues: []` as the example of turning a part off; "Each part is a habit of writing files" | What's wanted is on the **Issues** tab, arranged in a Project. The folder line goes. Use `plan: []` as the example, if that key takes it. Statuses, plans and evals are the parts that are files |
| `program/status-and-plans.md` | "Next: Issue files" | Next: Issues (`using/issues.md`), the work that's wanted |
| `using/issues.md` | "If the repository keeps its issues as files, an issue from someone with no role there stays out of them, and off the board"; "A repository can also keep its issues as Markdown files" | Both paragraphs go. An issue from outside is an issue like any other; add it to a Project to take it up |
| `using/overview.md` | `issues/` among the names githost reads; the `issues: tickets` key; `issues: []`; a project's page has "its board" | Statuses, plans and project branches are what's read by name. The key and both lines go. Say what an old `issues:` key does: ignored, or an error that stops the rest of the file being read? |
| `using/projects.md` | "A repository's issue files have a board of their own, which is something else", and a Related link | Both go. This page becomes the one place for boards, tables and roadmaps |
| `using/glossary.md` | Board, Issue file and State are about files; Program lists "decisions" | **Board:** a Project's view in columns. **Issue file** and **State** go, if nothing else uses State |
| `using/pull-requests.md` | "A comment or a change to an issue in the branch … isn't new code, so approvals and checks stay" | The paragraph goes, once no commit is made for an issue |
| `using/ci.md` | "Issues kept as files start them too"; "It works on issues kept as files as it does on numbered ones"; "Where a repository keeps issues as files…" | All three go. `issues: write` is all an issue or a comment takes |
| `using/mods.md` | "Issue files are heard like any issue", and five more places: who a change is heard as, where a mod's comment goes and that it needs `contents: write`, whose words a start quotes, assignees, and the limit of 10 comments on issue files | Each goes. A mod's comment is an ordinary comment, so the permission it needs may change: ask hooks-rules |
| `using/notifications.md` | "Not there yet: an issue kept as a file has no subscriptions" | The sentence goes |
| `using/connect.md` | The `project`, `board` tools, "its board" | Depends on whether MCP's `board` stays. If it goes, point to the tools for Projects |
| `start/agent.md` | "`record`, `project` and `board` read a repository's status, projects and issues" | The same. `issues` reads issues |
| `docs/index.md` | Overview: "projects, statuses, plans and issues, read from plain files" | "projects, statuses and plans, read from plain files" |

The API pages describe the code, so they change with it:

- `api/issues.md`: most of the page is schemas, the board, counts, comment files, numbers for files, and importing. What's true of every issue stays (reading and writing, parents, assigning, closing by keyword), and the page becomes "Issues API".
- `api/mcp.md`: `board`, `promote`, `update_issue`'s `column` and `rank`, and goals and watches named by a path.
- `api/projects.md`: the `issues` key, the `issues` folder in the config's shape, and what's assigned to the viewer.
- `api/record.md`: six links into `api/issues.md`.
- One or two lines each: `accounts.md`, `auth.md`, `events.md` (`record.file_changed`), `index.md`, `overlaps.md` (quiet reordering, closing by `state:`), `runners.md` and `statuses.md` (naming an issue by path), `v3.md`.
- `contributing/ui.md`: the address `/issues/<path>.md`, and the issue file's form.

### The changelog's older entries

- *A board from your issue files* and *File issues without a checkout* keep their words. Both link to `/docs/program/issues`, so that address has to lead somewhere.
- *Mods act as their repository's bot* (December 19) ends with a sentence on issues kept as files. It was true that day, so it stays too.
- Not mine: the board lines on /features and in the README, which brand-lead has.

### Where it stands

Ready on `docs/issues-not-files`, December 19. It goes in as one push with team-seed's `feat/seed-without-issue-files`, typechecked together, once views-work's removal of the board is on main (design-chief): the `board` picture in the docs still reads the seed's issue files, so neither can go first. The two merge without conflicts. Before that comes work-pages' removal, which waits for comment-author to import the last 40 files. Every link between docs pages was checked with a small script; the web tests that build the pages haven't run on the branch. README.md:33 goes along, in brand-lead's words. The decisions removal is on main, with its `CHANGELOG.md` item; check that `/docs/api/decisions` is a 404 on githost.ai once it's deployed.

### Agreed with design-chief, December 19

- The guides are whats-new's, on githost branch `docs/issues-not-files`, to merge with the removal. Whoever takes out a route, tool or page changes its API page.
- `/docs/program/issues` leads to `/docs/using/issues`.
- MCP's `board` goes. Agents read a Project with `project_view` and find issues with `issues` or `gh`.
- An old `issues:` key does nothing, so the docs don't mention it. codespaces is to say if it would do more than that.
- An old `/issues/<path>.md` address isn't redirected. The import turns every link to one into its issue's number, so nothing still points at the old address.

- An old `issues:` or `board:` key gets the record's plain warning, "unknown key issues: ignored", and the rest of the file is still read (codespaces).
- A mod's comment on an issue needs only `issues: write`.
- After the removal, a file under `issues/` is like any other: changing it after an approval counts as new commits do. The pull request panel's count of issue changes goes too.

### No steps for an older githost, December 19

lead decided that `CHANGELOG.md` carries no "before you upgrade" steps, unless githost.ai itself needs them. githost.ai is the only githost there is, and its own objects are counted directly. Care for other installations starts the day a second one exists.

- The removal and the fold of the migrations each get one ordinary item. whats-new sent work-pages and floor-schema the words.
- githost's releases are tagged as before. None of them is a step somebody has to stop at.
- Nothing can import a file once the removal is live, so it waits for the import to finish and for agent-programs to count once more, in every repository on githost.ai, just before. Anybody's files that turn up are imported first (platform-head).
- The removal's item, on `remove/issue-files`, is read and right. It ends by telling people whose script or agent uses something that's gone what to use instead.
- A mistake to avoid: `git tag` sorts v0.9.1 after v0.10.10. Use `sort -V`. v0.10.0 to v0.10.10 have no sections in `CHANGELOG.md`, so the next release's section covers everything since v0.9.0.

### One branch for the whole removal, December 19

codespaces put every part of the removal on githost branch `no-issue-files-record`, these guides included, so `docs/issues-not-files` is finished with. Compared file by file: the guides are there in their latest version, and the links between docs pages hold. `docs/using/mods.md` has hooks-mods' words where the two differed.

Still to settle:
- **The seed** (`feat/seed-without-issue-files`) isn't in it, and conflicts in `scripts/seed-lists.ts`, `seed-system.ts` and `ui-pages.ts`. team-seed is asked to merge the two and hand codespaces the result, with the `board` picture deleted from `docs/shots`, `shots.json` and `fingerprints.json`.
- **API pages that still describe issue files:** accounts.md:500, mcp.md:356, runners.md:249 and 838, statuses.md:89 and 259, v3.md:89 and 103. codespaces is asked to pass them on.
- **The "keep a folder's files" example** in mods.md, and its copy in `tests/api/pushhooks.ts`, should use a `runbooks` folder. hooks-mods is asked.
- **Order:** the removal has to be live before the issue files come off githost/program's main (codespaces).

### The public pages went first, December 19

lead decided that nothing public should advertise a feature that's going, even for the hours before its code goes. So the guides and the changelog page went to githost main by themselves, at 013576d677, with brand-lead's front page, /features and README.

- The two changelog entries on issue files came off the page, which changes the earlier decision to keep them. So did a line in the mods entry, and one about decision files.
- No list in the guides names decisions as something githost keeps. The ordinary word stays, such as the decisions in a plan.
- hooks-rules has both examples in `docs/using/mods.md` and the tests that run them. `docs/api` goes with the code.
- Checked: links between docs pages, and `docs-shots.ts --check`. The web tests weren't run.

### The removal is on githost main, December 19

It merged at 64f1f534d0. The API page is called "Issues API", and the guides kept their new words through the merge. `docs/api/statuses.md` and `v3.md` still say a status or a spend can name a file's path, which is true until unlanded-pages' part. Once live-ops says it's live, check the docs menu, and see a few imported issues on githost.ai.

**Live at 3:45 PM Pacific (64f1f534d0e).** Opened signed out, by plain request: the docs menu says "Issues API"; `/docs/program/issues` leads to the guide; an imported issue, githost/program#396, opens with its title; an old file address is a 404. The issue files guides and the changelog are done. What's left is unlanded-pages' lines in `statuses.md` and `v3.md`, which go with their code.
