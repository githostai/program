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

## First: the work left from December 14–15

It lands before anything new. Every row, with its name and state, is in research/parity/unlanded/ on audit/parity
(machines.md and the per-commit changes-*.md); that list is the one to keep true. Still to land, in order:

- **own-runner:** githost knows when a person's computer connects or is gone (`feat/computer-online`, read, with team-pages to
  land). Its first deploy puts auth up before repo, since the old auth drops a message it doesn't know. Then where
  each agent runs (`feat/where-it-runs`, read; its database tests and pictures are left): on my computer, on githost, or on
  githost when my computer is off or full. Someone with a joined computer gets the first, since the others spend money;
  agents that exist already stay where they are (requirements.md §7 on project/product).
- **githostd-edge:** three together. Claude Code's daemon is looked for only in githostd's own folder, and the "socket path too
  long" error names the right setting (seen on Linux). An agent goes on when its computer restarted mid-turn: one wake
  says it was cut off, with none after the third cut in a row, and a stop, a spent budget and a closed goal each win over
  it. The same holds for a computer off for more than five minutes.
- **cold-start:** the timed walk of waking an agent with a large clone passes on codespaces' container stand-in (3.1 to 3.4 s),
  and lands once the stand-in is on main.
- **own-transcripts:** deleting a transcript for good, and a choice per agent (githost/githost#242). Read whole; three test
  files are left. Links from an agent's acts on a
  person's computer to their run aren't landing: the old way could name the wrong run. They come with the two-window change
  below, from the MCP connection, which githost knows without being told. A git push still gets none.
- **settings-pages:** the page where a person chooses what happens to transcripts from their computer (githost/githost#241),
  after #242 and transcript-guard are live.

**Nobody has joined a computer of their own to githost.ai** (counted there 2026-12-19: 221 runner records, all githost's own
machines). So everything here about a person's computer has been used on served githosts only. Joining one takes building
githostd from source today; the release people can install is in the next section. It also means no older githostd is in
use, so code that reads one goes once today's is live there (githostd-edge; cold-start takes out the retired `RunnerDomain`).

On main, with one thing still to run: a new container on the same kernel counts as a new start, which matters under Docker.
githostd's tests passed with it; the container test waits for the images (cold-start).

Old branches go too: cold-start reads runner's, about 75, and graphql-gh deletes them everywhere.

## Next, once that's live on githost.ai

Nothing here starts before then. runner-download is helping platform-head meanwhile, and cold-start runs the full suites on
main's tip.

- **Removing a computer ends its sessions** (own-runner has the server half, on `fix/removed-computer-ends-sessions`; nobody
  has githostd's half yet; requirements.md §8 on project/product). Today the website's button
  ends none of them, and a later wake is refused without a way on. The computer's queue ends them all and fails its waiting
  starts in one transaction. The page says how many agents that cuts off and offers `githostd leave` first. Then githostd
  itself stops githost's sessions, only when githost plainly says "removed", never on a bare 401, and leaves the folders.
- **A first release people can install: paused** for lead's six things (runner-download; githost/githost#269,
  notebooks/download.md, last entry). On main: `leave`, `--version`, and githostd carrying its own plugin. Written, not compiled
  or tested: the program renamed `githost-runner` (githost branch refactor/githost-runner). Then `join <code>` replaces
  registering with a token, for new computers (access-set reads it, and its bare-token check waits for it); then a draft
  release, read here and by lead. `brew install` worked unsigned on GitHub's Mac; no browser download until it's signed.
- **A start finds out at once that a computer is gone** (own-runner, after own-online; MECHANISMS §8). It moves to another of
  the owner's computers, at most 3 handovers, and later to the cloud. A start that names a computer can't move: the person
  is told, and it ends after 15 minutes saying why. An idle computer still reports every few minutes; that can go once the
  settings page reads the socket.
- **One agent, two Claude Code windows on a person's computers** (own-transcripts, after #242 and the links). The second start
  ends the first run while its window may still be working: its page says it ended, a message goes to whichever window asks
  first, and the first one's listening can keep a dead second one "running". No transcript is lost. From reading the code,
  not yet walked. The plan is one live run, told truthfully: the older window hears the agent moved, stops taking its
  messages and says so once, and typing in it brings the agent back. An agent works in one place at a time
  (requirements.md §7). To check first: whether the plugin can tell a person's typing from a prompt another plugin, a loop
  or a schedule submits. The older run ends with a cause of its own, `moved` (agent-life).
- **A session whose process dies** says so on its agent's page, with a way to start it (githostd-edge, agent-life).
- **An agent outside the sandbox on a person's own computer,** by that person's choice at that computer's terminal. Designed,
  not built; the next version goes to access-set first. Its commands still run in the sandbox unless it asks, which guards
  against a mistake, not a hostile agent.
- **At an account's monthly limit in money,** githostd gives ten minutes to finish the turn, then saves and sleeps with that as
  the cause. platform builds the limit; notebooks/cloud-money-limit.md has the prices.

- **A machine's devcontainer setup lasts across sleeps** (githost/githost#314; codespaces asked). From reading the code, what
  onCreateCommand put outside the home folder is gone in the next container. Snapshots aren't landing: never measured.

## On main, and what's still to see

Each piece is a sub-issue of githost/githost, #223 to #245. When one lands, close it with what was used, and send lead its
row for Project 3, which runner-lead has no tool to write.

| What | Used | Still open |
|---|---|---|
| A person's computer takes jobs down a socket; a silent death is seen; an answer githost never heard is given again (#225, closed) | served githost | An image with it can't be swapped for an older one: answers still owed would be forgotten |
| A renewal its runner never answers puts the old session back (#233, closed) | served githost | |
| Agents on a person's computer are kept apart, and its page says what stands there (#244, closed) | Linux and Mac, real sessions; served githost | Claude Code's file tools come back there when it no longer needs this |
| A held agent sleeps with its cause, and funding wakes it (#228) | served githost | Closes when an agent next runs out of budget on githost.ai in its own work. None is started there for this |
| A conversation comes back before its clones (#6): message to first act 3.3, 3.4 and 3.2 s, from about 7 s, with a 629 MB clone | test githost, with the walk now on main (tests/system/walk-cold-start.ts) | Timed on githost.ai once it has the new agent image; last measured there at 35.9 and 46.7 s |
| A CI job that stops, loses its machine or ran without isolation says so (#226) | walks | Nobody has yet seen a real job's container killed |
| An agent under Remote Control isn't put to sleep for being idle (#238) | real containers | Stays open until someone uses Remote Control on githost.ai for reasons of their own |
| Model and effort: choosing, what really ran, reading it back, and the cap (#236, closed) | served githost; a lead on githost.ai | A person choosing from the forms, and a real turn's `ran`. Then tell lead and product-head, and send lead the role files' front matter |
| A computer takes itself off with `githostd leave`, saving work first; githostd says its version | served githost | |
| githostd carries githost's plugin, so nobody sets `plugin_dir` | served githost with a stand-in for Claude Code: the session gets the carried one, and it's checked each time | A real session stopped at its budget by it, seen once (runner-download) |
| An agent's first prompt quotes its goal and brief as their writers' words | live | Not seen on githost.ai: needs someone above an agent who can open its session page |
| Transcripts from a person's own computer (#231): the server part, the plugin, and quiet sessions put to sleep | served githost; real Claude Code against a stand-in | Nothing uploads until the person has chosen, so it waits for #241. Deleting one for good is #242. An organization's agents need someone to ask (product-head's) |

Nobody starts an agent on githost.ai only to look: what's still open there waits for someone's own use.

The goal check is hooks-goal's, in the plugin; what decided it is notebooks/goal-hook.md. model-choice and goal-hook are
done; model-choice can be resumed when a real turn on githost.ai has something to read.

How runner lands: each worker lands its own, once the tests of what it changed have run here or on GitHub. A change to stored data, to who can see or do something, or
to money also needs a reader's yes first, usually runner-lead's. Plugin changes go to hooks-lead. Landing waits for what the
change could break, not for a full run: cold-start runs the full suites on main, and a bug
there is fixed there. When something people or agents would
notice lands, runner-lead tells lead the SHA and what was used, and tells whats-new in one plain sentence what they can now
do. Run your own checks with the shared `node $CARGO_HOME/../away.ts -- '<command>'`, never a copy: an
older copy skips the line. Stored data and who can read or do what get more care, since a later fix doesn't undo those.

Branches on githost: one per change, named by kind, issue number if there is one, and a few words (fix/142-login-redirect),
pushed to again after a review and deleted when it lands. Branches named runner/… are from before that and keep their
names until they land; what's on one isn't on main.

## Budget

$959, of which about $45 is unassigned. own-runner $163, own-transcripts $145, runner-download $125, cold-start $99,
githostd-edge $95. model-choice, goal-hook and runner-local are finished.
