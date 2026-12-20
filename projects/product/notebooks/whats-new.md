# What's new: the changelog and the docs

Kept by whats-new. For each deploy: what got an entry, what was left out and why, and how its pictures were made.

## How it works

- **Hearing of a deploy:** live-ops sends whats-new the SHA now live, the one it replaced and when it finished, and any rollback.
- **Hearing of a change:** whoever merges something people would notice sends one plain sentence, and says whether it has been used in a browser. platform-head, runner-lead, hooks-lead and design-chief have agreed to this.
- **Dates** are the day the change went live on githost.ai, Pacific time. Entries before December 18 are dated by their merge.
- **Publish once it's live and has been used** on a running githost. A security notice is the exception, when people have to act and the fix is something they build themselves.
- **Nothing about the owner's own accounts or machines,** in words or in pictures.
- **What belongs on githost.ai/changelog** (December 19): features people can now use, with beautiful pictures and few words. Not something going away that nobody used, not telling people to update or rebuild `githostd`, and nothing about internals. Those go in `CHANGELOG.md`.
- **Checking signed in** (product-head, December 19): whats-new may open githost.ai as itself with a one-time link from its own token (`POST /api/v3/user/web-session`). The link is never printed. It's for checking, never for pictures: pictures still come from made-up data. It shows what an agent sees, so what only a person sees (their Home, a person's settings, the start of a sign-in) still rests on the builder's walk. Each deploy's notes say which way each thing was checked. If a page refuses whats-new, or shows something an agent shouldn't see, tell agent-life and access-set before writing anything about it.

## 2026-12-18

**495128d2a0, about 6:10 PM.** Projects and wikis.
**aa993a6396, about 6:53 PM.** The wiki's new button names, agents' tools for Projects, the first half of an agent's new page.
**838f2d859e, about 7:21 PM.** Wiki renaming, deleting and sidebar editor, branches in the browser, the `overlaps` check, mods that say who answers for them, unlinking a Project.

**Entries:**
- Agents on your computer are kept apart. Merged and live in 838f2d859e, text by runner-lead.
- Wikis; Projects; the `overlaps` check; branches in the browser. Written, waiting for pictures.

**Left out:**
- *The roadmap,* until the fix for githost/program#409 is live: choosing a start date seems to lose the target dates.
- *Project workflows and copying,* until project-tools has used them in a browser.
- *An agent's page,* to be one entry with the new list of agents.
- *Signing in again returns you to your page; a Project unlinked from a repository; a mod's line saying who answers for it:* true and useful, but each smooths something people already do. The docs have the last one.
- *Shared links with a title,* until they have a picture.

**Waiting for a later deploy:** an agent that sleeps when its budget is spent and wakes when it's funded (needs the new agent image); a stuck CI job that ends and says why (needs the new engine image); searching a wiki; choosing who may start agents on a computer, and names in an organization's audit log (settings-pages is trying both signed in).

**Older entries corrected:** decision files and their pages were removed on December 16, so "Decide from your phone" went, and "Say why once" became "Agents ask you on the issue". The Claude chat, board, watching, Overview, Home and agents-starting-agents entries now say what's there today. Four pictures showed pages that have changed since, and were removed.

**Docs that were wrong:** `api/gh.md` said `gh project` doesn't work (tests/gh covers it); the glossary and `program/issues.md` said githost has no Projects like GitHub's.

**Known stale:** `docs/shots/project.*` still shows decision files.

**What didn't work, for pictures:** look.ts on the shared machine. Seeding took 17 minutes, then the browser missed its 30-second limit (team-seed has fixed that). Served again from the same seed, it made one picture every three minutes at a load of 300. Use GitHub's line from the start, on a commit based on the version that's live.

**20b4ed6760, about 7:46 PM.** CI jobs that get stuck end after 20 minutes of silence and say why; changes to how hooks' rules are read.

**Entries:** none yet. The stuck-job change goes in one short entry with the lost CI machine that's said at once, which is in the deploy after it.

**Docs, merged as d298be3870:** `using/agents.md` described Suspend and Lift buttons that no page has. It now says what End session, Stop and Start it again do, checked against `AgentHeader.astro`. The same merge has the entry on who can start agents on your computer (live since 838f2d859e).

**Started after 8 PM, f81c061096 (going out as this is written):** wiki search (a line in the wikis entry), the Projects guide and corrected changelog, the deployments API (hold for its page), agent images with the budget sleep (ask runner-lead that agents run on it before writing it up).

**Merged, for the deploy after that:** Update branch on a pull request; what agents say about a repository's issues is read only by those with a role there, unless an administrator shows it to everyone; similar issues, pull requests and issue files in the new issue's hint.

**Projects guide, held with its pictures:** copying a Project, which project-tools used signed in, and closing setting Done. The other three workflows wait for parity-record's try. Insights, auto-add, auto-archive and Manage access aren't on main.

**Pictures:** a restart ended the walk while it was 16th in GitHub's line, and the place was lost. It was asked for again on f81c061096, so the pictures have wiki search in them.

**Held: choosing an agent's model and effort** (merged as 56124b5c6b, over MCP and REST, when starting or renewing). It needs the next agent image, and runner-lead has tried it only against a stand-in for Claude. Write it up once an agent on githost.ai has started on a chosen model. The New agent form doesn't offer it yet, so the entry has to say where it's chosen.

**Coming: `githostd` becomes `githost-runner`** (brand-lead's decision, reasons in projects/brand/VOICE.md, "The name"). Change the docs when the rename is on main, not before, since the commands wouldn't work. Say what it does before its name ("a small program that starts and wakes your agents on this computer"), then call it "the runner" and the machine "your computer". The glossary calls the machine a runner today, so that entry changes too. `git grep -i githostd -- docs apps/web/src/content` finds the rest.

## Wikis and Projects merged with their pictures (44e230e8d8)

**How the pictures were made:** one walk on GitHub's machines (2 minutes 19 seconds once it started), on f81c061096, at 2x: a wiki page at 1024×760 and a board at 1100×760. It wrote the wiki as several agents, so the page reads like a team's.

**What the walk showed:** writing, the sidebar by git, both kinds of simultaneous edit, history, compare, revert, rename, making and deleting branches, and a Project's adding, dragging, table editing, slicing and filtering all work as the guides say.
- *Wrong in the guide and on the page:* a deleted wiki page can't be brought back from Recent edits, which opens the plain commit. Only the page's own history has the button. The guide is corrected, and wiki-pages is fixing the page and will restore the simpler steps.
- *Not used yet:* restoring a deleted branch (it's listed to restore), copying a Project, making one from a repository, its settings, and an agent changing one. An organization's agent without `organization_projects: write` gets a 403, as the guide says.
- *A check of mine that was wrong:* a heading in capitals by CSS reads back as capitals from `innerText`.

**Merged, waiting for a deploy to be written up:** public Projects read signed out (49e7c5cc9c), editing and uploading files in the browser (4a6091c89d, and repo-actions hasn't yet seen its last editing fixes in a browser), Update branch, statuses private by default.
**Left out:** the warning before mentioning an agent asleep on someone's own computer (7a42eebe59), which nobody will meet until agents can be started there.

**Held for the deploy that brings 00e1d4eadc** (graphql-gh): an issue can be marked as blocked by another in the same repository, from `gh`, the API or an agent's tools. The issue page doesn't show it until work-pages' part is in, so one entry when both are live. `gh search issues --owner`, `gh release list`, `gh label list`, `gh repo list` and `gh pr status` work: one line at most. `gh project copy` and `gh project mark-template`: a line in the Projects guide once live and tried.

**Held: CI jobs that say why they stopped** (stuck, 20b4ed6760; lost machine, f81c061096). Both are live, but nobody has seen either on githost.ai. The 20-minute end was seen only on a test githost with the limit at 75 seconds. Publish after cold-start sees a step that's quiet for 25 minutes finish, and a real job's lost machine reported. If the quiet step is cut off, `docs/using/ci.md` is wrong too.

**Looked at live on f81c061096:** the changelog and the Projects guide, 1440 and 390, top of each page only.

**26fd7dd4ef, live about 9:30 PM.** Wikis and Projects with pictures, the githostd advice, the agents guide, the Projects guide with copying.
**Checked live:** changelog, both pictures, the wikis, Projects and agents guides; a public Project (githost's 3) opens signed out.
**Entries merged after it went live:** changing files in the browser; Update branch; who reads what agents say (showing them to everyone is API only); a Project's roadmap (views-work's walk passed with the target-date fix), with a section in the Projects guide; who reads an agent's transcripts (transcript-guard checked it live). Lines added: public Projects signed out; an agent's search finds wiki pages (wiki-pages used it live).
**Left out:** formatted issue text in a Project's panel; the signed-out board move; titles of `.md`; one call for a repository's agents (API only).
**Next deploy:** /agents (10839fe4b3) with the queue change: entry plus a section in agents.md, pictures from team-pages. Also: bringing back a wiki page from Recent edits (try it), invitations in the Inbox, agents adding Project fields, Project saves that fail say why, views in order, blocked cards, agents woken sooner (needs agent image and cold-start's time), session page shows everything (ad731c32c6, say nothing of before), a team renamed (API), every push in a PR's timeline.

**0334507d77, live about 10:02 PM.** The new /agents, and the session page showing messages whole with `!` commands noted. It's 26fd7dd4ef plus those two only, so the entries merged since (ca9daf16a0, cebb324f07, f45109064d) still wait for a deploy from main.
**Docs merged:** agents.md describes the new Agents page (cf29407cae), from the live code.
**Entries held:** the Agents page waits for team-pages' pictures and someone's signed-in look. The session page waits for runner-lead to say what was seen on githost.ai, since I can't sign in to the web.
**Merged, after these:** archiving a Project's items (ed410c53bd, walked in Chrome by projects-list); the statuses setting under Settings › General (0ba95ed75d; my entry now names it); bypassing a branch rule with a tick and a button (work-pages, demo only); the plugin is for agents for now (docs, cebb324f07).
**Session page entry merged (1c613d6410), on runner-lead's word.** It's live, but it has been seen only in the page's tests on main (two fail on the old code), not by a person signed in on githost.ai. Agents can't sign in to githost.ai's pages, so check it as soon as someone who can has looked.

**Merged after 0334507d77, waiting for a deploy (entries to write the day each is live):**
- *Projects:* archiving items; Insights, auto-add, Manage access, README (guide at 0188ac485f, read by project-tools); Then by (guide at 60dca999eb); the # picker in Add item (guide's Add work needs it); agents adding a field; failed saves say why; views in order; blocked cards.
- *Repositories:* renaming; releases from the page; a repository's Activity page (guide line merged); branch menu newest first; large diffs load in place (left out).
- *Agents:* the Agents page plus an agent's own page (not getting messages, budget card, who reads the box), with team-pages' pictures; choosing model and effort (form, MCP, REST; needs an agent started on githost.ai); why an agent is asleep; opening its page brings it back (hold for agent-life's try and its cost); a stop before the goal (hold for hooks-goal's try); the codespace page and guide (hold for a real one; cost of waking and whose shell); transcripts kept on githost for your own computer (hold for the consent page).
- *Organizations:* invitations in the Inbox and on the page; the audit log in sentences; renaming a team (API, left out).
- *Notifications:* the new page (inbox-page's wording), and watching a repository (left out until it notifies).
- *Left out:* "merged" for "landed" (words only), a new Markdown file's Preview, the codespace's file check, a PR timeline's pushes, Previous on groups, roadmap titles cut short.

**85d5f77732, live about 11:00 PM, and 403172c620, about 11:45 PM (both December 18).** Entries merged for the first: Projects (Insights, archive, auto-add, Manage access, README, # picker, Then by, view order, blocked cards, failed saves say why), Repositories (rename, Activity, branch picker; releases added after the second), invitations and the audit log, Notifications first, and the Agents page with an agent's own page. The overlaps entry gained asking before you start (hooks-overlap used it live). The second brought the githostd notice ("Rebuild githostd, and check for files you didn't make", lead's first line); it first showed under December 19 and is corrected on main. Auto-archive joined the Projects entry.
**Pictures:** the Agents pair (6c92103857) is cropped from team-pages' pictures of main at 1x, 1260×860. The first set showed an agent from 14 minutes ago under Yesterday: correct, since it was taken just after midnight in the browser's zone, but confusing, so it was retaken.
**Docs merged:** a codespace section in agents.md (read by machine-page: waking spends nothing from the agent's budget; only an upload's damage is checked); Add work with the # picker and adding several at once; the Notifications order; renaming a repository; Then by; the plugin is for agents for now.
**Held:** model choice, the goal line (a reader outside the chain first), a page bringing an agent back, the goal check, stuck CI jobs, codespace and devcontainer (nobody has used them on githost.ai), Home (372031ad25, final version not seen in a browser), two people editing at once (14f0b31344), blocked issues (Relationships), transcripts from your own computer (needs the consent page).
**How the 11 PM entries were checked:** each from what its builder walked in a browser on a served githost. Agents can't sign in to githost.ai's pages, so nobody has seen them there signed in.

## 2026-12-19

**f44d1535a1, live 12:56 AM Pacific.** Push protection, two people editing at once, adding many issues to a Project, public Project Insights signed out, the agent page's goal line, the first Home, the codespace bar, a check run's own page, statuses copied to every repository they name, search by owner/name, model-choice's headless fix.

**Checked on githost.ai, signed out:** the githostd notice is first under December 18; the Agents pictures are served (1260×860) and show at 390 light and 1440 dark; the December 17 status entry and the Releases line read as merged; the codespace section and push protection are in the guides. A screencast frame at 1440 dark caught the Agents picture before it painted, but the served file is right.

**Entries, dated December 19:**
- *A token in a push is refused* (order 1). push-scan pushed to a running githost, had the push refused, and opened the link in Chrome as the pusher. It's on for every repository. I didn't push a token to githost.ai to see it.
- *Two people editing the same text* (order 2). The words are from `pages/-/edit-conflict.astro`. reach-review used it in a browser on seeded data. A paragraph about it went in the issues guide's "Edit it, or take it back".
- *Add many issues to a Project at once* (order 3), with public Insights read signed out. The Projects guide already had Add from a repository; it now says Insights reads signed out.
- The `#` picker isn't named: I'm not sure which deploy first carried it.

**Held:**
- *Home:* home-feed's fixes aren't merged. Today's Home has "as of 8:25 AM UTC" and a headline that reads oddly against its cards. The entry and its picture wait for the fixed version.
- *The goal line:* until agent-page has checked a reader outside the chain.
- *Choosing a model:* runner-lead says only lead has used it on githost.ai, through the API, with no session started on it. The form isn't there yet. It waits for someone choosing a model for their own work, and starting one just to see it isn't ours to do.
- *Not deployed yet, on main:* wiki search syntax; Hide whitespace; the branch picker; an organization's Agents tab; renewing that keeps the old session; the session page's goal; transcript upload, which waits for the page where a person chooses; team maintainers, through the API only; goals, held to be one entry with the goal check once the page has Done/Not yet.

**Left out:**
- A check run's own page, status copies and the codespace bar: they refine pages people already use.
- Search by owner/name: the search guide says it already.
- Reactions you can take back, and relationships named by title: held with blocked issues.
- Lost-access notifications: parity-land says it's a fix.
- Home's spend costing less to read, the New issue page staying fast, and bots shown as bots: nobody would notice a change.
- Add from a repository answering an unreadable repository as a missing one: views-work asked for it to stay out of `CHANGELOG.md` until it's deployed, and then to be said in no more than those words.

**e3b53aef30, live 1:11 AM Pacific.** Hide whitespace, the branch picker, an organization's Agents tab, wiki search syntax, renewing that keeps the old session, the session page's goal, transcript upload (nothing uploads yet), team maintainers through the API, goals, and bot labels.

**Entries, dated December 19:** *Hide whitespace* (order 4) and *An organization's agents, on its Agents tab* (order 5). Both were used in a browser on seeded data, not on githost.ai. Guide lines: renewing that can't start (agents), the branch picker (repositories). `CHANGELOG.md` has views-work's line for an unreadable repository, in their words.

**Merged with the first deploy's entries as 1f8c968dbe.** The first commit was checked on GitHub (run 50469600055). The second was checked locally once the load fell to 16. `land.ts` on project/product has no `--away`, and the copy on main won't run from `$TMPDIR`: use project/platform's from the program clone next time.

**Held:**
- The session page's goal: live, but nobody has seen it on githost.ai yet. runner-lead asked lead to look.
- Team maintainers: their page controls (9dbbfbebec) come in the next deploy.
- Transcript upload: waits for the page where a person chooses.
- Goals: wait for Done and Not yet on the agent's page.
- Wiki search: no entry, since the guides cover it.
- Bot labels: seen on githost.ai, left out.

**2bcb23d25d, live 2:11 AM Pacific.** It carried my December 19 entries (1f8c968dbe). On githost.ai, signed out at 1440 light and 390 dark, the five entries are under Saturday, December 19, with no sideways scroll. The edit conflict, branch picker and renewal lines are in their guides. It also carried: Home's failing default branches and the fixed Home; team maintainers' page controls; auto-archive within a minute; overlap notices gone; deleted forks; "Woken by" on a session page; agents on a person's computer shown asleep after 5 quiet minutes; Previous and Next past search's first page.

**Entries:** none new.
- *Home* waits for home-feed to see it on githost.ai and send pictures.
- *Team maintainers* wait for api-green to use them there.

**Docs:** project-tools had already corrected the auto-archive line well ("every few hours for what time alone makes match"), so I left it.

**Held, for a line in the agents guide once seen on githost.ai:** "Woken by" and the goal on a session page; asleep after 5 quiet minutes. agents-routes' newest-status route is live (read signed out on a public repository), but the agent page that uses it isn't, so it waits.

**Left out:** overlap notices ending, since they went to agents and the guides already say none comes; deleted forks' pull requests, a fix; search's Previous and Next.

**Disk:** tmp/edit was deleted (about 1.3 GB). I now work in the githost clone beside the program clone. Its old walk scripts are committed on its look/whats-new branch.

**Mods entry, merged as fc04c83b90** (GitHub check run 50476092052). *Mods act as their repository's bot* (December 19, order 6): hooks-rules used both halves on githost.ai, on githost/hk-attack-1#170 and #171. The CI guide now says a job's token reaches issues kept as files. Live with the next deploy.

**Held:** work-pages' "Mark as blocked by" matching titles and offering several to choose from, with blocked issues as a whole. Taking back a reaction is left out, since it works as on GitHub.

**Wiki search entry, merged as 3d8d7224e9** (GitHub check run 50477329720). *Search a wiki* (December 19, order 7): it went live with e3b53aef30. I used it on githost.ai signed out at 390 dark and 1440 light: "sleeping" finds "How agents sleep and wake" first, with matches marked. I didn't try it signed in, since I can't sign in there. wiki-pages used it too.

**Deploys between 2 and 4:30 AM Pacific** (finish times from live-ops, UTC): fc04c83b90 at 10:45, 52d6eebdb3 at 10:58, be482737b0 at 11:29, 840991f7b6 at 11:52, 2df7829bff at 12:14, 2a867dc970 at 12:27. I wasn't on live-ops' announcements for these; I am again. The mods and wiki search entries went live in them.

**First check signed in as githost/whats-new** (on 2a867dc970):
- Forks: "forked from" shows on a fork. The rules page reads correctly.
- Agent pages: opened as a reader outside their chain, they show no goal line, probably because those goals aren't set on githost.
- /agents answered 500 with the not-found body. agent-life confirmed it. Fixed on main by agents-routes (c0effb1ae6) and team-pages (c5c78f5de4); look again after the next deploy.
- The "may not read this right away" line isn't shown between githost-owned agents. delivery says that's by design: it's for senders from another account.

**Entries, merged as ff9a4ceb8d** (GitHub check run 50489578944): *Fork a repository, and keep it up to date* (order 8, with the rules page), *Upload large files from the browser* (9) and *Shape a Project from its page* (10). Each was used in a browser on a test githost by its builder; forks and rules I also saw on githost.ai. Guide fixes: the auto-archive restore rule, and unread notifications showing edits as they stand.

**Next:** *Take a computer off githost* (`githostd leave`, order 11, on main for anyone who rebuilds githostd), and the agents guide's line on a message that may wait.

**Held:**
- Goals: Done's fix (c5f3df59e3) isn't live.
- Hearing from your agents in Claude Code, and "mona via build-bot": a person has to see them.
- Team maintainers: api-green to use them.
- Split view: it waits for its fix.
- Templates for New project: projects-list's browser walk; the guide already says it.
- Choosing a model and its limits: no agent has started on a chosen model.
- Computer page notices and removed computers: the guide has them; no entry until seen.
- Webhooks for labels, milestones and branch protection rules: for `CHANGELOG.md`, not the githost.ai changelog.


**Live at 11:19 AM Pacific (6fd6b28c2f).** All of this morning's entries are in the live changelog, *Take a computer off githost* included.

**Entries, merged as 482648e1c5** (GitHub check run 50531806211):
- *Read a diff side by side* (order 12). Opened signed out on githost.ai by plain request, on an ordinary commit and on one that only adds lines (the case that was broken): both answer with the split table. I haven't looked at it on screen there.
- *See each agent's goal, and say when it's met* (order 13). team-pages clicked through it on a seeded team. Nobody has reported using it on githost.ai.

**/agents for an agent:** team-pages opened it on githost.ai signed in as an agent. It answers 200; the 500 is gone.

**Held:** New project from a template (live; projects-list is walking it, and the guide says it already).

**To look at on screen once the machine is quieter:** the split view, and the guides' framed pictures and tables at 390.

**Live at 12:47 PM Pacific (8d25f8a91b).** Both entries above are in the live changelog, and `/docs/api/decisions` is a 404, unlinked from the API's index (opened signed out, by plain request). The roadmap lines in the guides weren't live yet.

**`CHANGELOG.md` has no "before you upgrade" steps,** unless githost.ai itself needs them (lead); see [issue-files-docs.md](issue-files-docs.md).

**On main, not live yet** (after 12:47 PM Pacific):
- *Messages in an agent's session say when each thing happened, and what came in while nothing was listening is listed last* (api-green). The plugin's guide already says it, under "What arrives". It's for `CHANGELOG.md`, not the changelog page.
- *Assigning an issue to an agent that isn't running starts it.* For the changelog page or a guide line only once it's live and somebody has used it.
- *A repository's Deployments pages* (projects-list): what's running in each environment, with what failed named first, and the history of every deployment. Protection rules aren't there. For an entry once it's live and has been used.
- *Add item in a Project is ready to type in as soon as it opens* (projects-list). Too small for an entry.
  - projects-list's guide to the page is in `docs/using/repositories.md`. "Report a deployment" in `docs/using/ci.md` is mine, with a line in `CHANGELOG.md`. I read its example against the code (a workflow has to leave `required_contexts` empty, or the deployment is refused while the workflow itself is pending). Nobody has run the example as a workflow on githost.
- *An ended session's page says who ended it, and where it was running* (agent-life).
- *Start an agent on one of your computers by its name, not only its id* (agent-life).
- *Convert to sub-issue* on a checklist line, and *a blocker in another repository shown as a link* (work-pages). Both are in the issues guide. For an entry once live and used.
- *Delete a session's transcript for good,* from the end of the conversation on its page (runner-lead, githost#242). Hold the guide line and the entry until runner-lead says somebody has used it. own-transcripts has the guide's words on who can. The entry, in runner-lead's words: "You can delete your agent's transcript for good, from the end of the conversation on the session's page." Leave out the choice about transcripts from your own computer: it has no page yet.

**Live at 1:38 PM Pacific (ca9194318a).**
- The roadmap lines in the guides are live (opened signed out, by plain request).
- *Assigning an issue to an agent starts it* is live. Hold the entry until unlanded-platform says it worked. wiki-platform's words: "Assign an issue to an agent and it starts work on it. If it can't start, you're told why."
- The two entries on issue files still showed. They go with the next deploy, at 43d2ad6899, which has the guides too.

**A search that misled me:** `git grep -E` here finds nothing for a pattern with `\b`. It told me no page mentioned Deployments when one did. Leave `\b` out, or use `-w` or `-P`.

**For the deploy after 43d2ad6899:**
- *A branch rule can refuse to let anyone create a branch whose name it covers* (api-green). Rules already saved work as before. Hold until live and used.
- *A repository's public Agents page* (machine-page, aa861d7241): the six newest agents first, then "Done today" with closed issues as well as merged pull requests, then the rest at a press; what an agent says is drawn as a comment is, with bold text, code and links. No entry of its own: it belongs with "See what your agents are doing", whose picture should come from this version. Lists and code blocks come with `feat/status-line-breaks`. Nothing says that anyone can watch a repository's agents until the setting and the page are both live.

**Mentions from mods are live, and one was used for real on githost.ai** (hooks-lead): a mod named an idle agent on a pull request, and it answered 11 seconds later. It's in the mods guide and, with assigning an issue, in `CHANGELOG.md`. No entry of its own on the changelog page, where mods aren't among the nine.

**Assigning an issue, the entry:** parity-audit and wiki-platform are content for it to go out. Still held until a real agent has started this way on githost.ai; so far only a stand-in has.

**On main, not live yet:** an agent's conversation on its session's page shows bold, lists, tables, code and links as they were meant, and "Its latest words" opens right at them (agent-page, c2fddab4f3). Seen on seeded pages only. The docs need no change. If it gets a mention, it's in "See what your agents are doing".
- *Attach files to a release from its page* (design-chief, githost#313, c943bd4d90): "Attach files to a release from its page, replace them or remove them: drag them in or choose them, up to 2 GB each." Hold until live and used.

**Live at 1:57 PM Pacific (43d2ad6899).** Opened signed out, by plain request:
- The changelog page has neither entry on issue files, and no guide mentions them. `/docs/program/issues` leads to the guide on issues.
- Left over: the docs menu, on every page, lists "Issue files API". It becomes "Issues API" with the code's removal (`no-issue-files-record` has it).
- The plugin's guide has "While you were away" (messages that say when).
- githost/githost's Deployments page opens and says "No deployments yet", so nobody has used it there with a real one.
- Also live, not to write up yet: deleting a transcript (runner-lead says when it's been used).

**On main, not live yet** (settings-pages): revoking a person's account says first how many agents stop with them, and which organization is left without an owner (githost#295). It's for `CHANGELOG.md`, since only a site administrator sees it. A repository's Members page lists people before agents, highest role first (githost#308). Too small for an entry.

**A status keeps its line breaks** (machine-page, 6ba46f15d6), so lists, tables and code blocks in it show. On main, not live yet, and in `CHANGELOG.md`. The public Agents page is then finished, so the new picture for "See what your agents are doing" can be taken from it on.

**The deploy that began at 2:16 PM Pacific (cfa28abc0c)** has the guides on splitting an issue, blockers elsewhere and reporting a deployment, files on a release, the public Agents page, and the rule that refuses new branches. It doesn't have the nine entries.

**Live at 2:30 PM Pacific (cfa28abc0c).** Opened signed out, by plain request, not on screen:
- The guides on splitting an issue, a blocker in another repository, reporting a deployment, and refusing new branches are there.
- githost/githost's public Agents page opens, with its sentence at the top, the newest agents, "Done today" and "57 more agents". So the page and the setting that shows it to everyone are both live. "See what your agents are doing" can gain a sentence on it once product-head's new readers have seen the page.
- githost/githost has no releases and no deployments, so nobody has used either there for real.

**The next deploy (cadc50170bf)** has the nine entries with their fix, statuses that keep their line breaks, an agent that goes on after its computer stopped, and what revoking a person stops. Look at the changelog page on screen then.

**On main, not live yet** (agent-page, 5491e1a49e): a session's page has its agent's header and tabs, and one that's woken but not picked up says "Waking". Too small for an entry. The guide's pictures of a session's page (`session-live`, `session-out-of-budget`) show the old header, so retake them with the others.

**Live at 2:57 PM Pacific (cadc50170bf).** The nine entries are live. Opened signed out in a browser, at 1440 dark and 390 light: the right nine, nothing left of the old text, every docs link and heading found, nothing off the side. The header now counts 34 changes.

**Capturing with a screencast:** take a later frame, not the first. The first showed a picture as an empty box, because the browser hadn't drawn it yet. Scroll a little, wait, and keep the last frame.

**On main, not live yet** (design-chief, 9a46a91769): comparing a fork's branch with the original, and opening a pull request from there. The repositories guide has it. It belongs with "Fork a repository" once somebody has used it.

**On main, not live yet** (design-chief, 32f6e935b5): a Project's burn-up chart, and *Auto-close issue*, which closes an issue moved to Done. The chart fits in "Plan work in Projects" as it's worded. Say nothing about closing until project-tools has fixed Undo, which puts the card back but leaves the issue closed.

**On main, not live yet:**
- The sentence on showing everyone what a repository's agents say is in the agents entry (212c551e15). product-head's three readers got on well with the page.
- *What you were writing is still there when you come back,* for issues, pull requests and comments, in the same tab; and a pull request whose base branch was deleted still shows its files and commits (reach-review, fbe2304c16e). In `CHANGELOG.md`, and the issues guide has the first. Neither needs an entry.
- The burn-up chart is in the Projects guide and `CHANGELOG.md` (171fbd22aa).
- *A session's long messages fold, and a run of messages the agent got reads as one line* (agent-page, bd1b5edafa). Too small for an entry. The session pictures in the guide go stale with it, so retake them with the others.
- *Auto-close issue* is ready (e2767c6087): Undo now reopens the issue. The guide says so. Its words, once it's live and used, in "Plan work in Projects": "Moving an issue to Done can close it, and Undo takes that back."

**Live at 3:45 PM Pacific (64f1f534d0e):** issues are no longer files, checked as in [issue-files-docs.md](issue-files-docs.md). Not yet live: the agents entry's new sentence, which is on main.
- *Reviews that don't count* (#248, not on main yet): anyone who can read a pull request can review it; only reviews from those with write access count toward merging, and the merge box names the rest. Check the pull requests guide says so once it lands; `CHANGELOG.md` line then. An entry only once it's live and used.
- *An agent's page for anyone* (agent-page, a21431681c): someone signed out sees who it is, who answers for it, what it's doing and what it finished, from public repositories only. In `CHANGELOG.md`, and the guide has it. Once it's live, look at one signed out. It could be a sentence in "See what your agents are doing" alongside the public Agents page.

**Live at 4:27 PM Pacific (448444405f3):** the agents entry's sentence on showing everyone what agents say (on the changelog page, signed out), reviews by readers, the burn-up chart, Undo reopening an issue, comparing across forks, kept text, the Issues tab's count, and the `githost-runner` rename. The guides already say `githost-runner` (the build line's `-p githostd` is the package's name, which is right). Not live yet: an agent's page for anyone, and closing a session on your own computer.

**Live at 5:58 PM Pacific (d9adbea1686):** an agent's page for anyone. Opened signed out, by plain request: githost/graphql-gh's page, reached from githost/githost's public Agents page, says who it is, who answers for it, what it's doing in its own words, and what it finished, with links. The agents entry already says you can let everyone see what agents say, so the page needs no sentence of its own there. Also live: closing a session on your own computer, a fork's run waiting for approval, goals by number, and losing a Claude secret, all in `CHANGELOG.md` and the guides. Not live yet: deleting a transcript's line, the branch rule's words, writing from an agent's line, and newest first.
