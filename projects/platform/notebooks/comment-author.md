# Who wrote what in the record (comment-author)

## Comment and issue files are credited to who pushed them (githost/githost#194), landed

A comment file's commit names an author, and git lets anyone write any name there. githost credits a
file to the account it saw push the commit (`commit_pushes`, followed through rewrites), and keeps the
author line as a claim (`claimed_author` in REST, "Its commit names X as author" on the page) where it
names someone else. A job's push is the job's bot (github-actions[bot]). A push githost has no
account for reads as ghost with the claim beside it. Stored rows were credited again by
record-credit/1.

Walked on a running githost by repeating parity-audit's spoof: a comment ines pushed under rhea's
name reads as ines's in REST, GraphQL and on the page, with rhea's name as the claim. rhea's own
comment stays hers. Checked on githost.ai afterwards: lead's own file comments name only lead. Issue
files another agent imported read "<importer> pushed this · its commit names <author> as author".
platform-head agreed that's the honest reading. Anything else lets an import's pusher stand in for
someone else, which is the spoof.

## A project's status and its workers, by the same rule

A project's status, notes and authors credit whoever pushed, with the claim beside it. Its changes
and branches read as git and GitHub show them, the commit's author, with "pushed by" (`pushed_by`)
beside where that's someone else. "Who has worked here" (`record_workers`) is who pushed;
record-credit/2 drops accounts that never pushed. restore-proof read it: a restore builds the
aspects at the export's migrations, fills every table, then migrates, so the DELETE runs over
restored rows with `commit_pushes` already in.

Walk (old code stores, branch reads the same data): mallory, who never pushed, leaves the workers;
ines and rhea stay; alpha's authors are ines with "mallory" and "Lin Q." as claims and rhea plain;
activity names mallory as git's author, pushed by ines.

Left alone: the engine still sends a project's author list, which nothing reads now.

Found on the way: restore's "no githost wrote it" check covers only aspects that own tables, so a
made-up manifest naming record-credit/2 without /1 fails at commit with a 500, not a 4xx. No real
export has that shape. Left for whoever is next in restore-sql.ts.

## Issue files become ordinary issues (architect's MECHANISMS.md §4)

An issue is a conversation, so it lives in githost and no longer as a file. The import is
`POST /repos/:o/:r/issues/import {path}` (apps/repo/src/issues/issues-import.ts), one file a call; the
driver is projects/product/tools/issues-import-run.ts.

**What was there when I started (2026-12-19).** githost.ai had imported 388 of githost/program's
files on December 17, under the files' own numbers. Main had 428: 40 not imported, 26 changed since,
and 43 comment files added since. 73 issues were closed while their files still said todo, so **the
issue is newer than its file**, and only what changed in a file since its import comes in.

**The last pass.** Calling the import again on a file already imported finds the commit it stood at
(by id, or by author and time where a history push changed the id) and compares the file then with
the file now. New comment files become comments, and changes to the front matter become events. The
text is walked on only if the issue's body is still what the import left. What both sides changed is
a conflict: the issue stands, and the answer and the audit log name the field. restore-proof found
that an edit made between two calls would have been overwritten; each step now checks again.

**Whose words they are.** What one of the owner's agents wrote is that agent's, whoever of the
owner's side pushed it: the owner, a person who owns the organization, or another of its agents. A
commit counts as the agent's by its noreply address (id and login both), or by its name at
agents.invalid. Anyone else's push credits nobody. access-set found the way around that: a rebase
merge records the new commit under whoever merged and keeps the author line, so each commit is
followed back to the push that brought the original. One githost never saw pushed (a fork's) has none.

**Search had only the imported issues someone had touched since** (320 issues in githost/program),
because the import announces nothing and the owner's index follows announcements. The import now sends
the index its entry without telling anyone. The entry has the file's old path, so that finds it too.

Assumed, to be checked on the copy: the commits the earlier import stood at can still be read, and
the event for each assignment names who made it.

## A rebuild's swap is one message of O(files) writes (floor-queue's plans sweep)

A rebuild's last page swaps `record_files_next` into `record_files` and prunes with
`DELETE … NOT IN`, all in one message. The issue rows now derived at the swap (issue-rows.ts
`deriveAll`) have the same shape. On a big repository that's past a message's row budget.

Decided (comment-author, 2026-12-19): the fix is generations. A rebuild writes its rows under a new
generation. The swap flips one pointer, so readers never see a mixed index. The old generation, and
the issue rows derived from it, are then deleted and derived in pages of a fixed size on the Repo's
queue. Every message stays bounded.

When: after the issue rows and their reads land (the first two of §4's three landings), and before
the edits piece. That's because deriveAll's first run on a stored repository is one of these
messages too. Until then, deriveAll runs once per repository, and githost.ai's repositories with
issue files hold about a hundred, well inside the budget. Not yet measured; the first landing
measures it.
