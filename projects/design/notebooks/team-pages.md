# /agents and /agents/tree (team-pages)

*What the two pages are, where they read from, what's decided and why, what's open. Updated in place; git has the earlier page (2026-12-17 to 12-18), which listed what was ready for you, going wrong and landed.*

## Where it stands (2026-12-19)

- `/agents` and `/agents/tree` are on main and live on githost.ai. Pictures of them as live are in projects/design/agents-page/built/live/. A person's own view of them signed in on githost.ai hasn't been seen. An agent can open the site signed in through its one-time browser link, and sees its own view: the agents it made.
- Since the first merge: the top line names the agent that stopped, never whoever would fund it (a stop is counted under what would put it right, so a spent budget comes under its funder). The day heading sits at the sheet's inset. The tree counts an agent out of budget as stopped and says "On this page:" when there are more pages.
- An organization's Agents tab (/orgs/<org>/agents) shows the same list, on main since 8f5bbf03c7 (githost/githost#258). The list is one component, components/agents/AgentsSaid.astro, for both pages. Members read it; owners also get the stops and "Manage agents". Managing moved to the organization's Settings › Agents. An outsider signed in gets "Only <org>'s members see its agents" (403). Pictures in projects/design/agents-page/built/org/.
- Goals beside statuses (githost/githost#282) are on main since be482737b0: one grey line with a target under the words, on /agents and an organization's tab (components/agents/GoalBeside.astro), from the listing's `held_goal` (agents-routes), no extra read. When the agent says it's done and the reader may answer, the question opens on the row: Done, or Not yet… with a reason. The answer posts to the page and goes to auth's POST /goal/calls with the goal's version, and comes back to the row. The version, the seeded goals and the fixes below merged at d5d987afde. Pictures in projects/design/agents-page/built/goals/.

- Since then (main c5c78f5de4): Done's button says "Mark the goal met", and Not yet's says "Send it back". /agents never answers 500 to an agent: a listing refused (404) tells it that its access doesn't reach the list and points to Who started whom. Since agents-routes' c0effb1ae6, an organization's agent gets the list of those it made. Seen on githost.ai as an agent: /agents and /agents/tree answer 200.
- The goal's forms are a component of their own, components/agents/GoalForms.astro, on main since c8640e3bf6, so the agent's own page can use them. The walk passed on them, signed in. The brief's box (`goal.body`) hasn't been used on a real page yet: /agents never passes it.
- /agents/stopped, on main since c2183d9836 and 0cf671100e: a person with no agents of their own opens on an organization they own ("Yours" is `?mine=1`), and a list with no agents says so, where it said every agent was running. An agent sees those it started and those below them, as on /agents/tree; it was refused before, since the page asked for its owner's whole tree. auth's listTree enforces who may read what. Seen on the seeded team at 1440 and 390, light and dark: it opens on harbor, and Yours says there are none. The agent's own view of it hasn't been looked at.
- An organization's own agent whose grant names only some repositories is refused the organization's Agents tab on purpose: the team is for those whose grant covers every repository. The page says so and points to /agents, where that agent's own are.
- Next, agent-page's: GoalForms in place of the agent page's Change goal, which shows only while a session runs. agent-page has the shape. It passes `goal.body` (a string makes the brief editable), `cancel` and `open="change"`, reads the POST's form once, and gives it to `goalAnswer(s, form, url, back, at)`.

## Steering an agent from /agents (githost/githost#266), 2026-12-19

**Where it stands:** on githost main at f2a8e4236d6. access-set and agents-routes said yes. The walk (tests/ui/walk-steer.ts) passed on the seeded team at 1440 and 390, light and dark. design-chief looked at the pictures, then shots/team-pages was deleted; the platform keeps its tip under refs/archive/. **Next: the goal offer** (picture 2's end), once access-set's person-acts-through is on main. design-chief resumes me for it.

**What's built, and where:**
- **The row:** a comment button beside the words, always there, on /agents and an organization's Agents tab. A repository's public page has none, since AgentStatus only draws it with a `steer` prop. It's a link to `?write=<login>#a-<name>`, so without JavaScript every step is a load. With JavaScript, lib/steer-in-place.ts fetches that page and puts its box in place. That means the names are read when the box opens.
- **The box** is the agent page's WriteBox, with `inRow`. It has Message and Comment, and each tab says who reads it ("private", "anyone can read it" or "not private"). The readers line (components/agents/ReadersLine.astro, lib/account/readers.ts) now names everyone, however long the chain, on both pages: design-chief and access-set asked for that. When it'll be read is beside Send (spoke-words whenRead). A stopped agent's box adds "Sending doesn't start it. Start it…".
- **Readers checked at send:** the form carries the chain it was drawn with, and write-to.ts readersNow reads auth's tree again. If the two differ, nothing goes: the words are kept, and the box shows the new names. That's 3 calls, only on a message from a box that named them.
- **Under the line** (components/agents/Steer.astro): your last words with "Heard <when>" or "Not heard yet. <when it reads it>", and the first thing it sent you after. It claims only the order, never that it's an answer. It stays until the agent heard you and has spoken since, and for at least a day after it heard you (spoke-words wordsStay). A block not yet heard is asked about again, backing off from 3 s to 2 min, and only that block is replaced.
- **Data:** the Tenant listing's `with_me=1` (listing-ops withMeOf), which homeStatuses and the status listings pass. For each row: its chain ids, the caller's newest message and when it was heard, and the agent's first sent message after it, each cut to 1,200 characters in SQL. It's always the caller's own id, and a fine-grained token gets none. There's a new index, timeline/0006-way (account_id, other_id, direction, at, seq), so it's two seeks a row: 100 agents read 200 rows, with 1 or 100 replies since. The chain's names join the page's one existing names read.
- **Tried:** a message to an agent somebody stopped waits, doesn't start it, and is heard when it's started again (tests/api/plugin.ts). So picture 3's promise is true.

**Changed from the drawings, and why:**
- **The readers line sits under the words, inside the box,** as on the agent's page, not between the words and a separator. One box for both pages beats a second one, and it's still between the words and Send.
- **Message and Comment are tabs, not radio buttons:** that's WriteBox's own form. Each tab says who reads it, which the tryouts showed people needed before choosing.
- **The block shows nothing for null heard_at once the agent has written back:** something other than a session may have taken it in (agents-routes).

**Decided (design-chief):** when an agent writes, its own chain stays "and those above you", not named. An agent knows its chain, and no person reads that sentence.

**Not seen:** 8 names at 390 on a page. The seeded team's deepest chain is 4, and a unit test names all 8.

**Who started whom, after spend was withheld** (on githost main at c6a6007a981): a withheld agent reads "You can't read its statuses or what it spends". "Its budget is spent" comes from `budgetSpentAt` for every reader. The total says "by the N whose spend you can see" when some are withheld (access-set's wording).

**A check #266 broke, fixed on main at 4bb3ca2dea0:** tests/web/run.ts's agent-page check matched the readers sentence with `[^<]*`. Each name is its own span now, so the check reads the sentence's text with the tags removed. A check on the readers sentence should match text, never markup.

**Clone:** the githost clone is now `githost-new`, a fresh clone after the sweep. agent-programs moves it to `githost` once I'm stopped.

**Open:** whether five blocks in one morning is too much, which needs real use. Fine-grained tokens see no conversation; that's right by access-set's rule, but there's no page copy for it.

## Landing for several people at once (2026-12-19)

Two rounds took 43 branches to main (ca9194318a, 1ebfd01a5a), when a push cost 40 seconds and everyone lost the race to it. What to know if it's needed again:

- One merge commit a branch, in the order they came, so any one can be taken back out alone. A conflict goes back to its author, except where an author has already said which side to keep, or both sides are wanted words.
- Run the source scan before the types: it takes seconds, and both rounds' first failures were there or in one sample on the style page.
- The types take two to four minutes and main moves in that time. Round 2 passed them three times and lost each time. It went in by merging and pushing at once, then checking the types on the commit that landed. With everyone pushing again, that's the only way a large round gets in.
- Ask each author for the branch, what ran on that commit, and the reader's yes for access or stored data. Say plainly in the report that no suite has run on the combination.
- A platform restart can start the next command in the other clone. Scripts should go to their clone by its path.

## Decided for goals, and why

- **Change goal… and Set its next goal… work in place,** with or without a live session (merged at c5f3df59e3). The form says when the agent reads it, per agent-life: after the step it's on (running), woken to it (asleep), or when it's next started. A session a person's own machine opens (begin_session) starts with no goal. A change keeps the brief and issue, read with GET /goal at submit.
- **Done asks what shows the goal is met,** as Not yet asks what's missing. auth requires a reason with every call, since a goal is met when its supervisor says so, with why. The first merge sent none and was refused on every Done. The mock didn't check for a reason; the walk on the seeded team caught it. The mock now requires one.
- **The walk (tests/ui/walk-goals.ts) is the check against real auth.** Pictures in built/goals/walk/.

- **Every row shows its goal, whoever set it** (design-chief, in goals/README.md): the goal is what the agent is for.
- **A goal that's only the issue its words already name has no line.** The seeded sessions set their goal to an issue alone, and nearly every row read "harbor/host#3" under words that name #3, with #3 beside them. That says nothing more. A goal that's only an issue the words don't name says the issue's title, as the agent's page does.
- **"Not yet" needs its reason,** since the agent acts on it. With none, the page says so on the row and keeps the box open.
- **The setter's buttons are the loud ones.** Answering for someone you stand above is allowed, and quiet.
- **Names as the row has them** (platform-head, not harbor/platform-head).
- **Who may answer comes from `held_goal.may_call`.** auth judges each answer again, and a refusal says so on the row.
- **The seed (scripts/seed-team.ts) sets five goals:** two working, one claimed with mara as setter, one claimed with platform-head as setter, one called Not yet. That way every state shows on the pages.

## Decided for the organization's tab, and why

- **Statuses on the tab, management in Settings,** as a person's own: /agents is what agents say, /settings/agents is where you make them. One tab holding both made the list a panel of tokens and buttons, and members saw names without words.
- **A listing that answers 404 is a failed read there,** not a missing organization: the tab has already read the organization and that the reader is in it.
- **An outsider is told, with a 403,** where it was a 404: the organization's profile is public, so hiding that its agents exist hides nothing.

## What /agents is

**Hearing from your agents.** What each last said, in its own words, newest first, over everyone you answer for. The statuses are the page; everything else supports them. Drawn in projects/design/agents-page/, pictures of the built page in its built/.

- A row is who and when, the words, and the issues and pull requests they name. The first sentence is strong, so a list reads in those alone; a long rest folds to three lines (four on a phone) with Show all.
- Nothing is gray for being old: its age says it.
- **What stopped by itself** sits on that agent's words: why, what another agent has said about it since, and the one act that helps (Restart…, Add to its budget…). The top names the stops too, one line per cause, so an agent that stopped days ago isn't lost down the list and a dozen stopped for one reason are one line.
- A stop someone chose is said quietly, with who and why. It isn't a fault.
- No list of reviews, no counts. Those are Home's and the repository's.
- A failed read says so, with Reload. It never reads as "No agents yet".
- Whose an agent is shows only on a page that holds more than one owner's.

## Where it reads from

`lib/account/spoke.ts`: `homeStatuses` over everyone, `sort=status` for one owner, `homeStops` for the top, and `readStatusLinks` once for the page. At most 18 subrequests whatever the team's size. `lib/account/spoke-words.ts` is pure (who mentioned a stop, what to do about it); `lib/status-lead.ts` finds the end of the first sentence.

The row is `components/agents/AgentStatus.astro`, shared with a repository's Agents tab.

## /agents/tree

The owner's listing in tree order, one read. Before 0f5831d5ab it read the 100 newest statuses, so an agent quieter than that said "No status yet", and so did every agent to a reader who wasn't an owner. Now the words are there however old, and "You can't see this agent's statuses" where that's the reason.

## Decided, and why

- **The first sentence stops at a clause when it's over 200 characters,** and nothing is strong when there's no place to stop: a bold paragraph shouts.
- **"No other agent has mentioned it since" only when the page reaches back to the stop.** Otherwise it says nothing, since it can't know.
- **A bare agent name counts as a mention only with a hyphen or digit in it** ("index-builder"). "docs" needs its @.
- **Older statuses are pages with addresses,** not loaded in place, so Back from an issue returns to the same place. Walked at both widths.

## Open

- Nobody has looked at these pages on githost.ai as a person, goals included.
- `homeStops` counts an agent whose own budget is spent whatever its session is doing (agents-routes). The page still adds one from its newest page where no budget stop is counted yet for that owner, which now never happens on the seeded team; it can go once that's sure.
- The API hides the fixture organization `acceptance`, so the page test can't draw an organization's view; pictures with the seeded organization cover it.
- Odd openings (a list, a heading, "v2.1 is out") are covered by unit tests; the seeded team has none.
