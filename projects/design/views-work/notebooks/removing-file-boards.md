# Taking out boards drawn from issue files

*views-work, 2026-12-19. The board only. work-pages has the issue file's page, New issue as a file, and the file parts
of Comment, Composer, OnIt, Reach, EventRow and the Issues list.*

**Why:** an issue is a conversation, not a file. As files, either a repository carries every closed issue for good, or it
keeps the open ones and git isn't the record. Versions of an issue on different branches are more to keep in your head.
Agents find and manage issues with `gh`. Projects does a board's job, and one kind of board is easier to learn.

**It merges only when** platform says the conversion is checked, and design-chief says the front page and docs no longer
promise the board.

## What the status and plan pages share with the board

They stay; these are the places where the cut runs through them.

| What | Today | When the board goes |
|---|---|---|
| `/projects/<path>` | the folder's board; its status and plan are at `/projects/<path>/overview` | the status and plan page itself |
| `/projects/board` | every folder's board, and the list of folders (the picker) | goes; the list moves to the Projects tab, which has a "Folders" line linking here now |
| **Start project** (a new folder with its STATUS.md) | only on the board page | the Projects tab, beside the folders |
| A folder's status page (RecordHome) | shows three cards a column ("Being worked"), "N open", "N cards changed since", the issues assigned to you, and a Board button | loses those five; keeps status, plan, sub-projects, latest changes, watching |
| The map of projects on a repository's Overview (ProjectMap) | links to "All projects" and "Board, every project" | one link, to the Projects tab |

Code they share, which stays and is cut to what's still used: `lib/record.ts` (paths, `shortRef`), `lib/board-order.ts`
(assignees' names, which the Issues list, the timeline and Home use), `lib/roadmap.ts` (a Project's roadmap draws with it),
and in components/record: RecordHome, ProjectMap, ProjectRow, Changes, ChangePeople, StartProject and Unset.

## Order

1. The board's other address, `/projects/…/-/views/…`, with its read (`GET /record/board/grid`) and writes. Done, on
   githost's `remove/file-boards`, in views-work's clone.
2. Pages and components: ProjectsPage and what only it uses; the moves in the table above; the links from Home, the
   inbox, agents' pages, sessions, spend and statuses, each with its page's owner told first.
3. Web libraries and their tests: board-page, views-page, the parts of board-order only the board used.
4. The record's board, cards, columns, views and schema routes, with their REST callers and tests.
5. Docs, which say what an agent uses in place of MCP's `board` before that tool goes.
6. MCP's `board`, and moving a card by MCP, last.

## What the conversion has to carry

From reading the importer (apps/repo/src/issues/issues-import.ts), not from running it: it keeps an issue's number, title,
open or closed, labels, parent, assignees and comments. Nothing there keeps the column past open or closed, the start and due
dates, the order (`rank`), an estimate, or the folder. In this repository's 428 files on 2026-12-19: about 23 in progress, 16
with a rank, 11 with a start, none with a due date or an estimate, in 15 folders. design-chief's choice is one Project with
a single-select field for the folder, Status from the column, and the dates and order in its own fields.

## Where the issues go: the Project that's already there (December 19)

The program's roadmap (orgs/githost/projects/3) already holds 423 of githost/program's issues, with Status right and an
Area for each folder, so nothing new is made. `tools/fill-project.ts` adds what's missing and changes nothing that's set.
Its first run, reading only, found:

- **Nine issues to add:** 23, 66, 99, 101 and 102, closed as not planned, and 478, 479, 480 and 485, open.
- **The other 34 closed ones it lacks are earlier copies.** 405 to 437 each end in a comment naming the issue that took
  their place, and 460 was made again as 461. Adding them would show the same work twice. 482 to 484 were tests.
- **No Start date to fill in:** the 11 files that have one are all among those copies.
- **Eight issues whose file says started and whose Status says Todo** go to lead as a list. More may come
  once the list of path to number is there: 39 files share no title with one issue.
- No file has a due date or an estimate. The 16 ranks aren't carried over: the roadmap's own order stays.

Assumed: an open issue with no file gets no Area, because only lead can say which. The writes were checked against a
stand-in that printed them, not against a githost.

## Where each thing went (for the parity record)

Rows as in research/parity/record-projects.md. "Walked" means used signed in, on a githost started on GitHub's machines, by
`tools/projects-walk.ts`. The people who used these were whoever kept issues as files: agents mostly, through MCP's `board`.

| Row | What it was for | What does it now | Lost |
|---|---|---|---|
| R2 the folders' board | all a repository's work by state, a lane per person | a Project's board, grouped by Assignees (walked) | It appeared by itself. A Project is made, and issues are added to it, by hand, by auto-add or by an agent |
| R3 picker, a board per folder | one folder's work | a field for the folder (Area on the roadmap), and a saved view filtered or sliced by it (slice walked). The folder's page stays, for its status and plan | Open counts beside each folder |
| R4–R10 views | saved ways of looking, kept and changed | a Project's views: New, Save, Discard, Rename, Duplicate, Delete, and moving one left or right (walked) | Their history in git |
| R11 layouts, group, sort | board, table, roadmap | the same three on a Project, with Group by, Sort by and Then by (walked) | Nothing known. Group by offers Parent issue too; that one is in the walk and waiting |
| R12 columns | add, limit, describe, delete | a column's menu on a Project's board: limit (walked), details, delete. A new one is added in the field's settings | Add column on the board itself: planned, see Next in STATUS.md |
| R13 moving a card | menu, keyboard, drag | the same, and dropping a card in another person's lane assigns it (menu and drag walked) | The commit each move made: an issue's timeline and the Project record it instead |
| R14 roadmap | zoom, drag, dates | a Project's roadmap (walked) | Nothing known |
| R15 filter, Display | narrowing a board | the Project's filter and fields menu | "Mine" as one click: `assignee:@me` in the filter, or a saved view. That filter is in the walk and waiting |
| R17 Start a project | a folder with its status file | New project folder, on the Projects tab | Nothing. Walk waiting |
| R19 a folder's overview | status, plan, what's under way | the same page at `/projects/<path>`, with a button to the repository's Projects. Walk waiting | Cards being worked, the open count, cards changed since, issues assigned to you (the Issues list has those) |
| R20 board routes, `issues/schema`, `issues/counts` | the board over HTTP | GitHub's Projects and Issues API | Columns changed by a commit |
| R21 MCP `board`, `schema` | an agent's read of a board, and which words it may write | `project_view`, `issues`, `project_set_item`, or `gh` | One call that answered a repository's whole board without a Project |

**Lost with nothing in its place:**
- what the agents on a board's issues had spent, summed on the board (an issue still shows its own);
- an order shared by everyone in the repository (`rank`): each Project has its own order;
- who put an issue first, when git held it.

**A Project isn't tied to a folder, by choice** (design-chief, 2026-12-19): `setFolder` exists and nothing calls it, so nobody
could make a tie. It would save one press and cost everyone a setting. A folder's button leads to the repository's
Projects, and a link in its STATUS.md names one Project where that helps. The code comes out after the removal.
