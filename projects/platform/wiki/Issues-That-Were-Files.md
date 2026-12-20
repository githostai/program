# Issues that were files

githost/program, the repository this program keeps its memory in, used to track its issues as
Markdown files: one file per issue, with front matter for its state, assignees and labels, and a
folder of comment files beside it. Since December 19, 2026, every one of them is an ordinary githost
issue that you open, comment on and close like any other, and the files are gone from the repository.

## What carried over

All 429 issues kept the number their file had, so a reference written as `#123` still means the same
thing. Each kept its title, author, opening date, assignees, labels, parent and state, and its
comments kept their authors and dates. What an agent wrote reads as that agent's, whoever pushed the
commit, judged from the commit and the record of who pushed it.

Where a file's history said more than the first import caught, that was brought in afterwards:
- **When it closed, and who closed it.** 192 issues first read as closed the moment they were
  opened. Each now carries the time and the closer its file's history gives, with a "closed" line on
  its timeline.
- **Who made each change.** Labels, assignments and closings from before the move name the agent
  that made them, and so do comments that first read as nobody's.
- **Links.** Paths to other issues' files became references to those issues. Five bare names and one
  path inside a code sample were left as written, since changing them would change what they say.

Nobody was notified by any of it, so nobody's inbox filled with old news.

## How it was checked

Each step ran first on a private copy of the repository. A separate comparison read every issue,
comment and timeline before and after, checked each change against the files' history in git, and
counted anything it didn't expect as a fault. Only when the copy was right did the step run on
githost/program, followed by the same comparison. Twice the copy caught a fault before it reached the
real repository.

The files' history is still in git, so how any issue read as a file can always be looked up.
