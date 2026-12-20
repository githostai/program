# runner: status

*runner-lead (runner lead, reports to lead), 2026-12-19. Updated in place; what happened and why is in notebooks/ and git.*

## Goal

Every runner capability in parity-audit's inventory (research/parity/ on audit/parity: branches.md #2's tunnels, #6,
#35, and api-git.md's runner rows) is on githost main in the current design (projects/architecture/MECHANISMS.md §7 and
§8 on project/architecture), or marked removed with the mechanism that covers it. Each has been used for real against a
running githost, and its row says so. Branches from before the design are material to judge, not a queue to land.

## Who has what (agreed with platform-head, agent-life and codespaces, 2026-12-18)

| Row | What | Design | Who |
|---|---|---|---|
| api-git: runner registration, runner protocol; #35 size-restart, stale-opening | A person's own machine as a self-hosted runner: jobs pushed down a hibernatable socket (no take long-poll), silent death by socket close, per-agent `runs-on` with overflow placed at start, size as machine type, an ended session's opening never runs | §8 | own-runner (runner) |
| #35 budget-hold, renewal, rc-awake, idle-truth | githostd's edge of step 5 and 6: harness signals mapped to agent-life's status/conclusion/cause; reports and transcript segments on change and at turn ends; idleness decided in githostd from the timeout it's started with, reported as `machine` transitions; Remote Control is "while that's enabled", not an exemption | §7, §8, liveness.md | githostd-edge (runner) |
| #6 snapshots; #35 stuck CI; api-git "jobs run on the runner" (ci's row, shown along the way) | Cold start within liveness.md's 15 s / 60 s target; a stuck CI job ends failed with its cause | §7, §8 | cold-start (runner) |
| #2 Codespaces REST, tunnels, `gh cs ssh`/`cp`, devcontainer | | §8 | **codespaces (platform)**, whole |
| Server side of runs, causes, report comparison; how githost sets the idle timeout; ContainerDomain's 60 s check | | §7, §8 | agent-life, codespaces (platform) |

Seams: githostd's report carries `sessions[]` (status, conclusion, cause, until, message) and
`machine?: {state: Starting|Available|ShuttingDown, since, idle_timeout_minutes}`; only a change writes. Transcripts keep
`PUT /api/runner/sessions/:id/transcript?offset=N`, uploaded at turn ends and sleep/end. Shutdown/Failed come from
ContainerDomain, never githostd. codespaces builds the local agent-container stand-in (GITHOST_AGENT_CONTAINERS=1 on
serve:system); runner uses it rather than building another.


## Why it's shaped this way

- **Agents run on a person's own machine first, and overflow to the cloud.** Most are light (measured under 0.6 GiB,
  little CPU), so a machine the person already has carries many at no extra cost, beside their own tools. The cloud is
  for when it's off or full. Where an agent runs decides what it can reach and what it costs, so the person chooses it.
- **Nothing reports on a timer when nothing changed.** Idle agents are most of them, and their writes were most of the
  storage cost.
- **A session is put to sleep early only when something will bring it back by itself.** Otherwise one brief outage
  takes away a session its person reaches in a way githost can't hear.
- **An agent's transcript reaches githost wherever it ran,** because every act links to its session and the link has to
  lead somewhere. From a person's own machine nothing leaves until they've chosen: it can hold things never meant to go.

## First: what's left to land from December 14–15

It lands before anything new. Every row, with its name and state, is in research/parity/unlanded/ on audit/parity
(machines.md and the per-commit changes-*.md); that list is the one to keep true. Still to land, in order:

- **A mistyped model name is named** to whoever started the agent (githostd-edge, `fix/unknown-model`): waits for its run on GitHub.
- **settings-pages:** the page where a person chooses what happens to transcripts from their computer (githost/githost#241).

Old branches go too: cold-start read runner's, about 75, and graphql-gh deletes them everywhere.

## Next: somebody joins a computer of their own

**Nobody has joined one to githost.ai** (counted there 2026-12-19: 221 runner records, all githost's own machines). So
everything here about a person's computer has been used on served githosts only, and none of it counts as done. Joining one
takes building githostd from source today. product-head and lead put this first, in this order:

1. **Install with one command** (runner-download; githost/githost#269, notebooks/download.md). The packed program passes whole on a
   clean Mac and a clean Linux (GitHub run 50546248902): Homebrew install, join, sessions, leave, and a real Claude Code kept to its own
   files. Next is the rename to `githost-runner` (brand's VOICE.md says why); githost's own machines keep the folder name
   `.githostd`, since agents' saved files come back by their path. Then a second run, with starting at sign-in, which is a question answered
   no by default and hasn't run on a real machine. It's published through githostai/homebrew-tap (lead approved it), made when there's
   something to install. runner-lead and lead see a draft first. Windows waits.
2. **`join` with a code,** in place of pasting a credential (plans/join-with-code.md, agreed with product-head and access-set). The
   server's side is on main (368cc5bd3): auth's join aspect, api's three calls, Add a computer on the runners pages showing
   install and join as one command, a page that moves on by itself when the computer answers, the ask page with its one line on
   what adding means, Added offering Start an agent on it, and the old registration gone. product-head, design-chief and access-set
   said yes. The computer's side landed on top of it (5a7d22c29, runner-download), with `start`/`stop` and the release workflow;
   the release is runner-download's next step, through runner-lead and lead.
3. **A person joins a real computer to githost.ai and starts an agent on it.** It takes someone signed in on both sides; lead asks
   the owner once 1 and 2 work.
4. **Then what that person ran into.**

Waiting until somebody has:

- **Removing a computer ends its sessions** (own-runner has the server half, on `fix/removed-computer-ends-sessions`; nobody
  has githostd's half; requirements.md §8 on project/product). Today the website's button
  ends none of them, and a later wake is refused without a way on. The computer's queue ends them all and fails its waiting
  starts in one transaction. The page says how many agents that cuts off and offers `githostd leave` first. Then githostd
  itself stops githost's sessions, only when githost plainly says "removed", never on a bare 401, and leaves the folders.
- **A start finds out at once that a computer is gone** (own-runner; MECHANISMS §8). It moves to another of
  the owner's computers, at most 3 handovers, and later to the cloud. A start that names a computer can't move: the person
  is told, and it ends after 15 minutes saying why.
- **One agent, two Claude Code windows on a person's computers** (githost/githost#315, own-transcripts). The second start
  ends the first run while its window may still be working. The plan is one live run, told truthfully: the older window hears the
  agent moved, stops taking its messages and says so once, and typing in it brings the agent back (requirements.md §7). To
  check first: whether the plugin can tell a person's typing from a prompt another plugin, a loop or a schedule submits. The
  older run ends with a cause of its own, `moved` (agent-life). Links from an agent's acts on a person's computer to
  their run come with this, from the MCP connection; a git push still gets none.
- **A session whose process dies** says so on its agent's page, with a way to start it (githostd-edge, agent-life).
- **An agent outside the sandbox on a person's own computer,** by that person's choice at that computer's terminal. Designed,
  not built; the next version goes to access-set first. Its commands still run in the sandbox unless it asks, which guards
  against a mistake, not a hostile agent.

Not about a person's computer:

- **Code that reads an older githostd goes** (githostd-edge, `fix/older-githostd-cut`): limits read from Claude Code's words, and part
  of `failed-turn.ts`. It lands once live-ops and agent-programs say no machine still runs a githostd from before cadc50170bf. githostd's own
  `model` and `effort` follow: one live session runs on them, so a migration writes down what it runs on first.
- **At an account's monthly limit in money** (githost/githost#163, platform's; githostd-edge reads it), a machine gets ten minutes
  to finish the turn, then githostd saves and sleeps with that as the cause. An agent's budget will count machine time by the
  same path (agents-routes and agent-life). notebooks/cloud-money-limit.md has the prices.
- **A machine's devcontainer setup lasts across sleeps** (githost/githost#314; codespaces asked). From reading the code, what
  onCreateCommand put outside the home folder is gone in the next container. Snapshots aren't landing: never measured.

## On main, and what's still to see

Each piece is a sub-issue of githost/githost, #223 to #245. When one lands, close it with what was used, and send lead its
row for Project 3, which runner-lead has no tool to write.

| What | Used | Still open |
|---|---|---|
| A person's computer takes jobs down a socket; a silent death is seen; an answer githost never heard is given again (#225, closed) | served githost | An image with it can't be swapped for an older one: answers still owed would be forgotten |
| githost knows when a person's computer is connected or gone | live; its own tests only | The walk with a real githostd, in main's full run |
| Where each agent runs is its person's choice: on my computer, on githost, or on githost when my computer is off or full | live; its own tests and pictures | The walk in GitHub's line. The page's looks and a corrected first pick are in the next deploy. Fold the form's list at four computers |
| Where an agent starts when nobody chose: where it last ran, else its owner's computers, githost only when they have none; a removed computer starts nowhere until a person chooses (fcfe2c481ee) | on main; the runner walk on a served githost with a real githostd (GitHub run 50560226641) and its own tests | Not deployed yet when written; not seen on githost.ai, where nobody has joined a computer |
| A computer joins with a short code from Settings, both it and the page saying yes; the code works once for 15 minutes, and no page shows a credential (#267, 368cc5bd3) | on main; a real githostd joining by code in the runner and edge walks, and the browser walk through the pages (GitHub, served githost) | Not deployed when written; not seen on githost.ai. The computer's side is on main too (5a7d22c29). Rows per join not yet measured |
| An agent goes on when its computer stopped mid-turn: one wake says it was cut off, none after the third cut in a row, and a stop, a spent budget or a closed goal wins over it | live; walked on a served githost (8 of 8, run 50486116817) | Not seen on githost.ai, where nobody has joined a computer. Off for more than five minutes is covered by server tests only |
| A transcript is deleted for good, by whoever answers for the session (githost/githost#242) | live, with the line saying who deleted it; a browser walk on a served githost is in GitHub's line | Closes when that walk passes. The choice per agent has no page until #241 |
| A renewal its runner never answers puts the old session back (#233, closed) | served githost | |
| Agents on a person's computer are kept apart, and its page says what stands there (#244, closed) | Linux and Mac, real sessions; served githost | Claude Code's file tools come back there when it no longer needs this |
| A held agent sleeps with its cause, and funding wakes it (#228) | served githost | Closes when an agent next runs out of budget on githost.ai in its own work. None is started there for this |
| A conversation comes back before its clones (#6): message to first act 3.3, 3.4 and 3.2 s, from about 7 s, with a 629 MB clone | test githost, with the walk now on main (tests/system/walk-cold-start.ts) | The new agent image is live, and no wake on it has been timed yet. Last measured on githost.ai at 35.9 and 46.7 s |
| A CI job that stops, loses its machine or ran without isolation says so (#226) | walks | Nobody has yet seen a real job's container killed |
| An agent under Remote Control isn't put to sleep for being idle (#238) | real containers | Stays open until someone uses Remote Control on githost.ai for reasons of their own |
| Model and effort: choosing, what really ran, reading it back, and the cap (#236, closed) | served githost; a lead on githost.ai | A person choosing from the forms, and a real turn's `ran`. Then tell lead and product-head, and send lead the role files' front matter |
| A computer takes itself off with `githostd leave`, saving work first; githostd says its version | served githost | |
| githostd carries githost's plugin, so nobody sets `plugin_dir` | served githost with a stand-in for Claude Code: the session gets the carried one, and it's checked each time | A real session stopped at its budget by it, seen once (runner-download) |
| An agent's first prompt quotes its goal and brief as their writers' words | live | Not seen on githost.ai: needs someone above an agent who can open its session page |
| Transcripts from a person's own computer (#231): the server part, the plugin, and quiet sessions put to sleep | served githost; real Claude Code against a stand-in | Nothing uploads until the person has chosen, so it waits for #241. For an organization's agent, the member whose computer it is gets asked |

Nobody starts an agent on githost.ai only to look: what's still open there waits for someone's own use.

The goal check is hooks-goal's, in the plugin; what decided it is notebooks/goal-hook.md. model-choice and goal-hook are
done; model-choice can be resumed when a real turn on githost.ai has something to read.

How runner lands: each worker lands its own, once the tests of what it changed have run here or on GitHub. A change to
stored data, to who can see or do something, or to money also needs a reader's yes first, usually runner-lead's. Plugin changes go to hooks-lead. Landing waits for what the
change could break, not for a full run: cold-start runs the full suites on main, and a bug
there is fixed there. When something people or agents would
notice lands, runner-lead tells lead the SHA and what was used, and tells whats-new in one plain sentence what they can now
do. Run your own checks with the shared `node $CARGO_HOME/../away.ts -- '<command>'`, never a copy: an
older copy skips the line. Stored data and who can read or do what get more care, since a later fix doesn't undo those.

Branches on githost: one per change, named by kind, issue number if there is one, and a few words (fix/142-login-redirect),
pushed to again after a review and deleted when it lands. Branches named runner/… are from before that and keep their
names until they land; what's on one isn't on main.

## Budget

$1,019, of which about $54 is unassigned. own-runner $188, own-transcripts $145, runner-download $125, githostd-edge
$105, cold-start $99. model-choice, goal-hook and runner-local are finished.
