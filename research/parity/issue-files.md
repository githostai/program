# Issue files becoming ordinary issues: the comparison

Where the check stands, 2026-12-19 (times Pacific).

**Result:** githost/program's 429 issue files are ordinary issues, and the repair that followed did what it should and
nothing else. Compared at 5:10 PM against a reading taken at 4:50, with `exercise/compare-issue-files.ts` (each issue
against every version of its file in program history), `exercise/compare-issue-links.ts` (every text before and after)
and field-by-field diffs of issues, comments and timelines.

- **Closing times:** 192 issues moved to the time git gives (the 191 that said they closed the moment they opened, and
  one whose file was reopened and closed again 3½ minutes later). One issue keeps a time 12 s off its file's, because it
  was closed on githost itself. Seven really were closed when opened and keep that time, each now with its closer.
- **Closers and events:** 246 issues gained the closer git names, and 208 a "closed" event at the issue's own time.
- **Comments:** seven that had lost their author and time have them back, from the commit that added each file.
- **Links:** every path to an issue file, written from the root or beside the file, is its number. Kept as written: five
  bare file names that don't say which project's file they mean, and one path in code about the file itself.
- **Not checked from outside:** the organization's own copy of three closing times, which only an administrator reads.

**How it was made safe:** each step ran on a copy of the repository first. The copy caught two faults before
githost/program was touched: a pass that changed no closing time (its lookups depended on the files it was replacing),
and two pairs of comments by one author given each other's times. The fix matched each comment to its file by text.
`closing-times-from-git.tsv` and `links-left-on-program.tsv` are the independent lists the repair was checked against.

**What the comparison can't see:** notifications (none are expected: the repair adds no activity), and anything
private to a person's account.
