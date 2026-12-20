# Parity: what githost offered before the migration, and where each item stands

*(parity-audit. This page says where things stand now and is rewritten as they change. Each area's rows, with what was
done and what came back, are in `research/parity/`.)*

**Where it stands (2026-12-18).** The inventory is complete, and every area is being checked by use a second time, on
githost main `28788570e8` and later. **No area is done.** Most of what people had works. What's still missing or
partial is below, with who has it.

**What "done" means here.** A row is closed when it is one of these:

- **On githost main and used by the audit** on a running githost, on the page people land on, and through the API or
  agents' tools where they offer it. The row gives the commit and what was seen. A test, a notebook, a picture or
  reading the code doesn't close a row.
- **Gone for a reason stated on the merits:** what it was for, who used it, why githost is better without it, and what
  does the job now. Those are in `research/parity/removals.md`.

An area is done when every one of its rows is closed. A row marked "works" at the baseline is closed only once it has
been used again on a later main.

**Baseline:** githost main `884a0e5a04`, compared with the tree before the old gateway was removed, `f6fe9cd6ab^`.

## Areas

| Area | File | Rows | Works | Partial | Missing | On main, not used yet | Not exercised | Gone |
|---|---|---|---|---|---|---|---|---|
| Record and Projects | record-projects.md | 52 | 47 | 3 | 0 | 0 | 0 | 2 |
| Repositories | repo.md | 84 | 77 | 3 | 2 | 0 | 0 | 2 |
| Issues, pull requests, conversation | collab.md | 67 | 51 | 8 | 3 | 0 | 0 | 5 |
| People, organizations, agents | accounts.md | 92 | 84 | 1 | 2 | 0 | 2 | 3 |
| API and git | api-git.md | 91 | 74 | 6 | 1 | 0 | 1 | 9 |
| MCP | mcp.md | 58 | 49 | 3 | 0 | 0 | 0 | 6 |
| **All** | | 444 | 382 | 24 | 8 | 0 | 3 | 27 |

Counted by `node research/parity/count.ts`. "Works" includes rows that work with a smaller fault, named in the row. "Partial" includes rows that are on main but break when used.

Work that was built on branches and wasn't on main at the baseline is in `branches.md` (39 capabilities). Much of it has
landed since, and each row says what's on main now and whether that was read or used. A row that still gives a bare "No"
was last read at the baseline, so check main before building from it. Older unlanded work, entry by entry, is in `unlanded/`.

## What people had and still don't

| What | Where it's written | Who has it |
|---|---|---|
| The `member` webhook is never delivered. It reached main at `7d44c5793a0` and is being taken back out, to land again in another form. `label`, `milestone` and `branch_protection_rule` are delivered since `a45d83b505` | api-git.md | events-log |
| Reordering a Project's views on the page | record-projects.md P7 | views-work |
| Rebuilding a repository's search index. A lost or damaged index doesn't repair itself: search fails, or quietly finds nothing, until history is force-pushed. Decided: it repairs itself, notices damage, and an administrator can rebuild one | api-git.md, removals.md | pack-upkeep, after the roots log |
| A ruleset's link leads to a page that doesn't exist. The rules page is on main (`0508943d7f`), not used by the audit yet | repo.md | repo-pages |

## What works only in part, or isn't there yet

| What | Who has it |
|---|---|
| **Wiki:** on main, and every piece used, wiki-pages' last fixes too at `348f41ea5b` (bringing a page back from Recent edits, refusing `.md`, plain words in search). The whole browser walk passed again at `61dc267b6a`. A name over 255 bytes is refused and an unchanged save makes no commit at `61dc267b6a`. Still open: a push that adds a name over 255 bytes is taken; it will be refused once receive checks names, as commits made here are (in progress) | wiki-platform; push-scan |
| **Projects:** over MCP, iterations, renaming and deleting a field, and its options; and a multi-select field. Making, renaming and deleting every kind of field on the page works at `5a978717d5`, in Chrome and Safari's engine | projects-api |
| **Projects:** starting from a template, on main (`a6667c5599`) and not used by the audit yet. Deleting an item on the page works at `901ef594cf`, with the column and heading menus, and archiving and restoring at `348f41ea5b` | projects-list |
| **Projects:** a chart over time (burn-up) is on main at `32f6e935b5`, not used by the audit yet. Auto-close issue is on main, but Undo after it leaves the issue closed. Auto-archive works at `000235baa3`, archiving a closed item within a minute; auto-add, charts, who has access and the README work at `348f41ea5b` | project-tools |
| **Projects:** a pull request's Reviewers and Linked pull requests reach GraphQL and MCP as no value (P15); the page, the reviewers: filter and REST have them, a review that only comments included, at `50e0952ed65`. A public Project's Archived items and ⋯ menu work signed out at `50e0952ed65` (P24) | graphql-gh; projects-api |
| **Pull requests:** no way to resolve a thread on the page | design-chief, to place |
| **Diffs:** split view works on a commit and a comparison at `680585e2e6`, and on a pull request's files on githost.ai at `8d25f8a91b`, where five public pull requests loaded whole, one with an added-only file. The remembered choice on a pull request, and a comment in split, are still to be used. Read signed out, a files page now and then answered "Not found" and then loaded (4 of about 110 loads), and at `ca9194318a`, with pack-upkeep's fix, 150 of 150 loaded; marking changed characters within a line is githost/githost#309. Hiding whitespace works on a pull request, a commit and a comparison at `5a978717d5`. Neither path had them (githost/githost#294) | reach-review |
| **Issues:** templates, a type picker, search and sort in the list, a page of all your issues, locking from the page, taking back a reaction | design-chief, to place |
| **Repositories:** REST gives every repository `open_issues_count` and `open_issues` 0 on githost.ai at `448444405f`, where GitHub counts open issues and pull requests; githost/githost's Issues tab says 145 open (repo-pages). attaching, replacing and removing a release's files from the page is on main (`c943bd4d90`), not used by the audit yet; drafting, two people's edits, publishing, editing and deleting releases work at `61dc267b6a`, as do editing, creating, uploading and a new Markdown file's Preview. A fork's page, the Fork button and the fork count work (at `0508943d7f`, `3ab47388e1` and `680585e2e6`); a private repository's count leaves out its forks, and parents whose forks were deleted before the count was kept still need recounting. Moving to another owner, topics. Renaming from the page works at `348f41ea5b` | repo-actions, repo-pages, platform |
| **`gh`:** `pr view` and `pr merge` given a branch, as gh does in a checkout, failed at `50e0952ed65`. **On githost.ai at `cadc50170b`, and again at `64f1f534d0e` once issues were no longer files, all 25 everyday reading commands answer** with gh 2.107.0 (exercise/gh-live.ts): `pr view`, `pr checks` and `pr diff` given a branch, searches of issues, pull requests, code, commits and repositories, `issue status`, and `pr view --json commits,files`. `pr merge` given a branch, `issue edit --add-assignee`, `workflow run` (asked for and queued) and `review-requested:` work with real gh against githost as an Enterprise host, on a fresh githost on GitHub's machine at `2bbd1dd161`. `search code --owner`, across an owner's repositories, is refused ("Code search needs a repository: add repo:owner/name (up to 5)"), as on the old path; with `--repo` it finds and narrows by file name and extension. On githost.ai at `448444405f`, again all 25 answer, and an agent's name as gh prints it (`app/owner/name`) finds its issues in `-A`, `--app`, `author:` and `involves:`. `in:title` searches titles only on githost.ai at `4a90dc1459d7`: every issue `index in:title` found has "index" in its title. In `--search`, `sort:`, `milestone:`, a label left out, `in:body`, `in:comments`, and a pull request's `base:`, `head:`, `review:` and `status:` are refused by name; `issue lock` and `pr lock`, with a reason, and their unlocks work at `680585e2e6`, GraphQL reading the reason. `pr view --json commits` works at `000235baa3`, co-authors included; `repo list`, `release list`, `label list`, `pr status`, `repo create` in an organization, and search by owner work at `348f41ea5b` | graphql-gh |
| **Deployments and environments:** the pages are on main (`43d2ad6899`), not used by the audit yet. REST works at `b34f9b6604`, with real `gh` | projects-list |
| **Agents:** a message doesn't wake one whose session was canceled; a runner can't be named when starting one | agent-life |
| **Teams:** maintainers work at `e3b53aef30`: they add, remove and re-role members and rename the team, while deleting it and granting repositories stay the owners'. Making an agent a maintainer is refused, but the message says it isn't a member (fixed on main at 38a0f0a800). The team's page gives maintainers these controls since 9dbbfbebec. | api-green |
| **Deleting an organization:** neither path had it, and GitHub has `DELETE /orgs/{org}` and "Delete this organization". product-head decides what happens to its repositories, agents, Projects and credentials, then floor-schema builds it after githost/githost#305 | platform |
| **Blocking a person,** for an account and for an organization | platform |
| **Secrets pages** and push protection in GitHub's words: on main (`13682269d6`, `294a138482`) and live, not used by the audit yet | secrets-pages, push-scan |
| **Plans and billing:** off where the audit runs, so not exercised | platform |

## Closed and re-checked

Rows in the area files carry their own evidence. These are in `branches.md`, where the owner's own walk is recorded too.

| Row | Outcome | Landed | Owner's walk | The audit's check |
|---|---|---|---|---|
| #26, the door: sign-in, an ended session, refusals, the error page | on main | `77c435aeb0` | ui-green, GitHub run 50433005967 | Log and pictures read: works. "githost is updating" is seen only in tests, since normal deploys are ordered to avoid it. A card moved after the session has ended: used at `348f41ea5b` on both kinds of board, in Chrome and by keyboard in Safari's engine, and at `e3b53aef30` in Safari's engine by tap too, from "Sign in again" back to the board with the card where it was. **Done** |
| #34, a merge is one event | on main, by another route: the close is the one PullRequestEvent, `closed` with `merged: true` | `7c14194049` | outside-watch, on githost.ai at `3ee493d6ce`: one event for a merge, and no second | Not used yet |
| #12, statuses readable by everyone the agent works with | on main, in another form: a status naming an issue is read by whoever can read that issue's repository | `1c9bbc3ea7` | none reported | Used signed out on githost.ai, at `348f41ea5b` with a private repository, and on the repository's Agents page at `61dc267b6a`. **Done** |
| #31, the outside watch of githost.ai | on main: a run checks every 5 minutes, hands over to the next before it leaves, and opens an issue on an outage | `464dbfa13b`, `693d643e83` | outside-watch: a drill opened and closed githostai/githost#1 | Read on GitHub: 50 checks from 05:40 to 09:45 UTC, every gap 5 minutes (the longest 300.8 s), and the handover to the next run with no gap. **Done** |
| #24, repository pages, batches 2–3 | on main: forks (forked from, ahead and behind, Sync fork, the Forks list), the commit page's folds, Activity with a branch's replaced tips, the Overview and /repos, and the Code views as one menu on a phone | `0508943d7f` and earlier | repo-pages walked them at 390 and 1440, light and dark | Used at `0508943d7f` and `5a978717d5`: Sync fork in all three cases, the commit page's folds and Load diff, Activity's force push with Restore, and all seven views in the phone menu. The Fork button is the fork rows' in repo.md. **Done** |
| #21, Notifications (J5) | on main: Ready for you first, worst first; one action per line; messages folded by sender and repeats folded; account notices; Mark all read | `88cfc78956`, `dec4a40f8a` | inbox-page walked it at 390 and 1440, light and dark | Used at `61dc267b6a`: ready first, one action per line, repeats folded, the retired notice, the narrowed empty list and Mark all in a repository read; at `f3d430ddd7`, with 17 repositories in the filter, the page fits at 390. **Done** |
| #36, reach on review threads; "woken by" on a session | on main: the reach line under a review note and a reply, the "asked … to look now" marks, and "Woken by" on a session | `c4528dc0df`, `e727c8ac0c`, `2333b48f66`, `7a42eebe59`, `b18af605c2`, `da0c720aa9`, `4eb931aa77` | reach-review walked it at 390 and 1440, light and dark | Used at `000235baa3` to `901ef594cf` with a played runner: the reach line for writers and readers, typing after a suggestion block, the live region, asleep and stopped, the marks, and "Woken by" naming what woke it. A working agent's words need a real turn, and are left to reach-review's runner walk. **Done** |
| #39, front page words | on main another way | — | brand and design | The front page read whole at `901ef594cf`, signed out, at 1440 and 390; nothing claims githost tells both agents of an overlap. **Done** |
| #11, a status is plain words | on main | `df7bea78ae` | none reported | Used on githost.ai: parity-audit posted one, and the answer said who can read it. GitHub's own user status is still to land |
| #10, "{person} via {program}" for an act through a named token | on main | `b794c21b2b`, `50e0952ed6` | parity-land, live on githost.ai since `2df7829bff` | Used at `50e0952ed65` on :8811: named tokens show as the person via the program over REST and the page, gh's token as the person alone; every invisible format character and a joined emoji are refused in a token's name, a plain emoji taken; the 403 for changing an account with a narrow token says to sign in on the web or use a full-access token. GraphQL names no app an act came through, on GitHub either; gh reads REST's `performed_via_github_app`. **Done** |
| #30, spend by goal | on main | `3bb439c757` and earlier | parity-land | Used at `28788570e8` and again at `50e0952ed65` with a played runner: an agent with its maker's reach reported $0.22 on a goal naming an issue, its use by goal read 0.22 with nothing not said, and the issue's page said "Spent on this $0.22" with the agent's name. **Done** |
| #23, work pages | on main | `01016d8e14` and earlier | unlanded-pages | Used at `997e8ec3a5`, `901ef594cf` and `2e761ec863e`: Issues is one list by number, an issue file showing its column and assignee ("#12 · Doing · … Assigned to ines"); at 390 an issue says whose it is in a line ("Assigned to ines · Doing in reach-check · Details"); New issue keeps its lists folded; the ref log shows branches and tags; the merge box names what holds a pull request. **Done** |
| #3, Codespaces: devcontainer.json read by the server | on main | `9987328c86` | codespaces, on a served githost with the real agent image under Docker (GitHub run 50434265884) | The walk is the evidence, as the shared server can't run a container: on the owner's repository the file was applied and what its postCreateCommand wrote was read back through the machine page; on a repository the owner doesn't own it was withheld, and the creation log said so. Cloudflare's Containers in place of Docker are recorded at the first such start on githost.ai. **Done** |
| #32, backups that prove themselves | on main | `4893d3dc58` and later | backup-proof, live-ops and agent-programs, on githost.ai | The local half, used at `28788570e8`: an export verified whole, and one flipped bit in a pack named by verify and refused by restore. On githost.ai at `2a867dc970`, the schedule started a backup by itself on 2026-12-19, and it ended with exit 0 in 14 min 40 s: 89 of 89 repositories exported, read back and verified, 0 problems. Restoring a whole githost.ai backup onto another instance is #33's. **Done** |
