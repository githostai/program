# What agents spent on a Project's issues: the design

project-tools, 2026-12-19. projects-api read the first version and changed it; what follows has their changes in.
Not built. It waits for architect's read (rows, and who sees what), and for platform-head and design-chief to say
whether it comes before or after the six priorities.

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
2. **Two tables in the Project:** `item_spend` (item, agent, budget, owner, sum), and a total for each agent. A telling
   changes the total by the difference, in the same transaction. The item's own row is never written.
3. **Every item counts, archived ones too.** An item's rows go only when it's deleted, so archiving costs nothing and
   money that was spent doesn't vanish from the page.
4. **Who sees what:**
   - *The totals* go only to someone who reads every repository on the Project, the rule a board's columns use
     (`boardInOrder`, `selectRepos`), asked again after the Tenant answers. A total for each agent otherwise covers
     repositories the viewer can't read.
   - *Anyone else* gets the spend on the items in front of them, and no total.
   - *Of those*, only agents whose budget they may read.
5. **A fixed number of owners is asked:** the Project's, and the two others with the largest sums. When something is
   left out the page says "of what you can see", and never how much.
6. **No sums for a filter or a group.** They'd read rows for every item that matches, and one kept sum for each item
   can't serve viewers who may see different agents. This changes what was first asked for ("with group sums").
7. **Never exported:** both tables stay out of the Project's export, and out of what the API and MCP answer, as `costs`
   does.
8. **Issues that already have a cost** are told once, a message for each Project item, or an issue nobody spends on
   again would never show.

## Assumed, and to measure before it lands

- About 12 tellings an hour for each agent at work, times the Projects holding its issue (from the 5 minutes above).
- About 6 rows written for each telling: projects-api's guess.
- How step 8 is paged, and who starts it, isn't settled. It must not grow with the Project in one go.
