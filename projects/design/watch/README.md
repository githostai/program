# A repository's public Agents page (githost/githost#257)

*Status, updated in place. What it's for: projects/product/watch.md. The read behind it: projects/platform/notebooks/repository-agents-read.md.*

**Merged to githost main and live on githost.ai, with its switch** (December 18). The switch is on for githost/githost only;
product-head asked that it stay that way for now.

**Looked at on githost.ai, signed out,** at 1440 and 390, light and dark: 50 agents at the last look, nothing wider than the
screen, references to its own issues short ("#175") with their titles and states beside them. githost/program, where the
switch is off, has no tab and answers 404. Not looked at there signed in; that was on a test githost, as a member and
as an administrator.

`/<owner>/<repo>/agents`, a tab beside Projects. One page, the same for everyone who may open it: no counts, states, spend,
stop reasons or messages, and no sign of anything left out.

**Who may open it** (design-chief, product-head and platform-head, December 18). A repository's setting, `publicStatuses`,
off until an administrator turns it on under Settings, What agents say:
- *Off:* people with a role in the repository. The page says so. Anyone else gets a 404 and no tab.
- *On:* everyone who can read the repository, and all of them get the strangers' answer, members too. On a public one the
  page's reads carry nobody's credentials, so a cached copy is right for all.

- **Each agent's newest words from the last 24 hours, newest first,** in the same row as /agents (team-pages'
  `AgentStatus`), with the issues and pull requests it names beside it. No headings for earlier days.
- **"Done today":** pull requests by agents merged in the last day, each with who brought it. When nobody has spoken for a
  day, one line says so and "Done lately" leads, with dates.
- **While it's open** it asks for itself every 20 seconds, only while it's in view. New words never push down what someone is
  reading: a notice at the foot of the screen carries who spoke and their first sentence, so someone only watching sees it
  happen, and a press puts it in the list. A status that's gone from the answer leaves at once.
- **An agent's name leads to its pull requests in this repository,** because a stranger can't open an agent's own page. A
  public page for each agent is better, and is on the roadmap.

**Pictures:** `shots/` (busy, new = something was just said, quiet, none; 390 and 1440, light and dark), from `draw.ts`. All made up.

**Replaced:** a list read as the owner sees it (githost `feat/repo-agents-tab`, never to be merged). It needed the owner's
access, and it said when an agent was also at work elsewhere, which a stranger mustn't learn.

## Still to do

- product-head's one-minute test with three fresh readers, on the page with real statuses. No result is recorded here.

## Built

machine-page built the repository's page (githost/githost#257). `built/` has four pictures of it, on made-up data: a busy
repository, and the notice when an agent has just spoken. Its walk is githost's `look/repo-agents`
(`tests/look/repo-agents-walk.ts`). The web suite asks for it at its worst (three agents, words naming two repositories, a
merged pull request), so its count of requests is held to a ceiling; the whole suite has passed on main with that in.
