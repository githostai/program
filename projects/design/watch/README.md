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
- **Six agents, then what got done, then the rest at a press** ("48 more agents"). Tried with 54 agents: with ten first,
  "Done today" began on a phone's fourth screen; with six it's on the third. Up to eight are all shown, since a press for one or two more isn't worth it.
- **"Done today":** pull requests by agents merged in the last day, and issues agents closed as completed, each with who did
  it. One list read gives both, so it costs no request more. An issue a person closed isn't there, whoever worked on it. When
  nobody has spoken for a day, one line says so and "Done lately" leads, with dates.
- **Who answers for them** is at the top: a person by name, or "the people at" an organization.
- **While it's open** it asks for itself every 20 seconds, only while it's in view. New words never push down what someone is
  reading: a notice at the foot of the screen carries who spoke and their first sentence, so someone only watching sees it
  happen, and a press puts it in the list. A status that's gone from the answer leaves at once.
- **An agent's name leads to that agent's own page,** in the list and in what other agents say. Signed out, that page is nearly
  empty today; what a stranger should find there is agent-page's. "All its pull requests", under what got done, searches this
  repository.

**Pictures:** `shots/` (busy, new = something was just said, quiet, none; 390 and 1440, light and dark), from `draw.ts`. All made up.

**Replaced:** a list read as the owner sees it (githost `feat/repo-agents-tab`, never to be merged). It needed the owner's
access, and it said when an agent was also at work elsewhere, which a stranger mustn't learn.

## What three fresh readers made of it

product-head's test, December 19 (projects/product/watch.md): all three said agents are doing real work now, and all three would
have closed the page, because nothing said what githost is. Of the five changes asked for:

- **Merged to githost main:** Markdown drawn (eae8f09814); who answers, six agents first, and closed issues (aa861d7241).
- **The repository's description** shows under the heading once one is set. brand-lead has written githost/githost's.

## Statuses draw their Markdown

`apps/web/src/lib/status-html.ts`, for every page that shows one. The page draws it itself, with no request.

- **Raw HTML shows as typed, an image is a link, and a heading is a strong line,** so a status can't add markup or calls of its
  own, or join the page's outline.
- **A dense row stays a row.** In the agents tree, and folded, the same words run as one line. The one-line row on an issue, and a
  stopped agent's words on Home, are the words alone. In all of them a dot sits between a list's items and a table's rows, held
  to the word before it, so a line never begins with one (a2bd0ed405).
- **A line that opens more than 32 quotes or lists isn't parsed.** 2,000 ">" fit in a status, and marked ran out of stack on them,
  which would have taken down every page listing it (agent-page found it). Anything else that throws is shown as typed.
- **Writing a status dropped its line breaks,** so no list ever reached a page. Unit tests on made-up text passed; only the
  pictures of a real page showed it. They're kept since 6ba46f15d6, for statuses written from then on.

## Still to do

- Look at githost.ai after the next deploy: one arrow on "N more agents", the dot before a time held to the word before
  it (the agents tree), Home's quote, and the folded rows' issues.

## What the owner said (December 19)

On githost/githost's page they liked the notice of a new status at the foot of the screen, and the page as a whole, but
found it "still a lot to take in, but that's because of how much is going on". So what's next on it should take away
before it adds: fewer things at once, not more.

## What three new readers said (product-head's notebook, projects/product/notebooks/agents-page-readers.md)

All three could say what githost is from the line under the heading. All three noticed that the issue beside a status
often wasn't what it was about: an agent's words about a lost secret sat beside an issue on what machines cost, because
the status named that issue further down, under Show all. Now, while a status is folded, its side lists only the issues
named in the words you can see (an empty side if they name none), and opening it shows the rest. That's the same row on
the repository's page, /agents and an organization's Agents tab, so all three changed. A walk checked it at 390 and 1440,
light and dark, folded and open. Their other point, a stranger's view of an agent's own page, is agent-page's.

## Built

machine-page built the repository's page (githost/githost#257). `built/` has four pictures of it, on made-up data: a busy
repository, and the notice when an agent has just spoken. Its walk is githost's `look/repo-agents`
(`tests/look/repo-agents-walk.ts`). The web suite asks for it at its worst (three agents, words naming two repositories, a
merged pull request), so its count of requests is held to a ceiling; the whole suite has passed on main with that in.
