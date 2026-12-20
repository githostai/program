# Step 5, an agent's life: notebook

*agent-life (platform), started 2026-12-17. The design is MECHANISMS.md §1 and §7 on project/architecture; the
requirement is requirements.md §1 and §7 on project/product. The earlier plan, plans/agent-life.md here, is still
worth reading for its causes table and the githostd boundary. This notebook holds what the code showed, what was
measured, and what was decided. Newest first within each part.*

## Where it stands (2026-12-18, evening)

**On main:**
- **Retire** (76dc447f08): retiring a person answers 404, retiring again answers as the first time, REST's events carry
  `handed_from`, and the creator hears of each item plus one notice that sums it up. What the creator couldn't be given is
  counted in a table of its own, `HandBack` (aspect `hand-back`). The same landing keeps what's spent on a goal its
  repository refuses under that goal.
- **The goal record and a turn's end** (157f1d3365): below, with the rows measured.
- **A limit that had already reset** when githost heard of it wakes the agent a minute later (same landing).
- **Stopping under GitHub's names** (same landing): `PUT/DELETE /users/<agent>/suspended` with `reason`,
  `POST …/sessions/<id>/cancel`; MCP `cancel_session`, `suspend_agent`, `unsuspend_agent`.

**Written, not on main:**
- `goal-listing`: the goal, its claim and its last call on the owner's listing row (fact `account/goal`, aspect
  `listing-goal`). Read as `held` on the row, withheld with the status. agents-routes writes what reads it.
- `one-causes-table`: packages/lib/src/causes.ts is the one table of causes; the Claude-named ones are gone.
- `platform/agent-life-1` (a runner's unchanged report writes nothing), in the train.

**Not walked on a page by anyone yet:** the retire notice, an agent's goal, and a runner's "last seen" and disk once
agent-life-1 is in.

**Next, in order:** land those two; run transitions, on top of Home's landing, which changes the same functions of
session-ops.ts; the transcript append's third row; parity rows #9, #18 and #19.

## The goal's rows, against its budgets

Counted for a whole request at the agent's Account, past what any request there reads (goal.test.ts asserts them):

| Act | Budget R/W | Measured R/W | With `account/goal` |
|---|---|---|---|
| set | 10/6 | 23/14 | 34/16 |
| claim | 15/4 | 13/5 | 23/7 |
| call | 30/8 | 27/14 | 38/16 |
| a plain turn ends | | 0/0 | 0/0 |
| a rest | 3/1 | 2/1 | 2/1 |
| the same rest again | | 2/0 | 2/0 |

Set and call miss their write budgets because of the audit entry: 12 of the 14 rows, as for every audited act
(notebooks/rows.md, "What an audited act writes"). The goal's own rows are 2. The budgets stay as they are. Claim is one over, for
its queued message. The fact adds 2 W wherever the goal changes, and the reads that go with it.

## Landing without land.ts: what was missed

- **The source scan.** Typecheck, lint, format and tests all passed, and main still refused every landing afterwards,
  because only `node scripts/gate.ts --preflight` runs scripts/sources.ts, which refuses lint directives. Run the preflight too.
- **The suites of every app whose files change,** docs included: web's tests read docs/api and check each address they
  name, and api's unit tests were not run on the retire change, which left one red on main.
- **Searching for a renamed address** by its whole path misses callers that build it from parts (`${sessionsPath}/…/stop`).
  Search for the last segment alone as well.

## A turn's end, at the agent's Account

Only the agent itself may say either.
- `POST /goal/turn {nudged: {usedTool} | null}` answers `{goal: {sentence, issue, version, state} | null}`. A plain turn
  writes no row. A nudge is counted for the live session (GoalRest), and an idle goal goes back to working.
- `POST /goal/rest {version, as, on, personOnly, wakeAt}` (wakeAt in ms) answers 204. The rest is one JSON column in
  the goal aspect's GoalRest, a row for each session, since nothing queries inside it. Said again unchanged it writes nothing, so its
  `at` is when it began. Idle and stalled move a working goal to idle and tell whoever set it. Another version of the
  goal changes nothing.
- **wakeAt** isn't `waitsUntil`: ending.ts reads any `waitsUntil` as a Claude usage limit. It queues `session/rested`,
  whose message id the rest keeps, so a newer rest deletes it. It wakes only an asleep session; a running one still has
  the harness's timer. A spent budget drops the wake, because funding the agent wakes it. On a usage limit, the limit's
  reset wakes it.
- **Assumed, not checked:** an idle agent that takes another turn and stops again is worth telling the setter about
  again. If two agents end up answering each other's notices, that's the place to look.

## Promised to others, not built

- **A harness that died** (runner-lead, githostd-edge): githostd will report it as `harness-failed`. The causes table needs
  that row, and the agent's page should say it stopped, why, and offer a wake, for every agent. One wake by itself, under
  Remote Control only, if githostd-edge finds that a crash can be told from a person ending the session in the app.
- **agents-routes**, with the run transitions: an optional `about: {kind, id}` on a run (the repository of a failed fetch,
  once githostd sends it as a field), and the cause waiting-for-answer, after an hour resting on a person alone, with
  one message to the supervisor.
- **Transcript append:** 3 W on main against a ceiling of 2, measured by githostd-edge on a served githost. The rows are
  the part, the Transcript row and TranscriptTail. The tail could be columns on the Transcript row, if its other
  readers don't then carry the bytes; its migration has to carry the stored tails across.

## For whoever leads the runner side next

githostd's edge in this step is mine while runner's lead is away. Nothing in githostd changed in landing 1. The fix was
all on githost's side: githostd keeps sending its whole report every 60 s, and githost now compares it with what it
holds. Still to do in githostd for this step:
- transcripts: upload at turn ends and at sleep/end, not every 30 s inside a long turn (`upload_transcript_due` in
  runner.rs);
- the typed run fields (status, conclusion, cause, message), in place of free-text `why`
  (plans/agent-life.md, "The boundary").

**githostd's three tests that fail on macOS pass on Linux.** Run 2026-12-17 in the `githost-agent:box` image (aarch64,
cargo 1.98.1) at main 065e6edd98, with `cargo test -p githostd --locked -- <names>`: 3 passed. The tests are
`machine_door::tests::a_shell_answers_and_hangs_up_with_its_socket` and the two login-lease tests in `runner::tests`.
So the failure is macOS-only.

## Landing 1: the runner's report

**What the code did.** githostd POSTs `/api/runner/report` every 60 s to RunnerQueueDomain (apps/repo). `reconcile`
in sessions-ops.ts:
- passed each session's `native_id` to `moveSession`, whose "no change" test was `state same && nativeId ===
  undefined`. A report always carries the native id, so every session "moved": an `UPDATE sessions`, an outbox row, an
  alarm, then a queue message to the agent's Account, whose `/session/moved` advanced its seq and rewrote the session
  (12 W per session);
- rewrote the runner row (`seen_at`, `disk_free`, `budgets`) every time;
- deleted and re-inserted every folder row every time.

**What it does now.**
- A session moves only on a new state or a new native id. A Remote Control link was already compared.
- What a report says of the runner (when it was heard, disk free, folders) is held in `context.heard`, in memory. The
  minute's report keeps the object alive, so memory is current while the runner is. The view and `context.entity`
  read memory over the stored row.
- The stored copy is written only when it would mislead once the object is gone: on the first report since the object
  started (1 per wake), a change of `budgets`, disk free moved by 1 GiB, a folder by 256 MiB or a tenth, or a change
  in the folder set.
- The untaken-start check (`jobs/untaken`) used stored `seen_at` to say "in touch". An object started within
  IN_TOUCH_MS that hasn't heard a report yet now waits rather than failing the start, because what it heard before went
  with its memory (a deploy, say).

**Measured** (rows-actions.ts, "runner report, two sessions unchanged", mean of 3):

| | R | W | reached |
|---|--:|--:|---|
| main 065e6edd98 | 1,877 | 34 | Account `/session/moved` ×2, `/runner/verify`, RunnerQueue `/report` and alarm |
| landing 1 (on main 884a0e5a04) | 669 | 0 | `/runner/verify`, RunnerQueue `/report`: no Account call, no alarm |

The vitest case "writes nothing for a report that changes nothing, and shows what it heard"
(apps/repo/test/runner-queue-domain.test.ts) counts the rows its reconcile writes: >0 for the first report since the
object started, then 0 for the same report, and 0 for a disk and folder that moved a little.

**Not yet at the ceiling.** The ceiling is ≤3 R. Nearly all of the 669 is the floor every invocation pays: `/runner/verify` in
Account and the RunnerQueue entity read. That is step 3's work (floor-queue). The reconcile reads a row per
session and a jobs lookup per session. Holding the live sessions in memory, as the folders are now, would take those
to 0.

**Assumed, unchecked:**
- A RunnerQueue that receives a request every 60 s stays in memory. If Cloudflare evicts it sooner, each wake costs 1–3
  W (the first report writes), which is still far under 12 W a minute.
- Nothing outside the runner pages reads `disk_free` or folder sizes from storage.

**Other writers seen while here, not changed:**
- `jobs/take` writes `asked_at` on every poll (1 W). The engine's silence check reads it. That's step 6 (jobs pushed
  down the socket).
- A container's place lease (`renewPlace`) writes near the end of each lease. That's step 6 too.

## The state shape, agreed with agents-routes (2026-12-17)

The listing row's API fields:
- `suspended`: null | {at, cause, by, reason}. `reason` is the person's own words, beside the cause.
- `run`: null | {id, status, conclusion, cause, until, message, since}. status is GitHub's
  queued|in_progress|waiting|completed, and asleep is `waiting`. conclusion is set only when completed.
- `unreachable`: null | {cause, since}, which is not a run state.
- `machine`: null until step 6.
- Working/idle is never on the row.

Until the run row exists, agents-routes maps today's compact state:
- starting→queued; running→in_progress; asleep→waiting; stopping→in_progress; ended→completed;
- the conclusion and cause come from the moment's why: stopped→cancelled/suspended, retired→cancelled/retired,
  renewed→cancelled/renewed, revoked→cancelled/revoked-above, a failed start→failure/start-failed,
  runner-lost→failure/machine-lost, and anything else→success.

I owe them a pure function for that mapping, with the fields the push carries.

## Transcripts: who may read (the owner's rule, agreed with transcript-guard 2026-12-17)

- An agent's session transcript is never publicly readable, on any surface, whatever the repository's visibility.
- Readers: the agent itself, its owner and the chain above it. requireReader also lets in an org owner and a deputy;
  transcript-guard counts those as the owner's side and has raised them with platform-head.
- A refusal reads exactly like a session that doesn't exist: same status, same body.
- A session title drawn from the transcript counts as transcript.
- In R2: keys aren't guessable and never appear in an answer. Every read goes through the run's object, which checks
  the chain. A download link is short-lived and signed, minted only after that check.
- transcript-guard's system test holds this. Run it on every transcript landing.

## Also taken on (platform-head, 2026-12-17), after the run transitions

Parity rows #9 (suspension in GitHub's form: PUT/DELETE /users/:agent/suspended), #18 (small lifecycle fixes from
plat-retire's fund-form-1, ending-where-1 and budget-error-1) and #19 (plat-watch's stalled agent, judged against "a
silent death noticed within 5 minutes, no heartbeat"). Outcomes go to parity-audit, one line each; platform's workers
don't edit audit/parity.

Causes table: inbox-page lands theirs in apps/auth/src/session/ending.ts ({asked, words, act} per cause). Step 5
moves it to packages/lib/src/causes.ts and extends it (where it applies, the conclusion it implies, audited, what
lifts it). There is never a second list.

## Retire's api/2 failures (fixed on githost branch platform/agent-life-retire)

- A person's login on `POST /users/:x/retire` got 405 because the route matched only `owner/name`. It's 404 now.
- Retiring again got 404 because api's lookup was live-only, though auth's retire already answers a repeat as the
  first. The lookup now goes through the directory with retired agents included (also one subrequest fewer).
- `handed_from` was missing from REST's issue events. packages/rest eventShape now gives it on every event whose data
  carries handedFrom.
- The creator wasn't notified of items handed to it when it did the retiring itself, because the hand-back acts as the
  creator and notifications skip their actor. notify-recipients now tells the named account when the event is a
  hand-back (`handedBack`).
- That alone told the creator of the pull request only, not of the issue or the review request. Two things met in the
  creator's Inbox. Retiring passes the agent's own unheard lines to its heir (inbox/heir/handoff-ops.ts), so "assigned"
  was already pending there. Then the hand-back's removal event, done as the creator, sent them a look (the actor's own
  act reads their thread), which read the pending line before it settled into a thread. The assignment after it changed
  nothing, so nothing was ever shown. The pull request had only an addition, so no earlier line to read. notify-record
  now sends no look for a hand-back: the heir hasn't seen the item.
- The handoff also passes on an unheard line about an item since closed (the test's #4). Left as it is: the agent was
  never told, and its heir answers for it now.

## The goal and its calls: one shape for four readers (settled with agents-routes, 2026-12-17)

The readers are agent-page (an agent's goal and history), team-pages (/agents' "Called done"), home-feed ("claims
waiting on my call"), and the call write itself. MECHANISMS.md "The goal" is the design.

**In the agent's AccountDomain (the record; agent-life):**
- `goal`: {sentence, body (Markdown ≤64 KB), issue {repository "owner/name", number} | null, state, set_by, set_at,
  setter_goal {sentence, issue} | null, version}, or null when it has none.
  - `state`: `working` | `says_done` | `idle`. `idle` means idle on its goal with nothing pending.
- History, newest first, one row per act: {kind `set` | `claim` | `call`, at, by, …}.
  - A set carries the goal as set.
  - A claim carries evidence [{kind `pull_request` | `check_run` | `deployment` | `comment`, ref}], at most 5.
  - A call carries verdict `done` | `not_yet`, reason (Markdown), the evidence as it stood, and overrules (the call it
    overrode, or null).
- API routes:
  - `GET/PUT /api/v3/users/{owner}/{name}/goal`
  - `GET …/goal/history?per_page≤100&page` (paged)
  - `POST …/goal/claim {evidence}`
  - `POST …/goal/calls {verdict, reason}`, which only its supervisor or anyone above it may make.
- The supervisor is whoever set the goal: its creator or an account above it.

**The fact, on the account stream, on change only:** `account/goal` {state, sentence, issue, set_by, set_at,
supervisor (account id), claim {at, evidence} | null, last_call {verdict, by, at, reason_lead (first line, ≤280),
evidence ≤5} | null}. It's recorded on a set, a claim, a call and on going idle, and costs ≤4 W at the Account, like
any stream fact.

**On the listing row in the owner's Tenant (agents-routes):**
- Fields: goal {sentence, issue, state, set_at}, last_call as on the fact, and claim. The ingest is the row update
  (1 W) plus at most two partial-index entries.
- "Called done": `GET /user/agents?sort=called&since=&below=` reads the index (called_at, account_id) WHERE last_call
  IS NOT NULL, newest first. With below=, it reads at most 500 entries per request and hands back a cursor.
- Home's claims waiting on me: the index (supervisor_id, claimed_at) WHERE state = 'says_done'. That's one range per
  Home, bounded by the claims actually waiting.

**Order (platform-head):** after agents-routes' landing 2, alongside agent-life-1. It's on the critical path, since
supervisors calling goals met is how the program judges work.

## 2026-12-18, evening: why it stopped, goals at the owner, and schedules after a retirement

- **`cause-names` is on main (702dcb7b1d).** limit, credential and turn-refused replace three names that were Claude's.
- **An asleep agent's pages didn't say why it stopped** (transcript-guard found it). The session page read "nothing for it to do
  now" and the agent's badge "Done for now" after a refused turn, while REST said why. The pages never read the session's
  ending. Branch `asleep-says-why` has both read it. On a limit, the page no longer sends a wake as it opens: it would be
  refused again.
- **A new event and a deploy:** an owner's Tenant still on old code counts an event it doesn't know as delivered, so it's never
  sent again (live-ops saw it as the wiki went live). Whatever adds an event for the listing needs an ask of every agent after
  it, and that ask has to wait until the Tenants have the new code. `goal-listing` brings `agents/16` for this, and
  agents-routes' wait before asking goes with it. Until that ask has run, a missing `held` means "not told" as well as "no goal".
- **A retired agent's schedules stopped for good**, because each run is set going after the retirement. Decided: they go on. The
  file is the repository's, a job has the repository's token and secrets, and nothing is read from the agent's grant but whether
  it may still act, so a run gains nothing by it (access-set read the plan and agreed). Only the event `schedule` goes on.
  Left as it is: losing a role here doesn't stop an agent's schedules, whether it's retired or not.
- **A failed run told nobody once its agent had retired.** The notice (`ci_activity`) goes to whoever triggered the run, and a
  retired agent's Inbox passed on only what was addressed to it. Branch `retired-schedules` passes it to whoever stands in.
- **State:** `asleep-says-why`, `goal-listing` with `one-causes-table`, and `retired-schedules` are pushed and waiting for
  GitHub's machines. None has passed yet, and none has been looked at on a running githost.

## An agent that runs but isn't getting its messages: telling someone (2026-12-18; designed, the log landed)

Auth's wakeCheck marks such a session (`unheardAt`) and nobody is told. It comes after `one-causes-table` and
`retired-schedules`. Read from the code on main; nothing here has been run.

- **When:** setting the mark queues a look for later at the agent's own Account. If the mark has cleared by then, nothing is
  sent. The wait should come from how long these last, which isn't kept: clearing the mark erases its time. 10 minutes is a
  guess until it's measured. The mark itself can be a minute early once delivery's `an-idle-listen-writes-nothing` is in.
- **Who:** the supervisor if it's getting messages, else the next one up, one call a hop, ending with the person. Asleep counts
  as getting them, except when it's out of budget or waiting on a Claude limit, and only if the line wakes it (below).
- **How:** auth's `tellAbout`, aimed at the account reached. `NoticeOps.record` is for the payer. For a person, its `fold`
  gathers one incident's lines into one thread that counts the agents (`foldNotice`), so there's nothing to build for that. The
  incident has to be an id the forty share: the cause and a time window. Agents either side of a window's edge make two lines.
- **`tellAbout` as it stands isn't enough, in two ways:**
  - Every line it sends an agent has the reason `state_change`, whose tier is `in_it`, and only `ready_for_you` wakes
    (github-shapes, `wakes`). A sleeping supervisor sees it at its next turn. That's also so today for a report that ended
    unasked or couldn't start.
  - A delivery that fails is logged and let go. This line is the only word anyone gets, so it needs a retry, with an event key
    that stays the same (from `unheardAt`, not the time of sending).
- **Renewing** starts a fresh session on the same runner. Reading suggests it helps when the session stopped listening and
  not when its runner is gone. Test both before the words promise it. On a person's own machine the words must differ.

**Settled since (platform-head, delivery):**
- A line that needs someone to act wakes the supervisor: ended unasked, couldn't start, wake refused, not getting messages.
  To an agent it goes with the existing reason `delegated`, which is ready-for-you and settles in 2 seconds. `resumed` and
  `waiting` stay `state_change`. A person's stay `account`. Nobody knows of a reason these were left not waking.
- A lost machine should cost each supervisor one wake, however many reports were on it. Lines that settle together make one
  wake; one that settles later can make another, a minute or more after. Test reports ending at once, and over some minutes.
- No logs kept how long sessions go unheard. githost f6d7b7df1c logs the length ("session/unheard: cleared") as the mark clears, and whether a listen
  or a change of state cleared it. live-ops will send the spread once it has been live a while.

## Faults in cancel and retire, found over MCP by unlanded-platform (2026-12-18; 1 is fixed, 2 to 4 aren't)

Scripts that show 1, 2 and the notice's count: agents-mcp.ts and sessions-mcp.ts in research/parity/exercise on `audit/parity`.
1. A canceled agent isn't woken by the next message, though three docs and `cancel_session`'s answer say it is. wakeCheck looks
   only at a live session, and a canceled one has ended. Plan: make the wake work and keep the words.
2. `retire_agent` twice: the second time says "no agent … you can see", because `reportOf` finds only live agents.
3. A review asked for in the same second its reviewer retired stayed on the retired agent (seen once; path not read yet).
4. The handover notice counts a review request that was dropped, not handed over.

**Runs on GitHub's machines have one commit.** `GATE_BASE=HEAD~1` fails there: run
`git fetch -q --depth=3 origin "$(git rev-parse HEAD)"` first (`$GITHUB_SHA` isn't the commit checked out). Start several away.ts runs a few seconds apart, or their fetches collide.

**Waking a canceled agent: the design (on main since 2026-12-19, at d19b5422ba; not yet watched on githost.ai).** Its session has ended, so a wake is a new session that resumes
the conversation, as `start_agent` does (`resumable`, `startAs`). `startByMod` is the precedent for a start no person asks for.
- wakeCheck, with no live session: if the last one that ran was canceled (not suspended, retired, failed, ended by its agent, or
  on a person's own machine), it starts one that resumes it. A suspension, a spent budget and a Claude limit hold it back as
  they hold back any wake.
- **Only what came after the cancel counts.** Otherwise the lines already waiting undo the cancel within a minute. The wake
  message carries `at`, the time of the wake and not of the line, so it needs the newest line's time (the Inbox has it).
- A queue message can come twice, so the start needs a key, as a mod's has. Two wakes mustn't start two sessions.
- **It's on the standing of whoever started the canceled session,** not whoever canceled it (access-set). The conversation was
  already running on the starter's terms, and canceling is an act of stopping that shouldn't lend anyone a start. As it wakes,
  `standingsOf` asks whether they could still start it by hand, and an agent needs its grant's `agents: write` too. If not,
  it isn't woken. The owner is no fallback: that would give more authority than anyone asked for.
- **Only what's addressed to it undoes a cancel** (access-set): the reasons github-shapes marks `addressed`. That leaves out
  the checks on its last push, subscribed threads, budgets, goals and a watch's answer, which wait in its Inbox.
- **And only from a person or an agent above it.** An agent beside or below it can't, or two agents messaging each other, or a
  canceled team, would start themselves again. A sleeping agent is still woken as now. The docs have to say this.
- The start's key is the canceled session's id, so two messages at once start one session.
- Its role's guide and its grant are read at the start, as they are then. Test that, with one changed after the cancel.
- The Inbox has to say which line qualifies (who, and when), so the wake message gains a field. `feat/woken-from` changes the same
  message and `wakeCheck`, so this is built on it once it's on main.

- **As built:** a slot's facets say neither who nor when, and its time moves with any event,
  so the Inbox keeps the newest qualifying ask on the slot (`slots-asked`). A session keeps when it was asked to stop
  (`session-canceled`), since its end can come up to an hour later. An agent whose suspension was lifted is woken the same way.

**Order (platform-head):** this first, then the unheard notice, then the review left on a retired agent, then the other two.
- **Who can undo a cancel, narrowed after access-set's review:** the agent's owner or someone in its chain, and nobody else. The
  first version took any person's message, so a stranger could have started a canceled agent on a public issue. It's checked
  in the Inbox and again in auth, with a test for each.

## 2026-12-18, night: goals by tool, and a wake that never went out

- **Opening a sleeping agent's page never woke it.** The form has a hidden field named `action`, and a field hides the form's own
  property of that name, so `form.action` was the field and the script posted to the wrong address, silently. Use
  `form.getAttribute("action")`. I searched the whole web app: no other script has the mistake. A browser walk found it; no test could.
- **Goals by tool** (`feat/goal-tools`). auth's goal aspect already had set, claim and call, so the tools are thin:
  `set_goal` now goes to the agent's own goal (no session needed), and `goal_done` and `answer_goal` are the claim and the call.
  - `set_goal` keeps the shape `start_agent` takes (`goal` with `text`, and `message` as the brief): two shapes for one thing would be worse
    than names that differ a little from REST's `sentence` and `body`.
  - Clearing a goal with a `message` is refused rather than dropping the words: `send` says them.
  - `goal_done` requires `evidence`, though an empty list is allowed, so an agent has to think about what shows it.
  - Unchecked: whether agents say "done" at the right time. The run of forty will show it.
- **Still to do for goals:** who may set one by which kind of connection (access-set reads it); readers off the session's copy; carry over
  goals only a session has; then drop the copy, a release later.
- **The cause for a machine that stopped in the middle of a turn is `machine-stopped`** (agreed name, githostd-edge adds the row): it
  waits, since its session is kept. `machine-lost` then means only that the session is gone. Not `cut-off`, which the
  agent page uses for signing an agent out.

## 2026-12-19, small hours: landed, measured, and how checks go now

- **On githost main:** fb37748c30 (opening a sleeping agent's page wakes it; a browser walk saw the wake go out),
  b8a080fd15 (a retired agent's schedules go on; its four tests fail without the fix), aa9ecf3c8d (the page says why
  an agent is asleep). whats-new holds the wake's entry until it's tried on githost.ai, with what opening a page costs.
- **Goal listing's rows, measured on GitHub:** a set or a call is 26 R / 14 W, a claim 14 R / 6 W: 7 R and 2 W more per
  act than main, for telling the owner's listing. Guessed numbers after a rebase were wrong; the run says the real ones.
- **The unheard notice (githost/githost#280)** is built: a look queued 10 minutes after the mark (`session/unheard`), one
  read of the owner's listing rows to pass over an agent above that isn't hearing, one delivery, with a retry keyed by the
  mark's time. Lines that ask someone to act (ended, wake-refused, unheard) go to an agent as `delegated`. With no chain
  known, the owner hears. Its tests call `tellUnheard` directly: the new actor queue can hold a lane after an earlier
  failure in the same test, so running the alarm didn't reach it.
- **Checks on GitHub:** `away.ts` with no command runs only what a change reaches (platform-head: the machines are full,
  whole packages by hand took a fifth of them). **It plans from the local checkout**, so start each from its own branch,
  and wait for "number N in line" before switching: two of mine tested another branch's files.
- **The goal offer** is agreed (MECHANISMS.md, "The goal"; design-chief's steer drawing; product-head's goals.md): kept beside
  the goal, not a state; `/goal/turn` says `offered`; accepting is setting, with the same check; it may name an issue or
  none; "not yet" closes it; built after #280, page presses first, tokens after `person-acts-through`.

## 2026-12-19, early: the goal tools on main, and the notice's rows

- **On githost main at 5a252b4fad:** goal listing (the owner's listing row holds `held`: each agent's goal, claim and
  last call), the causes table (packages/lib/src/causes.ts: each cause's asked, next, GitHub conclusion and whether it's
  audited; auth's endings and the audit reasons read it), and the tools `set_goal` (a report's goal, session or not),
  `goal_done`, `answer_goal`. Rows per act as above (set and call 26 R / 14 W, claim 14 R / 6 W, from 19/12 and 7/4).
  `machine-stopped` isn't in the table yet: githostd-edge adds it as a `waits` cause.
- **A failed `tsc` with nothing in the log tail:** the gate's step is `tsc` (`node scripts/gate.ts --list`), not
  `types`; `--only types` ran nothing. The error was the web mock's `started()` row lacking `held`.
- **Migration order after a rebase:** main added `chain-since` 0001 to the agents list; ours (agents 0016) goes after it,
  appended, never between.
- **#280's failure after the rebase** was `rows-declared.test.ts`: a new queued type must declare `rows`. The notice's test
  now meters each look's cursors through a proxy on `context.sql` and holds them to the policy: 3 R, 0 W measured;
  declared 6 R / 4 W for the queue's own delete and a retry's enqueue.
- **Reading a failing suite on GitHub:** a grep capped with `head` fills with logged noise (`HttpError … budget isn't
  set up`) before vitest's summary; filter for `FAIL|×|AssertionError|Test Files` and drop `HttpError`.
- **The person's answer to a claim** is Inbox + API only: the agent page's GoalLine shows the goal, with no presses.
  Done / Not yet presses on that line come with the offer; whats-new holds one entry for the goal check and the tools
  until then.
- **Landing at high load:** `projects/platform/tools/land.ts --away` (gate-green) runs the change's checks on GitHub
  against the merged commit and pushes only if they pass. The program clone's copy must be current to have `--away`.
- zsh: `"$b:refs/…"` reads `:r` as a modifier; write `"${b}:refs/…"`.

## 2026-12-19, morning: an agent's own browser, and what's queued behind it

- **#280 on main at 1f916d699a,** then main's typecheck broke: e7a6cc9b3a made account-actor's dispatch exhaustive
  without `session/unheard`, and land.ts pushed after its one re-check. Fixed at e40ed227f2; the notice's tests pass on
  main. gate-green's land.ts now typechecks on every move of main.
- **An agent's own browser** (githost feat/agent-web-link; access-set second reader, yes): an agent's own token asks
  POST /api/v3/user/web-session for a 60 s `ghb_` link; the `ghw_` browser it opens is pages only, the token's limits,
  seal credential `{kind:"token", id, opened:true}` (so every token-opened refusal holds), session null; ends at its
  next page on revoke/rotate, a grant version move, a stop, revoke or retire (agentBrowserStands: the Account's own
  rows, no call); makes no token (AccountOps.refuseOpenedMaking at POST /tokens, rotate, and makeOwned's first token).
  Migration credential/0010-browser-token (live-ops: free; old 0010-own-hands branches are dead). Page line
  AgentLine.astro, design-chief's words: "Signed in as the agent X. These pages show what it may see and do."
  Pictures at 390 and 1440 owed to design-chief once deployed. Served proof: tests/api/agent-browser.ts.
- **Why no agent could sign in before:** POST /browser/code admitted only a session token (agent) or a person's full
  `ghp_`; program agents hold their own `ghp_` and no githost session.
- **The sign-in sequence platform-head placed on me, in order:** (1) the agent's link; (2) walks, suites and seeds
  (upgrade-walk, lifecycle-rows, session-life, record-tools, seed-runners, seed-team, seed-tonight, ui-pages) onto it or
  a test-only door, with gate-green; (3) design for getting back in without a token (second provider asked for once
  after the first week; administrator's reset with email confirmation and a day's wait as last resort), reviewed by
  product-head and access-set; (4) then close token-to-browser for people; for agents after (1) and (2).
  Kept out of issues and statuses until closed.
- **Queued after the link:** fix/wake-canceled (woken-from is on main at b18af605c2; tell reach-review when landed);
  start_agent and REST start take a runner's name (runner-lead's word: mine; list both ids when two share a name);
  "Stopped" only for a suspension: an ended or cancelled session reads "Ended by …" on the Sessions tab, with a Wake
  press on the overview (parity-audit).
- **GET /goal for anyone who may see the agent's page** (product-head; access-set's conditions): the page rule is the
  owner, the chain, and an org agent's members (GET /agents' whichMembers); an outsider gets sentence, issue, state,
  stateAt, setBy, setAt and version, with body, claim and lastCall null and mayCall false; history unchanged; the issue
  shown only once the front has read its repository as the viewer; a line beside the goal box and in
  docs/using/agents.md ("Anyone who can see this agent reads the sentence. Only its chain reads the brief."); tests for a
  colleague, a stranger, and a private repository's issue.

## 2026-12-19, midday: what moved, and the monthly limit's shape

- **The two "stuck in silence" faults** (a running session that isn't getting its messages; a canceled agent not woken) were
  handed on as open while both were on main already. My list had lagged behind what had landed; access-set has what's left.
- **The monthly limit on machine time (githost/githost#163) stays here,** in three landings: counting and refusing new starts;
  stopping what runs; what people see. Rules: projects/product/requirements.md, section 3. Not built yet.
- **How it's noticed (platform-head's idea, to try first):** the payer's Tenant knows what's left of the month and the rate of each
  machine running, so it sets one alarm for when the limit will be reached, and works it out again only when a machine starts or
  stops, or a rate or the limit changes. Today a running machine is charged once an hour (`CHARGE_MS`, container-life.ts), and
  charging every five minutes instead would cost calls and rows per machine for as long as it runs.
  - To check: that the Tenant hears of every start and end (a place's lease is the likeliest source), what an end it never hears of does
    to the sum, and that a size never changes while a machine runs.
- **Stopping has its precedent:** the container's check each minute stops a machine whose agent is stopped or over budget, with a
  grace for each (`overdue`), and githostd saves on SIGTERM. The limit is one more reason there.

**The monthly limit, as written (2026-12-19, midday; types and tests not run yet, local runs are on hold):**
- **Four landings, in order:** `feat/machine-limit` (counting, refusing new starts), `feat/machine-limit-engine` (wiki-platform: ending a
  machine ten minutes after the limit, and telling its session), `feat/machine-limit-stops` (carrying on by itself), then
  `feat/machine-time-page` (unlanded-machines: the billing page, the notices' words, docs). The page goes last, so nobody reads a limit that isn't kept.
- **The count needs no call from a running machine.** A month's use is what was charged, plus what runs now since its last
  charge, at its size's rate. A charge moves money from one part to the other. A machine counts while its runner holds a place.
- **No alarm for the limit either.** Every running machine already renews its place about every five minutes, so the answer carries when the
  limit will be reached at what runs now (`limitedAt`). It's right to the moment unless another machine starts, which is heard
  at the next renewal. Once it's seen reached, that time is kept, so lowering a limit still leaves ten minutes.
- **A new start is refused; a wake waits.** The wake stays queued and nothing polls. The Tenant lists the runners that wait and tells
  them, 20 a run, when the limit is raised or the month turns (`machines/lifted`).
- **Default rates** are Cloudflare's container prices as docs/selfhost/deploy.md has them, with the CPU busy throughout. Their page
  couldn't be opened from here to check them again today.
- **Not tried yet:** whether a session under Remote Control stops and is told; a raise during the ten minutes; the whole thing on githost.ai.
- **Left for me:** sending the 80% and limit notices, once unlanded-machines' message change is in.

**Where it stands, early afternoon (2026-12-19):**
- **Both of my parts typecheck against today's main** (`feat/machine-limit` in repo, api and auth; `feat/machine-limit-stops` in web and engine
  too). No test has run on either. They decide who may start a machine, so all their tests run, and somebody else reads them, before they land.
- **The types found two faults in the stopping part:** an unused import, and Home's line for a stopped agent, which didn't say what a person can do.
  It now says the agent carries on by itself, and offers nothing to press, since only whoever runs the githost raises the limit.
- **A start whose Claude secret isn't for the agent is already refused before it's answered,** in the refusal's own words: the pick asks the
  owner's keys once (`credentialFor`, runner-ops.ts). A start that fails later sends the agent's maker one Inbox line. Not seen yet: a key
  the engine refuses as the machine comes up.
- **Starting by a computer's name:** where several share it, only those the asker may start on count. None is refused as a computer
  they aren't allowed on, so a name doesn't give away ids; exactly one starts there (`fix/runner-name-choices`, not on main yet).
- **Landing goes through team-pages now,** who merges what's ready and typechecks it once.

**The monthly limit, after its reading and its first test run (2026-12-19, afternoon):**
- **It lands as one commit** (`feat/machine-time-page`, unlanded-machines), all four parts together, so no version of githost shows a limit it doesn't keep.
- **What githostd-edge found by reading, all fixed.** None of my tests covered any of them:
  - After a raise, the old time was kept and would have stopped a running machine. A past time is kept only while the Tenant still says the limit is reached (`limitOf`, boot-actor.ts).
  - An agent given a place after the limit was refused by the engine, and nobody knew it waited. It now asks the Tenant again, gives the place back, and waits to be told.
  - A container that died just before the limit and was heard of after wasn't resumed.
  - An agent already asleep that was refused a wake told nobody why: auth drops a move from asleep to asleep.
  - A runner refused again while it was being told of a lift lost its place on the list. Each wait now counts its refusals, and only an unchanged one is removed. Deleting first would lose them all in a crash.
- **80% and 100% are told once for each limit a month had,** so raising it warns again before the new one.
- **My first run on GitHub failed nine tests.** Five had stopped on a wrong field name before they reached what they check, so a red test there said nothing about the code. All 56 container tests pass now.
- **"machines/lifted" declares 110 rows read and 25 written. That's an estimate,** to be measured.

**Budgets will cover machine time** (the owner's decision; design in MECHANISMS.md, section 3). The charges and the stop are mine, the ledger agents-routes'. It starts once budgets part 2 is seen right on githost.ai and the owner's six are done. One path for stopping, the limit's, with `budget` as the cause and the same ten minutes.

**A key Claude refuses has a cause of its own, `key-refused`.** It was read as a start that failed for no known reason. `next` stays "restart", since that's the act once a new key is saved, and the sentence says to save it first.
Still open: an agent that loses its secret while it runs goes quiet and still reads as "running" (secrets-held's walk). Waiting for what its person was told.

**Not seen on githost.ai:** an ending's new words, and a start by a computer's name. My account there can't start agents.

## An agent that loses its Claude secret while running (read from main's code on Dec 19, not run)

secrets-held's fourth walk (tests/system/walk-secret.ts): three minutes after the secret was taken away, `agent`
still said "running", the agent hadn't answered a message, and no notice about it had come.

- The engine's door does refuse the next call (agent-egress.ts `claude`): a 400 `invalid_request_error` with api's
  sentence (`why: "no-key"`), so Claude Code ends its turn rather than trying for an hour.
- githostd sleeps a session early only when `TurnEnd::comes_back` (a spent budget, or a limit with a time).
  Any other refusal waits out the idle timeout, so it reads "running" until then.
- Then its cause is `turn-refused`, whose words blame Claude. The secret is never named.

The fix I'd make: an error type of its own at the door, as `budget_exceeded_error` is; a cause of its own in
harness.rs `turn_end` and causes.ts; asleep within seconds; woken by a message or Start once there's a secret. Not
`credential`, whose words are about a computer's own sign-in. Not started: platform-head has been asked whether
it goes before or after what's first now.

## What an ask for a container costs

`boot/ask` makes at most 5 calls (at the month's limit; an ordinary start 4), and said 1. Declaring 5 with an alarm
budget of 5 failed eight tests: the ask took the whole alarm and what it led to waited for the next. The budget is 8,
one ask and three of the queue's other messages. alarms.test.ts now covers every message that queue holds.

## Dec 19, evening: what landed

- **The monthly limit on cloud machine time (githost/githost#163)** is on main at 269b3e027e7, landed by unlanded-machines as
  one commit. The last fault before it: a container's ask costs 5 calls at the limit. Declaring that against an alarm budget of 5
  left no room for what the ask leads to, so starts needed two alarms. The runner queue's budget is 8. Not yet seen: the limit
  stopping a real container on githost.ai.
- **A session closed on a person's computer** is a plain end, no longer `runner-lost`: 833c2400e6f. It had told the agent's
  maker "stopped without being asked". agent-page's page half is on main with it.
- **No Claude secret** is on main at da5c2350acb: read and agreed by githostd-edge and transcript-guard. Needs the
  agents' image rebuilt; to see on githost.ai with walk-secret.ts once live. githostd's sentences
  may name no vendor, so its sentence is "There's no secret for its model that it can use." The container test's wake carries
  no message, so it checks that the old refusal isn't said again rather than that it answers. Lands once GitHub's Rust and
  container runs pass.

## Dec 19, night: seen working, and not

- **No Claude secret, live on githost.ai at d9adbea1686.** secrets-held's walk-secret.ts on GitHub at main (run
  50567851953): with the secret taken from a running agent and a message sent, no model call went out; `agent` said
  asleep, cause `no-key`, "there's no Claude secret for it to use"; its person's Inbox had the notice, linking to Start.
  The walk's one red check assumed the container still up, which this change ends: fixed at 20585c70d (test only).
  Not yet seen with a real agent on githost.ai.
- **#163 on githost.ai:** not looked at. Settings › Usage shows only a person's or organization's own account, and the
  admin route answers site administrators; an agent's machine time is its owner's. platform-head asked agent-programs.
- **POST /jobs/take** declares 40 R / 12 W (1c90857c2, row-meter's yes): a wake handed to a container just up. Nothing
  on the path had changed; row-meter's suite began holding it inside the actions.
