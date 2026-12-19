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

## Next: steering an agent from /agents (githost/githost#266)

*For whoever starts it. Nothing is built. Written 2026-12-19 from reading, not from trying.*

**Read first, in this order:** `projects/design/steer/README.md` and its pictures (what it looks like, and why); `projects/product/steer.md` on `project/product` (what it is, who can read it, what happens in each state); the issue, whose five questions the two answer.

**Ask design-chief before building:** the README says nothing goes on /agents until the drawings are agreed, and the issue still shows its boxes unticked. Find out whether they're agreed, and which of the four pictures is the first merge.

**What's already there (githost main at 64f1f534d0):**
- The row is `components/agents/AgentStatus.astro`, its list `AgentsSaid.astro`, shared by /agents, an organization's Agents tab and a repository's Agents tab. The drawing has no box on a repository's public page, so it needs a prop, as `goals` is one.
- A form on a row that posts to the page, is answered and comes back to that row: `GoalBeside.astro`, `GoalForms.astro` and `lib/account/goal-row.ts`. Copy that path: a POST handled by /agents and the organization's page, then a redirect to `#a-<name>`, with a refusal said on the row and the typed words kept.
- Writing to an agent exists on its own page: `components/agents/WriteBox.astro` (Message, or a comment on its issue), with who can read it, why it waits (`waits`), and keeping what's typed. `lib/account/write-to.ts` works out where a comment goes. Start from these, since #266's first question is whether this is something githost already has.
- What steers an agent, and when it heard: GET /timeline with `told: "steering"` gives each message `read_at` and `read_in`, and `unread_steering` (docs/api/statuses.md, "The stream").

**Settle before writing code:**
- **Reads.** The page's ceiling is fixed (tests/web/budget.ts) and the list is one read. "Heard", the reply and who's above each agent have to come with the listing or in one read for the whole page, never one a row. That's a question for agents-routes, as `held_goal` was.
- **Who can read it** is named per agent: the person, the agent, and everyone it answers to. Ask access-set whether the listing may carry the chain.
- **The offer of a new goal** (picture 2's end) waits for access-set's `person-acts-through`, and for auth to have an offer at all. The README says nothing that changes a goal may be built before then. Writing and "Heard" don't need it.
- **A stopped agent.** The docs say waiting words are read when it's started again, and nobody has tried it. Try it before the page promises it.

**How it was checked last time, which worked:** `tests/ui/walk-goals.ts` clicks through on the seeded team (`scripts/seed-team.ts`) against real auth. It caught a refusal on every press that the mock let through. Write the walk with the first merge, and look at it at 1440 and 390, light and dark.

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
