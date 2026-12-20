# views-work: status

*Owner of a Project's views pages (`/orgs/:org/projects/:n/views/:v`, `/users/…`), under design-chief. Updated 2026-12-19, evening.*

**Goal:** the database Project page (an organization's and a person's) does everything GitHub Projects does, and then
the file-backed repository board's web side can go. Mine: the table, board and roadmap, the view menu, group, sort,
slice, sums, fields, editing cells, adding items, and the order of views. projects-list has archive, deleting items,
the lists, and column and table heading menus (githost/program#104, #105, #109); project-tools has settings,
workflows, insights and copying; projects-api has the API, the MCP tools and the item panel's text.

## On githost main

New view; the view menu (Layout, Save, Save to new view, Discard, Rename, Duplicate, Delete); Group by, Sort by,
Column by, Slice by, Field sum; showing and hiding fields; editing text, number, date, iteration and single-select
cells; adding a draft, or an issue or pull request by `owner/repo#12` or its address.

Live on githost.ai since 2026-12-18: every group can be reached (githost/program#468), no empty "No …" group and no
count of 0 (#469), a chosen start keeps the target (#443), finger-sized dates, ellipses on cut text.

On main, for the next deploy: the order of views, dragged or by Move left and Move right (#447); a Blocked icon on a
board card while its issue is open and blocked; iteration names on their own line in the roadmap's ruler; a table
shown as a roadmap stays one after a date field is added. The whole walk (79 checks) passed against main.

Also on main since (9ee9e49bab): Add item's `#` picker (a repository, then its issues by part of a title or a
number; the issue search's new `prefix=1` narrowing, sent by the picker alone); Previous on pages of groups; roadmap
titles cut with an ellipsis and never under an edge chip; Then by, a view's second sort; a parent's new title sent to
its sub-issues' items at once.

Since then: the slice panel's heading is a menu (Slice by its fields, No slice first, 5dc9205e30 and 08df18aca5);
**Add item from a repository** (30c64f5993): Add item's "Add from a repository…" opens a chooser (a repository,
a title search, Open/Closed/All, a checkbox each, up to 50), one write through projects-api's batch add; from a
column or group the items take its value; the line leaves out counts of 0. After adding, the first new item is
marked and the board's or table's own scrolling brings it into view, the page staying put so the line stays in
sight (7be07fd1f3). A table title's `#n` follows its last word when it wraps (49ec85e9f8).
The chooser then took design-chief's notes: each row's issue or pull request icon in its state's color, Open/Closed/All
as plain choices that stay with an empty list, the Repository field suggesting as you type from the `#` picker's read
(7c6438ec28, Safari baseline fix fa2b830a6d), and items already in the Project ticked, disabled and "Already added",
through projects-api's `ProjectsClient.contains` (2d7fe48de4; the page makes 6 subrequests). design-chief counts
"Add item from a repository" done; its parity row is with parity-audit. Known gap: an issue from another account's
repository isn't shown as already added (githost/githost#88); re-adding it returns the existing item.
The chooser and the `#` picker ask the repository before answering, so one the reader can't read answers as a missing
one, and the batch add's refusal is the same for both (e3b53aef30, live on githost.ai; lib/projects/readable-repo.ts).
To merge: project/platform's `land.ts --away` from the githost clone. Since 3294ec51d1 it also runs the web checks
of the pages the change reaches (from the import graph), so WEB_ONLY needn't be named by hand.

**A card dropped in another person's lane is assigned to them** (b0074630cc3): Undo, the card's menu with "No one", and
moving to a column without touching the assignee. With it, a board with lanes and a column limit fits a phone, and
column heads stay over cards and their menus (c78c6128362). All walked on GitHub. Its access test first failed on its own
setup (the organization's account row was missing) and passes since 0dc652fd22f.

**Roadmap: New iteration field…** (8ddd5bcce4): the Date fields menu opens the Project's new-field page with Iteration
chosen, and comes back to the roadmap.

## Under way

- **Taking out boards drawn from issue files** (notebooks/removing-file-boards.md): done and typechecked, inside codespaces'
  one branch for the whole removal, githost's `no-issue-files-record`. It goes to main when platform-head says the import is
  complete. What's left for me is using that branch once in a browser: the folders, a folder's page, a Project's board,
  and old addresses answering "not found".

## Decided, and why

- **A page of groups** ends at 100 groups, or before the one that would take its rows past 500. So a Project of many
  small groups fits one page, and no answer grows with the Project. It's one read whatever the number of groups. The page
  rides the address (`groups=`), and a write, a zoom or Show more keeps it; another filter or grouping starts again.
- **An empty "No …" group** is left out, unless there'd be no group at all. A select's empty options stay, as
  somewhere to add or drop an item. This is our choice: GitHub's docs and the changelog posts read don't say what it
  does, and nobody has checked a real Project there.
- **A card's Move menu** lists every value of the grouping field, since a later page's groups aren't drawn.
- **Words are GitHub's** (agreed with work-pages). A new view is "View <n>".

## Next

1. Every database Project row in my area works in parity-record's record-projects.md (P6–P16, P18, P22, P23);
   P19 and P21 are partial for others' pieces. No rows left to send.
2. **A folder's page shows the status written last** (fix/folder-status-newer, design-chief's first priority): the
   page and the Projects tab showed `project/<name>`'s copy whenever that branch existed, so all nine folders in
   githost/program showed a status from December 17. Now both show the newer of main's and the branch's, and the page
   names and links the branch when it's the branch's. codespaces read the engine part; the folders walk is checking
   it on GitHub. After the deploy, live-ops checks the nine. Edges that fall back to main's copy, written down rather
   than fixed (codespaces): a status last written in a merge commit on the branch, and a branch's own write past
   BRANCH_SCAN or MAX_COUNT.
3. A phone board opens on the first column holding a card (fix/phone-board-opens-filled), walk in line on GitHub.
4. Add column on a Project's board. It starts with choosing which existing options show.
5. What's left of `lib/board-order.ts` and `issueFilePath`.

Done: a Project is no longer tied to a folder (githost main 2e7b05564f3, access-set's yes). projects-api drops the
stored `folder` column and `folder_projects` table once it's deployed.

## Tools

- `tools/projects-walk.ts`: the signed-in walk, in sections (roadmap, onedate, touch, table, board, people, mine, messy, blocked,
  pick, addrepo, order, groups, folders, reader). It runs at `tests/system/projects-walk.ts` in a githost checkout, on GitHub's machines with
  `away.ts --ref`. githost allows 80 writes a minute, so it waits that out when it makes its items. The table
  section needs roadmap first (it makes the date fields). Once, the second row's Estimate wasn't kept under load on
  GitHub's machines and passed on a second run: if it comes back, look for a slow save replacing a row being typed in.
- `tools/pictures.ts <log> <folder>` takes the walk's pictures out of its log.
