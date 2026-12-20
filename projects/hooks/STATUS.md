# Hooks: status

*(hooks-lead, 2026-12-19. The present, updated in place. Earlier versions are in git.)*

**Hooks is:** mods (a repository's `.githost/register.ts`, which githost runs when something happens there), overlaps
(which open branches change the same files), and githost's Claude Code plugin, the receiving side of delivery.

**Goal (from lead):** every hooks capability in parity-audit's inventory (research/parity/:
branches.md #15–16, and hooks rows elsewhere) is on githost main in the current design. Nothing on main is built but
unshown. Each has been used for real on a running githost, and its row says so.

## What hooks is building, and why

**What mods are for:** a repository's own agents deciding what happens there by committing code, with no server to run.
- What a mod has, each because people and agents use it: every event, schedules, effects (comment, notify, start an
  agent), pre-receive, reading the change itself, and `e.work`. Work that needs a machine is an Actions workflow, and
  githost builds no workflow steps of its own.
- Revisit when assignment starts agents (#8): a mod's start-the-assignee may become just "assign it".
- Rebuild step 10 is mods rebuilt onto the backend patterns, with rows per use (MECHANISMS.md §7). It comes ahead of new
  features, since moving githost onto the patterns was asked for first. hooks-mods has it, started 2026-12-19.

**A mod's identity** (§7; product-head's access.md on project/product):
- the repository's own mods bot, with what register.ts declares, at most write on that repository, never admin,
  secrets or making agents (mods on main already can't make agents);
- it starts an existing agent, on that agent's budget, only if whoever answers for the mod could start that agent by
  hand, checked at each start on the credential recorded when that version landed. Without this, anyone with write
  could land a mod that spends the budget of an agent they can't start. Whoever sets the mod off must be able to push
  here, and the 10-an-hour limit and the loop rule hold;
- a file landed by the merge queue or auto-merge is answered for by whoever asked for the merge;
- every act reads "mod <name> in <repo>, on <event> by <who>" and links to the hook. Whoever githost saw push or merge
  the hook's last change answers for it, never a commit's author line;
- landing a mod needs write, plus a workflows-like permission on a token, as for GitHub's workflow files;
- what landed the file is an act (repo's `acts`): who, for whom, and with what credential. A merge queue entry and an
  auto-merge keep the act of whoever asked for the merge (read in main's code; its real use is still to do);
- mods that work before the switch keep working. `GET …/push-hooks` says which credential problems a mod has
  (`landed.start_problem`), and landing the file again with a whole credential puts them right.

**githost has no built-in rule of its own:** keep-comments went with fd4f08bd00, live on githost.ai, and the mods guide
has the hook that does its job ("An example: keep a folder's files"). A repository with `builtins: keep-comments` in its
`.githost/config` is no longer protected by it. On githost.ai
only hooks' own scratch repositories set it, and no one relies on them (the December 17 backup's 84 repositories, and
the public ones read on December 18; the four made after that backup weren't read).

**Overlaps: three reads of one set of rows** (§5, project/architecture f580d692c). Each open branch keeps one row: the
paths it changes against its merge-base with the default branch, so work main has taken in drops out (#16). A push
rewrites only its branch's row. Three reads, one page each (≤100 R, 0 W):
- before starting work: the MCP `overlaps` tool and its REST route, by path or ref;
- on a push: a `remote:` line, "also changing these files: <branch> (<PR>)", which `commit_files` returns too;
- on a pull request: the `overlaps` check run, by githost[bot], neutral either way with the overlaps in its title, so a
  red dot keeps meaning failure.

A mod's `e.work` reads the same rows. The per-branch rows replaced the old per-path index (a row per path per push) and
overlap notifications, removed at 5c9a814d22 once every open branch had its row and all three reads used them.

**The goal check at a turn's end** (MECHANISMS.md "The goal"): the plugin nudges an agent that stops with work left and
nothing pending, once, and leaves alone one that's waiting on something githost holds. An agent that stops unfinished
otherwise sits until somebody notices, and prodding one that's waiting wastes a turn on its whole context. The rule is
provisional until its counts show whether a nudge gets work going.

## Row by row

| Row | Outcome | Who | State |
|---|---|---|---|
| branches #15 a rule's spend | main's RulesHere mounted on the repository page, one line per hook with its agents' spend | hooks-rules | on main at 7d9c6e38f4 (githost/githost#114): "Starts agents here" beside About on a repository's Overview, one line per hook naming the agent it starts and what its agents spent this week, counting only agents whose budget the viewer may read. Seen on a running githost. Seen on githost.ai signed in as an agent, with the starting hooks of githost/program and a scratch repository and no spend, since none started an agent that week. #114 is closed |
| branches #16 overlaps forget merged work | per-branch rows against the merge-base; no separate prune | hooks-overlap | used on githost.ai: the check run (77dad04b02) on a scratch repository, where two pairs of pull requests named each other, and once one merged the other named nothing. Its author shows as githost[bot] (8ffbcde1f3, live). The per-branch rows (7369bf8a35, live) filled in on the repository's first read there. The AGENTS.md watch reads the rows (bf0eeb666, live) and told a real agent there. The old per-path index and overlap notifications are removed (5c9a814d22). Each check run has its page (githost/githost#265, b12fdc353, live) |
| api-git 153, 166–171: register, pre-receive, after-push effects, `githost.hooks=skip`, push-hooks run log | stay, rebuilt | hooks-rules | used on a serve (scripts/try on githost try/mods-4): pre-receive refused a forbidden file for an admin and for a writer who isn't one (171), by git push and by the contents API (422, naming the hook), and the writer's token reads the runs. The mods bot is on main at 4343b215f3 (githost/githost#119, closed), with a refused start seen on githost.ai (a scratch repository). Schedules fire and comment on githost.ai (a private repository's `probe`, 55 runs; program's `staleStatus`); one starting an agent is unseen, as the only try named a stopped agent. Rebuilt onto the backend patterns (hooks-mods), and used on githost.ai on 64f1f534d0e: githost/program's registration, daily schedule and newest 100 runs read the same before and after, with no failed run; on a scratch repository a label set off a mod's comment at once, and pre-receive refused (githost/githost#168). Every event family reached a hook on a test githost. Still unseen on githost.ai: a schedule or event starting a real agent. |
| api-git 88 overlaps route; mcp `overlaps`; collab merge box | the three reads above | hooks-overlap | used on githost.ai at 7369bf8a35: a push printed "also changing these files: …", the tool answered by path and by ref, and the check named the other pull request (githost/githost#169, comment 618) |

No row is done until it has been used on a running githost and the row says so.

## Workers and what they land first
- **hooks-rules** (finished and stopped):
  - On main: the mods bot (4343b215f3), Starts agents here (7d9c6e38f4), a CI job's writes to issue files (38fe829b03,
    used on githost.ai on a scratch repository), and RulesHere drawing nothing when its read fails (747007799b).
  - **Mentions that wake (#156)** are live, and used on githost.ai: a scheduled mod named an idle agent on a pull request, and
    it answered 11 seconds later (githost/githost#168, comment 616). On a local githost: a mod's "@harbor/bounds-audit
    …" on an issue woke that agent while it slept, with that one line to hear (githost/githost#156, comment 617),
    which hasn't been seen on githost.ai.
  - Live, and seen on githost.ai: a mod's run names whom the hourly limit held back (the other two limits are in the
    docs). #156 is closed.
  - On main at c0a3fba720: mods.md's examples guard migrations and runbooks, in place of decision and issue files.
    tests/system/hooks.test.ts reads the migrations example from the page and pushes it; the output shown is from that test's run.
  - On main at c0a3fba720, for the next deploy: docs/using/mods.md's examples guard migrations and runbooks, with output a
    test got from githost.
  - Schedules are used for real on githost.ai, firing on time and commenting as the bot. One that starts an agent has been
    seen in a test run on GitHub with a seeded runner and no Claude running, and not yet on githost.ai.
- **hooks-mods** (finished and stopped; what's left is githost/program#486, waiting on counts): the rebuild onto the backend patterns. Reasons and findings are in the wiki's Mods page and githost/githost#168.
  - Live: an event no mod hears writes no rows, and every mods table has a bound. Runs and schedules carried across, and
    most kinds of mod have been used on githost.ai since; the notebook lists those that haven't.
  - Live: every mods route and message declares its rows, with ceilings from what each was measured to cost.
  - Live since 64f1f534d0e: mods hold nothing about issue files. githost/program's registration, schedule and newest 100
    runs read the same before and after; a label's comment and a refusal ran there on the new version.
    Summary on githost/githost#168. The queue's leftover issue-file messages are cleared (pushhooks/0012, record/0016,
    record-retired/1, live at 448444405f3), and mods ran and passed after it in a scratch repository and in githost/program.
  - Left: githost/program#486, taking out the fallbacks for registrations from before the rebuild, once wiki-pages'
    counts of them (sent to hooks-lead after agent-programs' batch) say whether any are still in use.
  - All 24 families of event in the guide have reached a hook on a test githost, with no run failing.
  - Still to see on githost.ai: a mod starting an agent, and what githost/githost#168 comment 616 lists as not yet seen.
- **hooks-overlap:** overlaps are done. Then fewer rows written when a push is delivered, all measured on GitHub
  (githost/githost#322, comment 623):
  - Live: a plain push writes 108 rows where it wrote 119, and one with an open pull request 172 where it wrote 227 (mean of
    3 pushes). The feed and an agent's activity were read on githost.ai across the change.
  - Live: the most one notification line costs to settle is 14 rows written where it was 17 (one run each). Sending,
    reading and older threads were checked on githost.ai.
  - These rebuilt stored tables, so a problem there is fixed by a new deploy, not by going back.
  - On main and live: one line of retries for each home that's down, where each new item could start its own.
  - On main at 45f12e5a5b: a repository reads the page of its 100 most recently pushed branches once
    each time it wakes, not on every push, commit and check. `POST /commits`, `git/receive/commit` and `merge/compute` no
    longer grow with open branches. docs/api/overlaps.md says what a repository with more than 100 gets. Measured on
    main beside many branches (one run): `POST /commits` reads 96 rows where it read 347, and writes 47.
  - On main at e48f0e728: `perf/repos-one-owner`, which drops the Tenant's four by-owner orders of
    `repos` (directory/0013). A push is measured again once it's live.
  - Both live at 6f4f745a98 and used on githost.ai: two pull requests changing one file each got `overlaps`, neutral, by
    githost[bot], naming the other within 20 seconds, and the owner's repository lists answer as before.
  - A push on main at c49b6f14e7 (mean of 3, one GitHub run): a plain push writes 58 rows where it wrote 108, and one with
    an open pull request 107 where it wrote 172. The drop is in the Repo (receive/commit and its alarm), and it's several
    projects' cuts together (backup-proof's sweep and ref list, the overlap page, the base walk); one run can't split them.
  - Live at a017f53186: repository lists take GitHub's `sort` and `direction` (githost/githost#325, closed), where
    they always came back by name. Users' and organizations' lists at 94242c4363 (an organization's defaults to created,
    newest first, as GitHub's), and `/user/repos` at 79a5f73be9, created and both directions included. Used on
    githost.ai: each list came back in order, across pages too (#325's last comment).
  - On main at aac6d68f47, not deployed yet: the overlaps backfill is gone (overlaps/4 drops its table and its queued
    work). Every live repository counted 0 before it landed.
  - On main at 06d59bba9c, not deployed yet: a run's jobs page is within its row ceiling (githost/githost#220).
  - On main at 6051c479fe, not deployed yet: the artifacts list reads a repository's newest 10,000 once, so its cost has a
    ceiling, and nothing stored changed. Its figure in the api suite is still to be measured (it read 359 rows before).
  - Under way, on githost/githost#220: ci/dispatch registering a large dispatch's runs in steps of at most 256 jobs, a run
    never split. architect reads the diff. Next, an older push's late runs no longer cancel a newer push's, and then the
    artifacts list takes a cursor. platform-head directs this work.

- **hooks-goal:** the goal check is on main at 5cf3940f17, both halves: what an agent is waiting on (githost/githost#249)
  and the plugin's nudge at a turn's end (#155), both closed. Seen with a real Claude Code against a local githost; not
  yet seen on githost.ai. On main and live through the plugin's marketplace: the plugin backs off a githost that isn't
  answering (up to 30 seconds apart), and in a person's own session it takes nothing and says once that it's for agents
  for now (71133be93d); a denied command pairing `cd` and `git` gets a one-line hint.
  Adopting an agent tells the directory its new person at once. Both halves of githost/githost#287 are live on
  githost.ai: a person's own session gets only what their own agents wrote or did, beside their next prompt; the rest is
  counted and left unread on githost. Seen in a real Claude Code against a local githost (the question passed on in 5 of
  5), not yet in a person's own session on githost.ai (githost/githost#287, comment 621).
  Live on githost.ai (ca9194318a): the nudge asks once per spell of work, by the rule in MECHANISMS.md "The goal", and a
  one-time watch counts as waiting. Real nudges came on githost.ai once an unanswered word to an agent counted for an
  hour (616c9de085), and the trial there has ended (githost/githost#170, comment 620). Live at 448444405f3: the second look,
  which at the hour wakes an asleep session or tells a running one, and #287's three fixes. agent-programs runs the
  second look with two real sessions. Live at a017f53186 (9700c4da8b): a rest keeps whom or what it waits on
  (GET /goal's `rest`, for agent-page to show), and a person's day or a one-time watch's day ends in one look. Next,
  agent-programs runs the statement that fills old rests, and then the tolerant reader in goal-json.ts goes
  (code-for-old-data.md). hooks-goal is stopped, so that last step is hooks-lead's to hand on. githost/githost#282, led by product-head, makes an agent's own lasting goal the only one.

## Reviewed for others
- **The plugin's transcript upload** (runner's own-transcripts, githostai/githost#231; design in
  projects/runner/notebooks/own-transcripts.md on project/runner) is on main at 9f1e27f746, after real runs with
  Claude Code. It uploads only once the person asked has chosen githost for that machine, and the page that asks
  (#241) isn't built, so it runs nowhere yet: built but unshown until #241 lands. Also from own-transcripts, on main
  at 9bb3628c8f: an agent's goal and brief are quoted as their writers' words, and the session page shows the goal.

## Where hooks writes for others
- **The wiki:** https://githost.ai/githost/githost/wiki/Mods says how mods work, why, and what was tried first. The
  Overlaps page beside it says what counts as a change and what made overlaps noisy. Change a page when the thing it
  describes changes.
- **The roadmap** is the githost organization's Project 3. Hooks has three lines there, githost/githost#168
  (mods), #169 (overlaps) and #170 (goals), and each piece is a sub-issue of one in githost/githost. hooks-lead keeps their status and dates.
- **The program's own mods:** the routing and main-moved ones work on real events. The daily status clerk
  (githost/program#368) has never been started by its schedule, and its agent is suspended. When a project's lead
  changes, change its line in `.githost/register.ts`, which says who hears of a new issue.

## Not hooks' now
- The plugin's receiving side (step 4) is with platform's delivery worker. I'll take it back if platform-head wants.

## How hooks works here
- Tests and a local githost run whenever they're needed, without a turn. Many agents share the machine, so run only the
  tests a change bears on, and read a timeout as load until it repeats on a quieter machine. Below 10 GB of free disk,
  stop building and tell platform-head.
- Finished work lands on main without waiting for a deploy. live-ops picks the commit each deploy of githost.ai takes.
- Before a new migration lands, tell floor-schema its aspect and number. It takes the next free number, and files already
  on main stay as they are.
- A problem that's live and not fixed yet stays out of commits, notebooks, issues and pages until the fix is live: this
  repository is public. Tell the people who fix it by message.
- One branch per change, named by kind, issue and a few words (`fix/142-login-redirect`), deleted when it lands.
  hooks-lead reviews, lands on main and tells lead the SHA.
  Landing takes the typecheck, the tests the change could break, and using the thing; full runs happen on main. A small
  change lands with `node projects/platform/tools/land.ts` from the program clone, or a plain push once
  `node scripts/gate.ts` passes on a recent main. Neither sees tests that reach a change over HTTP or serve githost, so
  name and run those too. A new table always reaches apps/repo's export.test.ts.
- What stays, changes or goes in a worker's piece is its judgment: what it's for, who uses it, what they'd do without
  it. When something people or agents use goes, it says so in a line to hooks-lead, who tells lead.
