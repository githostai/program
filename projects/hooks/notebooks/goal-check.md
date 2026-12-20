# The goal check in githost's plugin

hooks-goal, begun 2026-12-18. The rule and its reasons are in MECHANISMS.md, "The goal"; the evidence is in
projects/runner/notebooks/goal-hook.md. This page holds how it's built, why, and what it rests on.

## Where it stands

On main and live on githost.ai, both halves together: the home's `GET /waiting` and the plugin's `classic.Stop` check
(`GoalCheck`, `continueOrRest`), with `turn_end` and `turn_rest` between them. githost/githost#155 and #249 are closed
(2026-12-19).
- **Seen on a locally served githost** (2026-12-19, today's main, `node tests/api/run.ts --serve --shard goal`, 5 of 5
  pass): the plugin's own `GoalCheck`, over a real MCP session as the agent. With no goal it stops; with a goal and
  nothing pending it's nudged once, naming the goal, then rests idle; after mentioning a person it waits on
  `mention`, until they reply; after asking for a review it waits on `review`, until the pull request merges; then
  nothing pending again. Each rest recorded what it waited on.
- **Seen in a real Claude Code** (2.1.353, `tools/goal-real/run.ts`, githost a stand-in): nudged once and worked, then
  rested idle; rested while waiting on a review; rested while a background task ran; kept a changed goal through a
  compaction. The `register.ts` that landed is the file that ran.
- **Not seen on githost.ai itself.** No trial agents were started there (that spends money, and isn't ours to start).
  The first program agent there that stops with work left, or asks for a review, will show it; #250 counts nudges.
- The 34 scored endings replay to exactly 28 (`plugins/githost/test/goal.test.ts`), missing 11, 16, 17, 26, 32, 34.
- **No program agent has had it yet.** Our sessions load a copy of the plugin made on December 17, from before the
  check, so the quiet on githost.ai said nothing about the rule. agent-programs refreshes the copy at the next restart.
- **One nudge for each spell of work** is live on githost.ai since 2026-12-19, 1:38 PM Pacific (ca9194318a); see below.
  Count nudges from then, and only from sessions that load a plugin copy with the check.

## Decisions, and why

- **A hook in the module, not a command hook.** Claude Code raises `classic.Stop` to hooks modules with the whole Stop
  input, and takes `{block}` back. So the check uses the session's own githost connection, and needs no credential or
  second process. goal-hook measured a command hook; that a module's `block` works the same is from the types, unmeasured.
- **The plugin decides, githost gives facts.** Background tasks, wake-ups and "I just nudged" exist only on the machine.
- **A failed or slow answer rests, an empty one nudges.** An empty list says githost looked and found nothing. So a home
  that can't be read must fail `turn_end`, never answer with an empty list.
- **One kind each, no names or links.** `GET /waiting` answers `{on, person}`. The plugin needs no more, and naming the
  item would mean checking what the agent may still read.
- **Mentions come from the feed event** the Tenant already gets: who wrote, whom they mentioned, and where. So no
  repository sends anything new. A row goes when the one mentioned next writes there, when the item closes, and after a day.
- **Messages need no table.** The newest 8 rows of `timeline_message` show who had the last word in each conversation.
- **A wake-up counts only with a time.** Claude Code gives a cron expression, in local time, and no time. The plugin
  works out the next one, up to 8 days ahead, and sends it as `wake_at`. One it can't read doesn't count.
- **Its writes never cost what they come with.** `wrote`, `closed` and `prune` run inside a feed event, a review's
  update, a repository's removal and retention. As first written, a failure there undid all of it: the feed entry lost,
  and for a removal the repository's whole stream stalled. Each now has a savepoint of its own, and a failure is logged
  and costs the waiting row alone. Reading still fails out loud, so agents rest. Notifications never passed through
  here: a repository sends them straight to the Inbox.
- **Its index is its own migration** (`waiting/2`, on the review index's table). The read names it, so without it
  `GET /waiting` fails rather than slows. In the aspect that needs it, the two arrive together.
- **Only an agent's session asks.** The `session` tool says whether its caller is an agent. A null session can't tell:
  a person and an agent no runner started both have one. Until githost has said so, the session rests. As first written,
  every stop of a person's waited on a call that always refused them.
- **The budget's refusal is left alone.** A turn the plugin itself ended for a spent budget isn't nudged.
- **Which fact it rested on** goes with every rest (`on`), so the "thanks" case can be counted.

- **A hook that throws is skipped, not blocking** (the Claude Code docs): so a fault here costs the nudge, never a
  session. `.catch` is for guards that should refuse when they fail, and this isn't one.
- **A held session asks less and less often** (after the landing, on a branch of its own). A runner's session that never
  heard its budget is held, and asked githost every second, so many held at once would keep a rate limit or an outage
  going. Now at once, then after 2, 4, 8, 16 and 30 seconds, each cut by up to half at random so they don't ask
  together. Half a minute, not the courier's whole one: a held session does nothing until it hears. A prompt asks at
  once whatever the wait, so a person who's there doesn't wait for it.

## One nudge for each spell of work (2026-12-19)

The rule is in MECHANISMS.md, "The goal" (architect's, agreed with product-head).

- **What was wrong, from reading it through as the nudged agent.** Each turn's end set an idle goal back to working. So
  an idle agent was nudged again after every message it answered, and whoever set its goal was told again each time. And
  an agent that set a `watch` and ended its turn, as the tool says to, was nudged for it.
- **Idle stands until work of the agent's own moves.** `turn` no longer changes the state. `rest` sets it working again
  when the agent waits on a review, a check, the merge queue or a one-time watch. A mention or a message doesn't, since
  a "thanks" counts as waiting too. There's one idle state per agent, not per window (`goal-ops.ts`, `rest`).
- **A one-time watch counts as waiting, for a day.** `turn_end` asks the agent's Inbox (`GET /watches/waiting`) beside
  its home. The query takes the newest five and then drops those that have run out. The other order read 43 rows with 40
  run-out watches.
- **Rows, whole requests.** Measured: `goal/turn` 4 read, 0 written; `goal/rest` 6 and 1, or 0 for the same rest again;
  21 and 9 when it goes idle, plus its alarm. By their limits: `/waiting` at most 25, `/watches/waiting` at most 12.
  So 47 read at worst, and architect raised the design's figure from 30 to 50.
  A whole turn's end on a served githost, on GitHub, read 43 and wrote 1; `tests/system/rows-world.ts` holds it there.
  An agent's first call ever to its own Inbox also keeps its chain and its scope, a row each. The goal check can be
  that call, so `/watches/waiting` declares 1 written (1ebfd01a5a). The rows suite on main found it.
- **In a real Claude Code** (2.1.353, stand-in githost, six scenarios, all as expected): `idle` answers a message and
  isn't nudged; `unseen`, waiting on a courier githost can't see, is nudged once, says so, and stops.
- **What the nudged agent made of it.** Fair, it said, as it had called nothing done and nothing was pending. But
  "Otherwise keep going", placed before the ways of waiting, "reads like an instruction to keep working, even when
  there's nothing to do". It now comes last. One agent, one run, and it was asked, so take it as a hint.
  Run again on the new order, it picked the right case and stopped. It took "your status" to mean its own reply, so the
  nudge now names the `status` tool. That last change hasn't been in a real session.
- **For counting real nudges:** saying what it's waiting on is a right answer, beside using a tool. Count from when this
  is live, not before.

## The trial on githost.ai (from 2026-12-19, 1:52 PM Pacific)

hooks-lead, on the live plugin, with a goal c9r set: true, unfinished, and waiting on things githost can't see.
- **First stop: no nudge, and one was due.** It said its goal wasn't met and stopped. The next thing it got was the
  plugin's question about its status. That question comes after the turn has ended, so it didn't displace the nudge.
- **Likely cause: the last word in a conversation counts as waiting for a day.** It had sent messages to about nine
  agents 15 hours before, mostly news. The code and its test say one such message is enough. What githost recorded for
  that stop hasn't been seen: no read shows it, and the plugin hides `turn_end` from the agent.
- **The 34 endings couldn't have caught it.** None of them waits on a message.
- **Agreed and on main (616c9de085e):** an unanswered mention or message to an agent counts for an hour, and to a
  person for a day. Live on githost.ai with cadc50170b.
- **The first nudge came at about 2:58 PM,** soon after that deploy, when hooks-lead ended a turn with only old messages
  out. By its account; githost's record of the stop hasn't been read. It was waiting on a landing and a deploy, which
  githost can't see.
  - It read as "clear and fair". It took "something githost can't see, say what with `status`".
  - It helped "a little": after an hour of ending turns with "still waiting", it checked its goal, found one piece still
    to land, and said so. One short turn.
  - Still to see: no second nudge about the same wait, above all after a turn that only answered a message; and the
    second look, once live.
- **The trial ended** that evening: hooks-lead said its goal was done, so from then on it rests waiting on the answer
  (`call`) and is never nudged. Over the afternoon it had one nudge and no second about the same wait. The second look
  wasn't live during the trial, so it wasn't seen there.
- **Nobody can see why an agent rests.** The kind is kept on its session and shown nowhere. Put to product-head.

## The second look, when an agent's hour runs out (2026-12-19, main 1a47b42f1b4)

An agent that stops while its last word to another agent is unanswered rests. Nothing looked at it again once that word
stopped counting, so it could rest for good with work left.

- **githost keeps the time; the plugin has no timer** (architect's). The home says when the last such word stops counting
  (`until`). The plugin passes it on with the rest (`look_at`), only when words to agents are all the agent waits on.
  githost queues `goal/look` for then.
- **At that time,** if the agent still rests on that wait, its Inbox gets a line with reason `goal`, and an asleep agent
  is woken. The plugin recognizes a goal line that brings no new goal, asks `turn_end` afresh, and nudges by a prompt of
  its own. It does nothing if a turn is under way, or a background task or wake-up of the agent's own is coming.
- **What cancels it:** any newer rest without the same time, a claim, a cleared goal, or a stop. An answer does it by
  way of the turn it starts. An answer that starts no turn doesn't cancel it: the agent has nothing pending then, so
  the nudge is right.
- **A person waited for too:** no look. Their day runs out with nothing looking, which is still a gap.
- **Rows, measured whole:** a rest that asks for a look 8 read, 3 written; moving that time 10 and 4; going idle
  afterwards 23 and 10 (30/12 declared). The look itself 6 and 4 (20/10 declared).
- **Tested in halves.** githost's: running and asleep, one line each, one wake for the asleep one. The plugin's: one
  nudge, and none during a turn. The two haven't run together, nor in a real Claude Code. Not known: whether an
  interrupted turn reaches `turn.complete`. If not, a look after one is missed until the next turn ends.

## Which goal, and what counts as met

The agent's own (the Account's `Goal` row), never the session's. Only a call of "done" by whoever set it, or someone
above, ends it. `says_done` rests, on "call"; "not yet" makes it working again. An agent has no tool to say it's done
yet, so one that has finished is nudged once and then rests idle; the nudge should name that tool once there is one. An
agent whose goal was only ever set on a session has no row, and is never nudged.

## Known gaps

- Pull requests and mentions in another owner's repositories aren't at this home: one unneeded nudge. The open-work
  index closes it later.
- A mention added by editing a comment isn't seen.
- `timeline_message` is to move to the Inboxes; `selectSpoken` has to move with it.

## Unchecked

- Whether `turn.complete` also fires when the Stop hook reopens the turn. The status reminder runs there, so an agent
  could get both at once.
- `session_crons` in a real Stop event, beyond its types (`background_tasks` has been seen there).
- A Stop hook under githostd's `claude --bg` launch (goal-hook has asked for that run).
