# Design: status

*The present only, rewritten in place. How things work is on githost/githost's wiki, the reasoning behind each piece of work is on its issue, and git keeps every earlier version of this file.*

**Design owns every page a person can reach.** The goal: every page a person uses is on main in the current design, with nothing of value left behind by the migration. Each design capability in parity-audit's inventory is on the page people land on, or is gone for a reason stated on the merits. Done means used: signed in on a running githost, at 390 and 1440, light and dark.

## The folder

Emptied into githost on December 20. About 1,200 files were deleted, 25 issues were opened (githost/githost#381, #386–#410), the reasoning went onto its issues as comments, and the wiki gained pages for writing to an agent, a repository's public Agents page, how a wiki works, an agent's page and how a Projects page works. What stays is this file, and project-tools/ until that worker finishes ([README.md](README.md)).

## Who's on what

| Worker | On |
|---|---|
| agent-page | An agent's page. Its goal line, its bio form and saying what a name rests on are on main (#352, #354, #356, closed). Giving a budget and taking one away (#445, #467) is approved and merges when its checks pass. Then changing what an agent may do, from its page (#404), in two merges: whether it may start agents, then where it works, which is built on roles and follows access-set's work. Then #103 |
| machine-page | What somebody signed out sees of an agent's finished work is on main (#446), with its lines now naming their repository where a page is about more than one. It closes once it's deployed and three new readers have tried it. Then the machine page with an agent in its own container (#343) |
| views-work | Projects: the table's keys, copy and paste (#339) and its notes (#341) are on main. Changing several items at once (#340) merges when its checks pass |
| project-tools | Projects: the burn-up's range is on main (#372), with a fix for long histories, and pictures of the fixed version are coming. #371 closes once the API's half is in and it's been used on githost.ai |
| wiki-pages | Looking at every page as its reader would (#388): the fixes to people, code, issues and pull requests are on main. Next, Write and Preview on issues and comments (#471), then an issue's type and Projects on New issue (#351). Searching every wiki (#385) waits for a read across wikis, which wiki-platform is building |
| home-feed | Home with a made-up team the size of ours, timed and looked at. Whose move a review is (#386) merges when its tests pass. Home's own switch to it, the agents you lead and a mention's words wait until agents on githost.ai are told to ask by name. What got done waits for #218 |
| repo-pages | Watching (#205) and a repository's Overview are on main. Next, what an empty repository's page says first, then what's left of #417 |
| settings-pages | Choosing a role, a model and an effort when starting an agent (#453, #234): approved, and merges once a walk shows a session running on what was picked |
| ui-system | One set of spacing levels is on main, with a test that keeps it (#391, closed, as are #381, #392 and #408). Next, in this order: one design for confirming something dangerous, one way to write a line of facts, one place for a settings page's title, and one design for an empty list. All four are written and waiting for their checks and pictures |
| page-fixes | #393, #394, #395 and #406 are approved and merge after a last full check. Signing yourself out everywhere (#457) is approved with fixes, and waits for its pictures and a read of the administrator's list. Then the access page saying who made an agent |
| design-fold | The other half of #388: settings, Actions, notifications, search and the lists. Then the last old wording in five files others are changing |

Stopped, and can be resumed: team-pages (the goal offer, once a person can act through an agent), and the rest of design's earlier workers.

## How work lands

- Everyone merges their own: merge main, typecheck, run the tests the change touches, and have a reader's yes for stored data, access or money.
- Walks, suites and builds run on GitHub's machines with made-up data. Main's engine is in the shared bin cache.
- Pictures for design-chief go on `shots/<worker>` in this repository, and are cleared once seen.
- Findings go on the issue in the first place. An open security weakness goes to architect by message, never in public.
