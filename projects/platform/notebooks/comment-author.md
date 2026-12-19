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

## Issue files become ordinary issues (architect's MECHANISMS.md §4)

An issue is a conversation, so it lives in githost and no longer as a file. The import is
`POST /repos/:o/:r/issues/import {path}` (apps/repo/src/issues/issues-import.ts), one file a call; the
driver is projects/product/tools/issues-import-run.ts.

**What was there when I started (2026-12-19).** githost.ai had imported 388 of githost/program's
files on December 17, under the files' own numbers. Main had 428: 40 not imported, 26 changed since,
and 43 comment files added since. 73 issues were closed while their files still said todo, so **the
issue is newer than its file**, and only what changed in a file since its import comes in.

**All 429 are in (2026-12-19).** 41 were left, not 40: #485 was opened on githost.ai that morning, so
its file was on githost.ai's main and not on the program server's. Build such a list from the place
people write to. One file went first (#425) and parity-record compared everything with a snapshot
taken before; then the rest. Every number was kept, nobody was notified, and nothing else moved.
The other repositories with issue files are trials and copies, and weren't imported.
Which file became which issue: projects/product/tools/issue-numbers.tsv.

**A later call only adds.** Calling the import again on an imported file brings in what the issue
lacks. The first design walked the issue's body on to the file's text and compared the front matter
then with now. It was dropped: people have edited these issues since, so the issue is the one that
counts, and a rewrite of the file is answered as a conflict and never brought in. What it adds:
- Comment files added since, text added to the file (as its writer's comment), and each later change
  to the front matter, as its commit's event.
- Where the record had no history for the file, the closing, labels and assignments from before the
  import, from the file's text at each commit. 191 issues had closed the moment they opened.
- The author and time of a comment the import found no commit for.

**What went wrong in that, each found by reading or by a test:**
- *The same comment twice.* A comment file with no commit never counted as had, so each call added it
  again. Now it's answered, never added.
- *A name on the wrong words.* Texts were matched by the share of the shorter one's words, so "Done."
  matched nearly anything. Now it's the longer one's words, at least half, and each has to be the
  other's clear best. A file with no commit is still weighed, or its comment goes to a look-alike.
- *An overruled change coming back as an event.* The first call moves the mark of how far it has read,
  so the next took that change for the past. Where the import stood is now a row of its own
  (`past/<number>` among the credits), and the past is read once.
- *A removed file read as an emptied one,* which would reopen closed issues. Those commits are skipped.
- *A neighbor's link pointing at the issue itself.* Text that was in the issue's file and became a
  comment was read as if it stood in the comment folder.

**The order for taking the files out:** the code that reads issue files has to be gone from githost.ai
first. While it's live, a push that deletes the files deletes their index rows, and the later calls
and the links read those.

**Whose words they are.** What one of the owner's agents wrote is that agent's, whoever of the
owner's side pushed it: the owner, a person who owns the organization, or another of its agents. A
commit counts as the agent's by its noreply address (id and login both), or by its name at
agents.invalid. Anyone else's push credits nobody. access-set found the way around that: a rebase
merge records the new commit under whoever merged and keeps the author line, so each commit is
followed back to the push that brought the original. One githost never saw pushed (a fork's) has none.

**Search had only the imported issues someone had touched since** (320 issues in githost/program),
because the import announces nothing and the owner's index follows announcements. The import now sends
the index its entry without telling anyone. The entry has the file's old path, so that finds it too.

**Still to do:** the later call for the 388 and then the links, each on a private copy first; and the
commit that takes the files off main (projects/product/tools/issue-files-out.ts).

Assumed, to be checked on the copy: the commits the earlier import stood at can still be read, and
the event for each assignment names who made it.
