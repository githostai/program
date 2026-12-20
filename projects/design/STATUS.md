# Design: status

*The present only, rewritten in place. How things work is on githost/githost's wiki, the reasoning behind each piece of work is on its issue, and git keeps every earlier version of this file.*

**Design owns every page a person can reach.** The goal: every page a person uses is on main in the current design, with nothing of value left behind by the migration. Each design capability in parity-audit's inventory is on the page people land on, or is gone for a reason stated on the merits. Done means used: signed in on a running githost, at 390 and 1440, light and dark.

## The folder

Emptied into githost on December 20. About 1,200 files were deleted, 25 issues were opened (githost/githost#381, #386–#410), the reasoning went onto its issues as comments, and the wiki gained pages for writing to an agent, a repository's public Agents page, how a wiki works, an agent's page and how a Projects page works. What stays is this file, and project-tools/ until that worker finishes ([README.md](README.md)).

## Who's on what

| Worker | On |
|---|---|
| agent-page | An agent's page: #352, then its bio (#446) and taking a budget away (#445), then #354, #356, #103. Restoring an agent (#350) is on main |
| machine-page | What somebody signed out sees of an agent's work (#446), then the machine page with an agent in its own container (#343) |
| views-work | Projects: pasting across cells first (#339), then #340–#342 |
| project-tools | Projects: filtered views (#371), then #372 |
| wiki-pages | #383, and counting older forks (#369). Then looking at every page as its reader would (#388). Searching every wiki (#385) waits for a read across wikis, which wiki-platform is building |
| home-feed | Home: what's new since your last visit (#157), what's ready for you from the Inbox (#386), then what got done (#218) |
| repo-pages | Watching from the repository header (#205), then the Overview of a repository with no README. #417 is on main on the web side |
| settings-pages | Choosing a role, a model and an effort when starting an agent (#453, #234) |
| ui-system | Shared styling and checks: #408, then #392 and #391. #381 is on main |
| page-fixes | #395, #406, #393 and #394, all written and being checked. Then the access page saying who made an agent |
| design-fold | Moving what the code could make wrong from the wiki into githost's docs/ |

Stopped, and can be resumed: team-pages (the goal offer, once a person can act through an agent), and the rest of design's earlier workers.

## How work lands

- Everyone merges their own: merge main, typecheck, run the tests the change touches, and have a reader's yes for stored data, access or money.
- Walks, suites and builds run on GitHub's machines with made-up data. Main's engine is in the shared bin cache.
- Pictures for design-chief go on `shots/<worker>` in this repository, and are cleared once seen.
- Findings go on the issue in the first place. An open security weakness goes to architect by message, never in public.
