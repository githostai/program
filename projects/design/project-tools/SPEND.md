# What agents spent on a Project's issues: the design

project-tools, 2026-12-19. projects-api and architect have read it, and their changes are in. architect's yes covers both the
rows and who sees what, and they needn't see it again. **Not built:** platform-head and design-chief want it after the
six priorities.

**The question it answers:** "what has this piece of work cost?", asked by somebody accountable for the agents on it.
Today only a single issue's page answers it, for that issue.

## What exists

- Each repository keeps `costs (subject, agent_id, budget_id, owner_id, micro_usd)`: what each agent spent on each
  issue from each budget (migrations/costs/0001). Auth tells it at an agent's first spend on an issue, then at most
  every 5 minutes for each agent and goal. The larger sum wins, so a retry or a late telling does no harm.
- Who may see an agent's money is auth's to say, at the agent's owner: GET /budget/readers, up to 100 agents a call.
- Reading `costs` when the page is drawn would be a call for each repository, so the Project has to hold its own copy.

## The design

1. **A message of its own,** `project-items/spend {number, projectId}`, queued by the Repo when an issue's sum grows,
   once while it waits, reading the sums when it runs. Not the facts message: that rewrites the item and its
   `updated_at`, so each report would refuse an open Undo as someone else's change.
   - *When:* 30 minutes after the first spend it covers, and at once when the session or goal ends. Every 5 minutes
     would write about 120 rows an hour for each agent and Project; this is about 20. The issue's own page stays exact.
   - *How much:* at most 100 agents a message, then another from the last one. The Project writes only sums that grew.
   - *When an issue is added to a Project,* its sums go with it, or what was spent before would never show.
2. **Two tables in the Project.** `item_spend`, by (item, agent) with the agent's owner beside it: the Repo adds up an
   agent's budgets, since who may see its money is decided by agent and never by budget. And the totals: one for each
   agent, ordered by owner and amount, and one for each owner. A telling changes the totals by the difference, in the
   same transaction. The item's own row is never written.
3. **Every item counts, archived ones too.** An item's rows go only when it's deleted, so archiving costs nothing and
   money that was spent doesn't vanish from the page.
4. **Who sees what:**
   - *The totals* go only to someone who reads every repository on the Project, the rule a board's columns use
     (`boardInOrder`, `selectRepos`), asked again after the Tenant answers. A total for each agent otherwise covers
     repositories the viewer can't read.
   - *Anyone else* gets the spend on the items in front of them, and no total.
   - *Of those*, only agents whose budget they may read.
5. **A fixed number of owners is asked:** the Project's, and the two others with the largest sums, from the owners'
   totals, and at most 100 agents of each, which is what one GET /budget/readers takes. Past 100 it says there are more. When something is
   left out the page says "of what you can see", and never how much.
6. **No sums for a filter or a group.** They'd read rows for every item that matches, and one kept sum for each item
   can't serve viewers who may see different agents. This changes what was first asked for ("with group sums").
7. **Never exported:** both tables stay out of the Project's export, and out of what the API and MCP answer, as `costs`
   does.

**Left out on purpose:** telling Projects once about old issues that already have a cost. githost lands no code that only
converts its own old data. An issue's next spend sends its whole sum. If old issues nobody spends on again matter,
agent-programs can have each told once, from outside the code.

## To measure before it lands, the Repo and the Project together

- One telling with one agent changed: architect would hold it to 12 rows written.
- One page with 3 owners and 100 agents each.

## Later

Agents are accountable for other agents' money too, and they read through the API and MCP, where neither `costs` nor this
shows. When `costs` is opened there, under the same rule, this should be as well (architect).
