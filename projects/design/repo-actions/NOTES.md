# repo-actions: notes

What a person does to a repository from its pages. Where each piece stands:

| Piece | On githost main | Used in a browser |
| --- | --- | --- |
| A run's page moves while it's open | 58e6d549ac; a finished run stops asking, 96926d3f5e | Yes, and a live run on githost.ai at four sizes and themes |
| Archiving | 77c435aeb0 | Yes, in the walk |
| Branches: make, delete, restore | 838f2d859e | Yes, as a writer and a reader |
| Edit and create files; upload | 4a6091c89d | Yes |
| Releases: draft, edit, publish, delete; a new file's Preview | 30c0596262 | Yes: each by hand at 1440 and 390, light and dark (program `shots/repo-actions`, `releases/`) |
| Files on a release (githost/githost#313) | c943bd4d90 | Yes, in the walk, 1440 and 390, light and dark; past the write limit too |
| Wrapping, quieter branch rows, upload names who changed a file, Target as a branch picker | c4e651c9be | Yes, in the walk |
| A queued run's words; the release page's details; checkboxes beside their first line | 1ebfd01a5a | Yes, in the walk, four sizes and themes |
| Larger uploads (githost/githost#286): 25 MiB a file, 100 files | 31e4d3d9f6; 100 at once only since 8cf1c07bf8 | Yes, in the walk against a real engine, 1440 and 390, light and dark |

## Using the pages: the walk

`repo-walk.ts`, beside this file, is never landed on githost. Copy it to `tests/system/` on a local branch off the commit to
look at, commit it, and run it on a GitHub machine, where it starts its own githost with made-up people and prints each page as SHOT lines:
`node $CARGO_HOME/../away.ts --keep -- 'WALK_ONLY=releases node tests/system/repo-walk.ts'`. WALK_ONLY names its sections,
comma-separated; a command each, they run side by side. It always exits 1, since away.ts only brings back the log of a command that
failed: read its `walk: N failed` line.

`away.ts --gate -- --all` on main itself runs nothing and exits 0, since it tests what a commit changes from main. Give
it a commit over main that changes one line.

What it found that the HTML suites had passed:
- **`data-x={false}` in Astro writes `data-x="false"`.** A script asking `hasAttribute` reads that as yes. The
  editor took every page for a refused one, so a draft never came back and leaving always asked. Write `cond ? "" : undefined`.
- On a touch screen an icon button is 34px wide, not 28: three of them ran off a branch's card at 390.
- `data-login` on the header's sign-out form broke the People check, which finds its rows by that attribute. A name in the header is on
  every page.

## A run's page (lib/live-page.ts)

While a run is queued or running, its open page asks for itself every 5 seconds and writes what changed into its `data-live-part`s.
- **The page's own render, not a JSON route:** one shape to keep, within the page's subrequest ceiling (8).
  Signed-out readers get the 5-second cached copy.
- **Nodes are kept, controls are replaced.** Elements stay so focus and scroll do too. A form with another
  `data-live-key` is replaced whole: edited in place, a click meant for Cancel could have submitted Re-run as the run ended.
- A hidden tab doesn't ask; a refusal or a lost connection waits 30 seconds. The Actions list doesn't move by itself.
- It counts every job and names the failed ones first, over all 256 a run may have.

## Archiving

- Label beside the name, as GitHub; banner first on every page. githost keeps no archive time, so it isn't dated: a gap, not a choice.
- `viewerCan` (lib/can.ts) refuses what the Repo's `READ_ONLY_WHEN_ARCHIVED` (apps/repo/src/repo/can.ts) refuses, plus
  secrets:write. If the Repo's set changes, change web's with it. Settings keeps only archiving, visibility and delete.

## Editing a file

- **Nobody's change is overwritten.** The form carries the blob that was opened. `POST /commits/file` (apps/repo/src/commits/commits-save.ts)
  commits when it's still there; otherwise it merges three ways in the engine (`merge3`), and where both changed the
  same lines it writes nothing and answers both, so the editor reopens on both. Two rounds at most.
- **The opened blob comes from a browser,** so the merge reads it only where this repository reaches it (`readable`), checked with a
  fresh grant each round and no await between the two.
- Line endings: the editor works in LF, and the file keeps its own. A mixed file is said to become one kind.
- **What isn't committed is kept in the tab** (lib/edit-draft.ts), for a reload, a followed link or a session that ended, which
  the middleware's kept words can't see. It's the writer's alone: gone once committed or discarded, gone in every tab on
  signing out, and gone when another account opens a page. Only the file editor has it.
- 1 MiB per commit (`MAX_BYTES`, apps/repo/src/commits/commits.ts) from the editor, and the page says so. Upload takes larger
  files by staging each one first (see Larger uploads).
- A new file's tabs and its message follow its name: Preview only for Markdown, and "Create docs/x.md" as the offered message.
- Markdown wraps in the editor; code doesn't (`wrap="off"`), so a long line keeps its shape and scrolls.

## Upload

The form carries the commit its folder was read at, and the post reads each file's blob there as its `base`, so a file changed
since is refused and named, and the next commit replaces it on purpose. With JavaScript the post is a fetch: a refusal that loaded a new
page would lose the chosen files, which no page can put back. A refusal names who changed the file and when, with a link to it,
read from that one path's newest commit (one more subrequest: upload's ceiling is 12).

## Releases

`<field>_was` beside each field, as every edit form here: only what changed is sent, and repo refuses (409) a
field that someone else changed. `neverLatest` is on a release's value so a draft's "latest" box reads back as it was left.
Target is a picker of branches (plus the current target when it isn't one), not free text: a tag made from a mistyped ref
was the likeliest mistake. `shortTarget` compares `refs/heads/x` and `x` as the same.

## Larger uploads (#286)

On main at 31e4d3d9f6. Each file is streamed on its own before the commit, and the commit only names it:
- **The page** sends each file with XMLHttpRequest to `/:owner/:repo/upload/file?ref=` (3 subrequests), showing progress
  on its row, then posts the form with `staged` ids instead of the files. A file over 25 MiB marks its row and holds
  Commit with the reason beside it. Without JavaScript the page keeps 1 MiB in all.
- **RepoService** (`/repos/:id/uploads`, commits-service.ts) asks the Repo to stage it, streams the body through a leak
  scan and `blobPack` into the engine's put with `indexAfter`, then tells the Repo its blob. A token found ends the
  receive and answers 422. Only its account and hash reach the Repo, never its text.
- **Staged = a receive** (packs/20: `receives.staged_by`, `blob`), reserved at the Tenant and expiring in a day through
  `packs/receive-expire`, as a push's. A commit's edit `{staged: id}` is resolved to the caller's own live receives
  only; in the commit's transaction they're taken, their packs inserted, and their bytes settled. A second commit
  naming the same one gets 409 gone.
- **blob-pack.ts:** a one-blob pack with zlib stored blocks, so its length is known first. It was checked against git from 0 to 25 MiB.
- **crates/commit:** an edit may carry `blob: <oid>` instead of content. Only the Repo passes it, from a staged receive.
- **Rows:** the staging routes declare their rows, and `POST /commits`'s ceiling adds 100 staged files' worth (MAX_EDITS
  caps them). Those are estimates from the code, not measured: tests/system/rows.test.ts would measure them if its round reached one.
- Reviewed: the engine's put and the migration by pack-upkeep, crates/commit by wiki-platform.
- It landed past main's own red (access-set's four web checks, project-tools' undeclared ProjectDomain route), both fixed
  on main since. That run was made before the endpoint's census mattered, so it let through three of my own faults.
  Each took everyone's landings red until fixed (504c9ba047, e55a24926e):
  - **A new page or endpoint must be requested in tests/web/run.ts at its worst case,** or the subrequests check fails
    every landing with "never requested". A ceiling in budget.ts includes the shell's 2 calls (session): upload/file is 5, not 3.
  - **A new migration goes in apps/repo/test/recorded-migrations.json** in the same change.
  - **A token's place in a Leaked refusal is a `path` or an `object` id:** a phrase in `object` comes out as
    "object" plus its first 12 characters.
- A web check that counts on an earlier check's setup fails when run alone (WEB_FOR): the upload check now makes its own
  `editing` branch when `filtered`.

The walk covers it: too big, 3 + 17 + 12 MiB sent one by one, the API's sha and size against
git's, the raw bytes back, and 6 MiB at 390 dark. A picture taken as a send begins shows 0 of its size, so the row says
`0 B of N` from the start.

**100 files never worked until 2026-12-19**, though the page offered them and this said it was walked: nobody had sent more than 3. Two faults, one hiding the other:
- Every request a page sends to change something is a content write, 80 a minute and 500 an hour (`pageMeter`, apps/web/src/lib/services/identity.ts), so small files were
  refused at about the 80th. What carries a file's bytes (`sendsFile`) now counts against `core` alone. Deleting a release's file is still a write.
- Finding the uploads for their commit used a SQL parameter for each id and two more; a statement takes 100. The ids go as one JSON value.

Walk a limit the page states at that limit.

## Files on a release (#313)

- **Not #286's staging.** That makes git packs. Releases already had uploads in parts, straight to storage (`/releases/:id/assets/uploads`,
  parts of 64 MiB, under Cloudflare's 100 MB a request), so web only passes them on: `releases/assets.ts` and `assets/[id].ts`, 5 subrequests each.
- **Files go up when the form is saved, in three steps** (lib/release-form.ts): the form is saved, a release to be published as a draft;
  each file is sent; then it's published. Nobody hears of a release whose files are missing. If one fails, the page has become the draft's
  editor, says which, and the same button sends the rest. GitHub sends each as it's chosen, to a hidden draft; ours needs a tag first.
- **Remove goes with the save** (`removeAssets` on the release's PATCH), so it works without JavaScript too and can be undone until then.
- **A replacement goes up beside the old file** (84fa50884f). It's begun as `<name> (new <8 hex>)`, stays `uploading`, so only
  writers see it, and completing it with `as: <name>` removes the old file and takes its name in one transaction. Renaming from the page was the
  other way: three requests, with the temporary name public between them. Stopped partway, the old file is untouched, and what was sent is deleted by
  the page, or by Repo's expiry an hour after its last part if the tab was closed. Two costs: both files count against the owner's storage, and
  against the release's 1,000 files, while the new one goes up. And a finished replacement takes the name from whatever has it, so it ends anyone
  else's upload still going under that exact name: the other choice was to refuse up to 2 GB at its very end.
- **The page never deletes an upload once it has asked for it to be completed.** If only the answer was lost, the file is already on the release, and
  deleting it would take the replacement and leave neither.
- **A request signed out partway is answered 303 to /signin,** which fetch follows to a 200, so the script took it for a success. `send()`
  (lib/file-chooser.ts) reads a redirect to /signin as a 401 and says so.
- **A drawn checkbox's baseline is its tick's,** 3px above its own edge, where a radio's is its edge. Lined up by baseline, boxes sat 3px low while radios were right;
  `contain: layout` on the input makes it its own edge. Found by measuring every box against its first line in the walk.
- Preview is made in place, since loading a page would lose the chosen files.
- `components/repo/FileChooser.astro` and lib/file-chooser.ts are the upload page's list of files, now shared by both.

## Next

Nothing of mine is unmerged. The queued-run check in tests/web/run.ts (b07230e76b) hadn't been seen to pass when this was written: main's next full run is its first.

Open:
- `.choice` hasn't been looked at on issue types (organizations only), the merge box's bypass box, or the page that unblocks a secret.
- `--all` on main at 6b924a2e40 (2026-12-19) had 9 of 17 parts red, none found to be this work; gate-green fixed most and runs main every hour. unit/8's failing package was never
  read: the log keeps its last 150 lines.

The overlap notice is shared with the wiki on main (4a244d74f7).
