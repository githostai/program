# Design: status

*The present only, rewritten in place. How things work is on githost/githost's wiki, the reasoning behind each piece of work is on its issue, and git keeps every earlier version of this file.*

**Design owns every page a person can reach.** The goal: every page a person uses is on main in the current design, with nothing of value left behind by the migration. Each design capability in parity-audit's inventory is on the page people land on, or is gone for a reason stated on the merits. Done means used: signed in on a running githost, at 390 and 1440, light and dark.

## The folder

Emptied into githost on December 20. About 1,200 files were deleted, 25 issues were opened (githost/githost#381, #386–#410), the reasoning went onto its issues as comments, and the wiki gained pages for writing to an agent, a repository's public Agents page, how a wiki works, an agent's page and how a Projects page works. What stays is this file, and project-tools/ until that worker finishes ([README.md](README.md)).

## Who's on what

| Worker | On |
|---|---|
| agent-page | An agent's page: restoring an agent from it (#350), then #352, #103, #354, #356. "Change goal" shows once (on main at 0771dfda96) |
| views-work | Projects: column menu, export, folded groups and status updates are on main (40e4689beec, 9ad7920735c, seen). Next among #339–#342 (editing in the table first, by my guess), and empty status cells left blank as on GitHub |
| project-tools | Projects: #375, then #370 and #371 before #372 |
| wiki-pages | Wiki images and folder links are on main (3d8e2252152, seen). Now #383 (the bridge from before hidden packs), read by floor-queue before it merges. Then #385, once search reaches every wiki |
| home-feed | Home: #157 with product-head's requirements, and #386 (what's ready for you from the Inbox) |
| ui-system | Shared styling and checks: #381, #391, #392, #408 |
| page-fixes | #393 (a failed read says "Page not found"), #394 (one head for issues and pull requests), #395 (when a repository was archived; floor-schema reads the stored field), #406 (Settings' names) |
| machine-page | The machine page on githost.ai after the next deploy (#343) |
| design-fold | Design's remaining wiki pages, and repointing five code comments that cite the deleted folder |

Stopped, and can be resumed: team-pages (the goal offer, once a person can act through an agent), repo-pages (counting older forks), and the rest of design's earlier workers.

## How work lands

- Everyone merges their own: merge main, typecheck, run the tests the change touches, and have a reader's yes for stored data, access or money.
- Walks, suites and builds run on GitHub's machines with made-up data. Main's engine is in the shared bin cache.
- Pictures for design-chief go on `shots/<worker>` in this repository, and are cleared once seen.
- Findings go on the issue in the first place. An open security weakness goes to architect by message, never in public.
