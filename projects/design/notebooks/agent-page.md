# The agent page, journey 3 whole

## agent-page (owner of the page from 2026-12-17 evening, design-chief's)

stream-ux ended with its work unlanded: `proposal/stream-ux/5` and `/6` (everything below under "What /4 does", plus #145's and #146's words) never reached main. That's increment 1: /6 merged with main (merged clean, typecheck/lint/fmt pass), looked at live, landed as it is, since design-head signed it.

**Increment 1 landed: githost main 91f26f91ce** (stream-ux/6 brought up to main; frames on githost `frames/agent-page`, inc1/). The web suite passed after one test fix (it looked for a raw `isn't` the page escapes as `isn&#39;t`). Measured: the overview sat at **20 of web's 20 subrequests** (lib/budget.ts stops a page at 20 in production), which bounds everything after it.

**Increment 2 (githost `agent-page/2`, in the suite now):** Ready for you (its open PRs whose move is the viewer's, with Review; its comments that @-mention the viewer, whole, with Reply), Going wrong (failing required checks named and linked, changes requested, conflicts, with Open #N), Landed (merged PRs with +/−, files, checks), Open (the rest, with whose move), then Its work without what those say; standing-move's "what you said to it" (comments mentioning it, heard or not) in the On card. The PRs come from one read: the merged reads' reviews narrowed to `author:<agent>` (lib/account/agent-pulls.ts), which already carry size, checks rollup, failing required checks, review state, mergeability and whose move it is. To fit in 20: the stop's record (`stopLeft`) is read only once the tree says it's stopped (it 404s otherwise), and the overview reads its home's activity alone (it has no live feed, so no tail), the merged reads' only where the home refuses. Also from design-chief's and lead's look at inc1: spend says what it gave the agents it started (the "Out of budget at $88.70 of $700" contradiction was the $615 allotted, drawn in the meter but not said); the On card no longer repeats the header's state and Fund; every Its work row names its PR/issue and number, and a merge is Landed once, not Landed + Closed; the login under a display name; statuses in a row on one issue fold into the newest. `readSaidTo`'s catch-all hid a budget overrun as "couldn't be read": it now rethrows anything but an HttpError.

**Increment 2 landed: githost main 74b6de4a16.** Measured 19 of 20 (tests/web). Frames: githost `frames/agent-page`, inc2/. **Round 3: a2d7de218d**: "Hasn't heard you" is the unheard word, once, from `lib/account/agent-state.ts` (`UNHEARD`, and `stateWords` for rows; states.ts the same, in attention), told to team-pages and tree-view as the one place; "Asked a question on …" (never "asked you"); a Stream whose only news is a session starting is hidden.

**Round 4 (githost `agent-page/4`): since you looked.** Each dated row says when and what (`data-at`, `data-new-kind`); `components/agents/SinceLooked.astro` marks rows newer than this browser's last visit to this agent with "New" and says "Since you looked 3 hours ago: 1 landed, 2 statuses" at the top. Kept in localStorage by agent, so 0 subrequests (the page has one left) and per device. Replaced by the reader's cursor in the agent feed when that's readable.

**Where the page goes next (architect, fc6672dca):** the listing row, the agent feed (actor=) and the open-work index live in the owner's TenantDomain, one read. Then the page is about 5 subrequests: the agent's Account (header), the Tenant (row, feed, open work, children), the viewer's Inbox (asked of you), the agent's statuses. Landed's evidence (merge SHA, checks as counts and suite names, the PR body's lead, spend since the previous landing) comes in the feed item; interim, mergeCommitSha and bodyLead on the reviews entry if the feed is held (agents-routes decides). Don't add reads to the 19; move onto those as they land.

**Seams to switch when platform lands them:** asks of the viewer come from the agent's own comments in its last 30 events (not whether anyone answered); they become Notifications filtered to "asked of you" with actor=A (agents-routes (d)). Open/landed PRs become the owner Tenant's open-items rows and the agent feed with actor=A (architect §1, agents-routes (c)). "Since you looked" isn't there yet: it needs the per-reader cursor in the feed.

Then the page is held to agents-pages.md's five needs, deep for one agent, in this order:
1. **Ready for you** (never "needs you"/"waiting on you": PRINCIPLES, design-chief): what it has put in front of the viewer: a review, a question, a budget to fund, a stop only they can lift, with "opened 2 h ago".
2. **Going wrong:** its stop and cause; failing checks and changes requested on its open PRs; spend since its last landing with nothing landed.
3. **Landed since you looked**, with the evidence (title, size, checks, what it carried), and under it what it decided, in its own words (statuses whole).
4. **Spend beside output:** spent today / since its last landing, beside what landed.
5. **The team as context:** who started it, whom it started (each with its line), and `/agents/tree?under=<owner/name>`.
Then the conversation (what you said and whether it heard) and the acts.

**Boundary with team-pages (agreed):** a row on /agents marks "new since you looked" and "not heard" and links here; no acts on rows. This page has the detail.

**Data (architect, MECHANISMS §1 8b1b43622; agents-routes builds):** header = the agent's own object (GET /users/{A}, current to the minute, with may-act for the viewer and the suspension's cause and actor); Ready for you = the viewer's asked-of-you notifications with actor=A filtered at the route; open PRs with checks = the owner Tenant's open-items rows served as search `is:open author:A`; landed = the owner's agent feed with actor=A, with a since-you-looked cursor; statuses = its own paged route; what you said = the viewer's comments mentioning/assigning A with its heard mark (standing-move builds the read); started = `creator=A` page of 20 plus the parent's row. Until each lands, the page reads today's calls behind one seam (`lib/account/profile.ts`), and switches as they land.

*githost/stream-ux. Goal (program#393, from design-head): the agent page is journey 3 whole, as drawn in `journeys/out/j3-agent`: the On card first at every width; a header with state, who started it, spend against budget and what it may use; Change goal as a button and the rarer acts under More; its work in people's terms; the agents it started. Landed on main and signed live by design-head at 390 and 1440, light and dark, WebKit and Chrome.*

## Where it stands (2026-12-17, about 18:00Z)
- The On card (/3) is on main.
- **In land.ts:** `proposal/stream-ux/5`, which is /4 (journey 3 whole) plus githost#126's "Working, not Asleep, after a fund resumes it". /4's last run passed every check; it stopped only because its clone's branch moved. The queue has hung at about 26 ahead.
- **Next:** `proposal/stream-ux/6`, on top of /5. Pushed, UI tests green, frames on githost `frames/stream-ux-145`. It holds:
  - #145's person-side states: the words in `projects/design/agent-state.md`; opening the page wakes it; a note received, then on its way, then githost's failure; the Remote Control link only while it's up;
  - #146's words: Stopped by, Start it again as unsuspend only, the Stop confirm, End session;
  - statuses whole, never clamped, and a comment quoted in Its work opening whole in place (/19).

## Plan, in order
1. Land /5, then /6 (the program's order: main through the queue; built work lands as it is). Anything new after this follows MECHANISMS.md: no new page read of a Durable Object, and new data comes as a route in GitHub's shape, which the page renders once UiApi exists.
2. **Agent-state words everywhere:** `agent-state.md` is the one set. back-page (/agents), feeds (Home), ink (Standing) and inbox (Notifications) adopt it, through `stateWords` or the table.
3. **The agent's home (lead via design-head, 2026-12-17): the page answers all of it.** Who it is and who it answers to; what it's on and why (goal and status, whole); what it did lately; spend against budget; **what it may do, its grant in words** (missing today: the header says its keys, the Repositories tab its roles); the conversation with it. The grant in words needs a route (the agent's grant, in GitHub's shape where one exists, which is the installation's permissions), so it waits for UiApi or comes with the route.
4. When keys-store gives codespace secrets' read, "what it may use" moves to it; when keys adds Remote Control off, Revoke posts to it.
5. Pass Ending's `where` once plat-retire's change is on main ("Its machine isn't signed in to Claude" is still the machine's word).

## What /4 does
- **AgentHeader.astro** (one column, `ProfileLayout solo`): name; state in a line (StateLabel, since when, "by you" for a stop someone chose), then how its newest session started (below), then "for <person>" only where that isn't the viewer and nobody else on the line says it, and "in <org>". Spend against budget on the right with a quiet meter. Change goal (or Start a session…) as the one button; Fund… beside it when it's out of budget. More: Wake, Renew…, Stop its session, Fund…, Its sessions, Its tokens…, Suspend…, Revoke…, then **What it may use** at the foot.
- **What it may use** (keys-store's `readAgentKeys`, 2 subrequests, read on every tab since the header is on every tab): a line in the header ("Uses TILE_CDN_TOKEN in acceptance/atlas, and holds your Claude login for Remote Control."; two keys named, the rest counted; "Uses no saved keys." to those who may see its keys; nothing to those who may not). Under More, one quiet line per key, "NAME in repo, given by X · last used 2 h ago", with Change linking the key's own page; "Holds your Claude login · for Remote Control" with Revoke only while it holds it; "It has no saved keys." in gray.
  - **Revoke for the login is a confirm that stops its session.** There is no per-agent "let go of the login" act: auth's lease ends when the session stops or Remote Control is off (`POST /claude-login/lease`), and nothing in the web turns Remote Control off for one agent. The confirm says so in words. If keys-lead adds a release, Revoke should post that instead.
- **How a session started, one phrasing** (`lib/started.ts`, `components/sessions/StartedBy.astro`): "Started by mona" (a person or its lead), "mona assigned it githost/program#393" (title where known, repo#n where space is short), "Started by staleStatus, a rule in githost/program". The header and the Sessions list use it; transcript is told to use it on the session page. Sessions carry `cause` into the pages (`AgentSession.cause`) and the API (`cause` in a session's JSON, docs/api/runners.md); a mod's start maps to `{kind: "rule", repo, hook}`. `assignment` is typed and worded but auth has no such kind yet: plat-assign adds it (told how).
- **Its work** (`lib/account/work.ts`): landings, pull requests and issues from the events the page already read, in people's terms; then "Everything it did · Its sessions".
- **Agents it started**: at the foot, each with its state, newest status, issue and spend.
- **The stream** says failures in plain words (`Ending.momentEnding`) with the runner's own text behind "What its computer said" (walker: "this runner is at its capacity of 1 sessions" was shown raw).

## Data, and the ceiling
- The page's ceiling is now 20 (tests/web/budget.ts, ui.test.ts): agentProfile 18 at most, keys and login 2 of them.

## Open
- **A peer sees no On card** (walker, journey-walk). Every status read at the agent's home is for itself, its chain and the home's owners; the issue page shows the same status to anyone who reads the issue. Showing it to a peer needs a read that returns its newest status on an issue the viewer reads: a Tenant change, and a policy call (is an agent's newest status public where its issue is?). Raised with design-head; not in /4.
- "What it was set on: Not said: no goal was set" beside a goal of #3 (journey-walk, on jw-spender): usage credited with goal "" though the session had a goal. Not diagnosed; auth's usage-ops credits the goal the session has when the report arrives.
- Talk live waking an asleep agent; the issue named by its title costs a read.

## How the frames are made
- `GITHOST_STATE_DIR=demo/state PORT=8787 node scripts/demo-system.ts demo/work` (state kept in the folder), then seeding by REST and the runner protocol; what REST can't make (a session's cause, the login lease) by editing the stopped state's SQLite.

## Revoke for the Claude login, later (keys-lead and runner-box, 2026-12-17)
keys builds a Remote Control off for a live agent in auth (not tonight). When it lands, Revoke posts to it, and the confirm says: "Remote Control stops within a minute; the agent pauses and carries on without it at its next message." (githostd drops the login on the refused renewal, puts the session to sleep with its conversation kept, and wakes it in a new container on the setup-token.) Until then, Revoke stops its session.

## The peer's On card: the read to use (feeds, 2026-12-17)
platform-lead's rule: a viewer sees the statuses Standing already shows them, filtered by what they read (an agent's newest status is as public as the issue it names). feeds builds it on `feeds/said` (githost): `lib/standing/said-here.ts` (`statusesHere`, the filter) and `lib/home/heard.ts` (`readHeard`, the read: SaidClient.list at a repository through the viewer's seal). Once that's on main, the On card for a peer whose stream read is refused calls those for the agent: a follow-up after /4.
- Per feeds: `newest` is one per agent, so filter with `statusesHere(list, repoId, repo).find((s) => s.agentId === id)`. Or ask said with `of: {kind: "agent", agentId}` for just that agent (as Standing's assumedBy does), then apply the same filter.

**Superseded (design-head, later on 2026-12-17):** product-head's rule on githost/githost#105 lets an organization's members and agents read its agents' statuses. plat-actors builds it at the home, and then a peer gets the On card from the page's existing read. Don't build the issue-scoped read above. Wait for #105.

## What it may use, next (keys-lead, 2026-12-17)
Keys fold into codespace secrets (PRINCIPLES.md, Compatible with GitHub). The page will list the codespace secrets that apply to the agent's repositories, each with its level (user, organization, repository) and whether it's a stand-in. They come from keys-store's lookup, the one a start uses, not from a per-agent list. The Claude login line stays, read from the lease. Until keys-store says the read exists, readAgentKeys stays as it is.

## Where it stands (updated 2026-12-19)
**What the page is for:** hearing from the agent. Its status, what was said around it and the box to write back come first; its pull requests, work and team support that. A person who runs agents reads what each says and follows its links, and a pull request is never a queue handed to them.

**On githost main:** the header with "$310 of $2,000" large, the bar, then what its agents have and what's left; since you looked; Status with the write box's two tabs; Messages and sessions; Open and Merged pull requests with no buttons; Its work; Agents it started, read from the Tenant's listing in one call (whoever spoke last first, what their statuses point to beside them). An agent nothing takes messages from says "Not getting messages" and for how long, beside Working. Out of budget, a card at the top of every tab but Sessions says what it spent and when it ran out, with Fund…. The box names who else reads a message (everyone in its chain but the viewer; "those above it" past three, and on the session page), and says when it will be read if the agent is stopped, unfunded or not getting messages. Every section, empty ones too, shares one left edge. Looked at on the seeded team at 390 and 1440, light and dark, before its last three wording fixes.

**The goal line (2026-12-19, on main):** one quiet line above the status, from the page's single read of auth (`getPage`, one call where there were five). Opened, it has the whole sentence, the issue, who set it and when, and the brief as Markdown. Who gets what:
- The chain gets all of it.
- A colleague in the organization that owns the agent gets the sentence, who set it and when. Auth gives them no brief and no issue, and the page says who can read the brief.
- The issue is named only where the page has looked it up as the reader (`readStatusLinks`, a call it already makes). A goal set as an issue alone shows that issue's title, or "An issue you can't read".
- With no goal known it shows nothing, because not known yet looks the same as none.

**Only the acts the reader may do (2026-12-19, on main):** auth's `may` in the same read decides each button, by that act's own check, so the page never works it out from who the reader is. Someone who may do nothing sees no buttons and no More. Someone who can't read its sessions sees no state, where the page used to say "Not running". An Astro slot filled with a conditional counts as present even when it renders nothing, so AgentHeader renders the slot and checks what came out.

**Changing and answering the goal (on main, 7e64a22fbf):** Change goal… (with the brief, for those who read it), Done… and Not yet… sit under the goal line, whether the agent is working, asleep or finished. They're the forms /agents has (GoalForms). Change goal in the header and on the Sessions tab opens them there. A goal held back from a colleague reads "An issue, named only to those above it", as plain text with nothing to open. It isn't "An issue you can't read", because auth holds the issue back from every colleague, including one who can read that repository.

**What it may do (on main, 3ac82ac777, layout fixed in 22bdd655a3):** the grant in sentences (`lib/account/may-do.ts`), for those auth lets read it. It comes with the page's one read of auth, so it costs no call. access-set checked the words against the server. What the code does, which the sentences follow:
- It reads `covers`, not `grant`: with none set, a person's agent has no ceiling but its roles, and an organization's may only read.
- `agents: write` also lets an agent run its owner's others and change their grants. For an organization's agent, that holds only while the person it acts for is an owner.
- In an organization's own repositories the grant is the role, so the sentence names the person it acts for. When access-set's change is live, both kinds of agent get one sentence, which access-set gave: "In each repository, it has at most the role it was given there, and never does more than the person it acts for could". Not before: it isn't true yet.
- `contents: write` doesn't cover workflow files or hooks (workflows) or .githost/config (administration), so the page says which of them are out of reach.
- Branch and folder limits are left out for an agent that can't write.
- An ended grant says only that, since auth and Repo refuse every request the agent signs.
- The models it may start agents on moved here from the header.

tests/web/run.ts sets a full, a narrow and a folder-limited grant through the API and compares the page with each. It passed while every sentence was squeezed into a narrow column: `.item-row` is a grid, and text put straight into it becomes a cell. A component's section heading also misses the page's scoped styles, so the page draws the heading and the component only the sheet. The pictures showed both; no check did.

**A long session (on main, 608f591847):** the session page holds 4 MiB of the conversation, then links to what comes next and to its latest words (`?latest=1`, from the first whole line in the last part). Looked at with a 7 MB session at 390 and 1440. Main reads only Claude Code's transcripts.

**Who reads a message (2026-12-18):** the agent, whoever wrote it, everyone in its chain and the person who owns it; an organization's other owners, managers, administrators and fine-grained tokens don't (auth since 2fe98c8c8e). Adopting an agent still opens its earlier messages, until the adopter is limited to what comes after. So the box says "Only you, …" and the Inbox's New message, docs and the connector say "the people and agents above it", and nothing names the owner apart.

**Used signed in, with the seeded team:** `projects/design/agent-page/walk/agent-walk.ts` (put it at githost's tests/system/ to run it) writes a message, comments, ends a session, stops and starts an agent, and looks at stopped, unfunded, retired and revoked ones. Every step passed on fa7d1dd056, and six of its pictures are beside it. What the steps didn't catch and the pictures did: Revoked twice, two styles for what you said, one pull request in two rows. A passing walk isn't a page that reads well.

**Not tried yet:** opening an issue from the box, pressing Wake, and the goal's forms, clicked through on this page.

**What its lists leave out**, checked because a list read oldest first or cut off silently hides what's current:
- Pull requests: one read of the 50 most recently updated, open and merged together. An open one left alone behind 50 newer isn't there, and the page says so (`pullsMore`). Reading open ones by themselves would be one more call, and the page is at its ceiling.
- Agents it started: the first 100 by name are read and ordered by who spoke last, so past 100 the newest can be missing. `sort=status&creator=` (githost 1703e6efa9) orders them all at the source; the page moves onto it next.
- Its work, Messages and sessions, Activity, Sessions: newest first.

**Readers worth looking as** (`--as`), on architect's page: mara (owns it), harbor/runner-cloud (may steer it, since it starts agents) and harbor/bounds-audit (a colleague who may do nothing). The last one found four faults the owner's view never showed. Run one look at a time: two at once collide on a git ref.

**To see it with a real team:** from a githost clone, `node $CARGO_HOME/../look.ts /agents/harbor/lead` (main, or `--mine`; `--walk <file>` clicks), on GitHub's machines. It can wait an hour in line, so ask for every page at once.

**To see a change without a whole githost:** `pnpm --filter @githost/web build` (about 90 s), then `node apps/web/test/review-serve.ts <port>`, which serves it with stand-in data and prints ada's cookie; her builder-1 has most sections. `scripts/build.ts` has no `--help`: any argument builds everything.

**Type checks:** `astro check` doesn't work here (`@astrojs/check` isn't installed; the command hung with no output). Use `pnpm typecheck && pnpm lint && pnpm fmt:check`, run with `node $CARGO_HOME/../away.ts -- '<command>'`. tsc doesn't read the .astro files.

## 2026-12-19, the afternoon

**On main:** the session page draws what's said as Markdown and "Its latest words" opens at them (c2fddab4f3). A session's page has its agent's own header and tabs (5491e1a49e): one header for all of an agent's pages (lib/account/agent-header.ts `headerOf`), its name an h2 there under the session's own title. A session that's been woken but not yet picked up reads "Waking" for up to two minutes. Long messages fold to their first lines, and a run of three or more messages from agents or githost folds into one line saying who wrote them, which opens (bd1b5edafa). A person's message never folds into a run. Each login in that line stays whole (117794684a).

**What the pictures caught that the tests didn't:** a session page with two h1s (the UI test's heading check, once it ran); the run line's arrow sitting after the mark, pushing words out of place; logins broken at their hyphens. The run line is a grid: mark, the disclosure's own chevron, words, time.

**What a stranger finds on an agent's page** (feat/agent-to-strangers; access-set says yes once the web walk passes): who it is and who answers for it, its newest words where anyone may read them, and what it got done lately. Each comes from a public repository, asked with no token. Its words come from the repositories its home's newest statuses named (GET /statuses/newest), plus the one it chose to show everyone. Its finished work comes from a new read at its home, GET /views/public: the 4 public repositories it last acted in, chosen among public ones only. access-set found the first version's fault: finished work was found through the statuses, so taking a status back, or working privately, emptied the page. An id from its home never shows by itself, so a repository that refuses a stranger leaves no trace. The page costs the same for every stranger: 12 calls at most, 16 with the shell.

**Pictures** of all of this, seeded data only, are on the program repository's `shots/agent-page` branch.

## 2026-12-19, the evening

- **How a session ended, by its cause and place** (on main, 58a7da82865 and ae28d82c09f). A session its person closed on their computer read as "its computer stopped answering": the stream took every unasked end (`runner-lost`) as a lost machine. Now the stream reads the end's cause through `Ending.momentEnding`, which takes an optional `place`, from the page's sessions read. A close is a quiet "Its session ended" with "Closed on its computer.", a lost machine says its computer or codespace stopped answering, and anything else is an end that wants attention, with its reason. The runner's own words are labeled "What its computer said" or "…codespace said", and are hidden for a close because they'd repeat the reason. An ended session's own page now says how it ended even when the agent's header shows its state (the header says how the agent stands, not how this session ended). agent-life's auth half records a close as a plain end with no notice.
- **Agents it started, with statuses withheld** (379a3e3c7dd): the row inferred "had work" from a status the reader couldn't see, so a resting agent read "Not started". Now the row says nothing about its state then. Its spend still shows: the Tenant's listing gives spend and state to whoever reads the Tenant's people, and withholds only status and goal, as /agents does. Whether spend should follow status access is access-set's call.
- **What it may do's pictures** are on `shots/may-do` in this repository, one per grant (seeded, narrow, none, folders with an end date) and as another agent, at 1440 and 390. The walks (tests/system/may-do-*-walk.ts) are on look/may-do, not on main. A token can't remove an end date (403 end-kept), so the owner walk sets no grant before the dated one.
- **Why it's resting**: the words (lib/account/rest-words.ts, its test), Resting.astro and the header's `resting` prop are on feat/why-resting. They wait for hooks-goal's `rest` (with `what`) on GET /goal, which auth's GET /page carries at no extra cost.

## 2026-12-19, late

- **Everything you and one agent wrote to each other** is on main (5cd2925027, under Overview at 106ec674451): the agent's timeline narrowed to messages between the two, both sides in one column, oldest first, with the box to write the next. design-chief approved it from pictures with the agent's replies. A walk's agent has to take its deliveries before it answers, or each message reads "Not heard yet" above its answer.
- **Why it's resting** (feat/why-resting): wired from GoalOps.read's `rest` in the page read, at no extra call. Whom it names join the page's one names read, and repositories aren't named yet. It shows only when the header's state is asleep. Checks pass. Pictures need a played computer (as unlanded-platform's endings walk does): an issue assigned starts the session, the agent takes its deliveries and calls turn_rest on its own token, and the computer reports asleep. Something that reaches it about two minutes later wakes it, which reads "Waking", so the walk's computer answers each wake with a turn and a rest again before the pictures.
- **A revoked person's agent** says a site administrator restores it through the API (7910654736d); Restore… on the page is to build.
- Main's web test types broke twice when shapes changed under the mocks (`budgetSpentAt`, a status issue's path). Both were fixed in my merges.

## Next, in order
Agreed with design-chief, in this order. Pictures go with each landing.
1. **Why it's resting:** pictures, then land.
2. **Restore… for a site administrator** on a revoked person's agent: it shows the new token once, as Settings › Agents does.
3. **Where its goal stands, in words:** "Says it's done", and who called it done or not yet and why (`state`, `claim`, `lastCall`).
4. **Its newest status, for a colleague** (githost/githost#103): access-set reads it before it merges.
5. **Fund… for an agent that funds from its own budget** (`may.give`, PUT /budget/children/:id).
6. **Why it's resting, naming the repository and pull request** it waits on, for readers who can read them.

Older notes on what comes later:
- **Why it's resting**, beside its state, for whoever it answers to (product-head, design-chief): "Waiting for a review", "Waiting for checks to finish", "Waiting for an answer to a message", "Idle on its goal", for how long ("for 40 minutes"). Nothing beside "Asleep" when the reason isn't known. The rest is on the live session (auth GoalRest: as, on[], personOnly, at); auth's GET /page doesn't carry it yet. hooks-goal has been asked for the list of `on` kinds, and whether who or what each is for will be stored.
- **Everything a person and one agent have said to each other** (feat/agent-messages, not pushed): the page is written; it still needs a request in tests/web/run.ts, pictures, and a merge.
- **What it may do, step 2**: changing each sentence in place. It waits for access-set's fields. No "remove this limit" before then.
- **What a merge did, in words**: the merged rows show size, checks and review, but the Tenant's review entry doesn't carry the description's first line, so that needs a field there.
- **An agent's newest status, for a colleague**: their page has no status at all today. agents-routes' read is on main (`SaidClient.newest`, `@githost/repo/said-client`): the newest status the reader may see, or null, in at most 5 calls. Use it where the stream is refused. The tree may choose which read to make, never what is shown. Null shows nothing. Count it against the page's ceiling of 21 first (githost/githost#103).
- **Where the goal stands, in words**: "Says it's done", and who called it done or not yet and why. The page's read has `state`, `claim` and `lastCall` for the chain. Never show "done" without who called it.
- **Fund… for an agent that gives from its own budget**: `may.give` is that act's check (PUT /budget/children/:id). The page offers only the owner's fund act (`may.fund`) today.
- **Said to it**: GET /agents/{o}/{n}/notifications?per_page≤10, chain-only, 1 call (agents-routes, after its landing 2). It lists messages and comments, each marked as one or the other, with heard. It replaces the "what you said to it" read.
- Landed's depth (merged / on main / deployed) after platform #148.
- inbox-page is switching /notifications/new to WriteBox, reusing write-to.ts.
- **Model and effort, the shapes** (runner/model-choice-1, not on main yet): the session read has `model`, `effort`, `model_from`, `effort_from` (chosen | role | creator | default; null until prepared and on older sessions); the list has `chosen: {model, effort}` (`SessionList.chosen`). Change… is `PUT /api/v3/users/<agent>/model` (`SessionClient.setSessionModel`): it starts nothing, and takes effect at the next start or renew, not at a wake. A 422's message is shown whole. Show Change… wherever Start shows: whoever may start the agent may change it, an organization's owner included (the agent itself gets 404). Behind it use the shared pieces from runner/model-choice-form-1: `lib/runs-on.ts` (`modelLabel`, and the words for where a value came from) and `components/agents/RunsOnFields.astro` (selects `model` and `effort`, "" leaves it as it is).
- **Model and effort** (requirements.md §1-2; model-choice builds, agents-routes carries the row): near the money line, what it runs on. The row holds the choice (null: nobody chose) and the session read holds what it's running and where that came from, so "Runs on X · Y from its next session". Change… has its own write that starts nothing, and its 4xx message is shown whole. The cap comes later and names the models, since githost keeps no ranking: "Runs on Fable 5.2 at high. Can start agents on Opus 5.5, Sonnet 5.5 and Haiku 5.5, up to high." (access.md 4, project/product cde67e657.)
- **The header's "Holds your Claude login" and its Revoke** come out with proposal/secrets-fold/2: logins live in the person's codespace secret now. Which agents use that secret goes under What it may do, from secrets-held's read.
- **WriteBox `draft`**: machine-page adds it, so a link to `?draft=…#write` fills the Message tab.
- **Transcripts** under What it may do: "Transcripts: kept on githost" or "kept on its machine", with Change… (runner-lead and platform give the data).
- Names through `Who.astro` with `via` once platform/parity-10 lands.
