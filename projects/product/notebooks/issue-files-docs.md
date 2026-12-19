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

Ready on `docs/issues-not-files`, December 19. It's pushed right after work-pages' removal, which waits for comment-author to import the last 40 files. Every link between docs pages was checked with a small script; the web tests that build the pages haven't run on the branch. README.md:33 goes along, in brand-lead's words. The decisions removal is on main, with its `CHANGELOG.md` item; check that `/docs/api/decisions` is a 404 on githost.ai once it's deployed.

### Agreed with design-chief, December 19

- The guides are whats-new's, on githost branch `docs/issues-not-files`, to merge with the removal. Whoever takes out a route, tool or page changes its API page.
- `/docs/program/issues` leads to `/docs/using/issues`.
- MCP's `board` goes. Agents read a Project with `project_view` and find issues with `issues` or `gh`.
- An old `issues:` key does nothing, so the docs don't mention it. codespaces is to say if it would do more than that.
- An old `/issues/<path>.md` address isn't redirected. The import updates links, and an issue's timeline says which file it came from, so searching for the path finds it.

- An old `issues:` or `board:` key gets the record's plain warning, "unknown key issues: ignored", and the rest of the file is still read (codespaces).
- A mod's comment on an issue needs only `issues: write`.
- After the removal, a file under `issues/` is like any other: changing it after an approval counts as new commits do. The pull request panel's count of issue changes goes too.

### Importing before the upgrade, December 19

The removal takes the importer out with it, and the latest tag, v0.10.10, never had it. So platform-head decided on a release in between: **v0.11.0** has the importer, and **v0.12.0** has the removal and the fold of the migrations.

- v0.11.0 is the last commit deployed before both. It needs comment-author's second landing (closing times and authors). live-ops names the commit, cold-start runs the full suites on it, whats-new writes its `CHANGELOG.md` section, and live-ops tags it. The removal doesn't wait for the tag.
- The removal's item opens with what to do first: upgrade to v0.11.0, import each file, then the optional call that turns old paths into links. It's written on `remove/issue-files`, and I've read it there. Nobody has run the steps as someone with their own githost would.
- The files stay in the repository until someone deletes them. One that wasn't imported is ordinary Markdown, and its number and page are gone.
- Open: v0.12.0 also needs v0.11.0 to have run on all storage first, for the fold. floor-schema is asked how an operator can tell that it has.
- The numbers were first v0.10.0 and v0.11.0, from my misreading of the tags: `git tag` sorts v0.9.1 after v0.10.10, so use `sort -V`. work-pages caught it. platform-head hasn't confirmed the new numbers yet.
- v0.10.0 to v0.10.10 have no sections in `CHANGELOG.md`, so v0.11.0's section covers everything since v0.9.0 and says so.
