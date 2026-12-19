I checked the assumption this issue rested on, and it doesn't hold: a Project's audit records only who holds a role, not item changes. So the burn-up has to start keeping history.

**What GitHub's burn-up counts:** items by their issue state over time: Open, Completed (closed as completed, or merged), Not planned, and Closed pull requests. It doesn't use Status. Archived and deleted items are left out, and a filter applies.

**Plan:**
- A new table, `item_states (item_id, at, state)`, gets a row whenever an item is added or its issue or pull request changes state. Deleting an item drops its rows.
- The migration seeds today's items from what they already record: open when added, and closed at their `closedAt`. A reopen and close before then is lost, and the chart says where its full history starts.
- The read is the same as the current charts': the live items the reader can read, through the chart's filter. One sweep of their rows gives one point a day. It costs the Tenant's one call whatever the Project's size.
- Insights opens on "Burn up", a stacked area with 2 weeks, 1 month, 3 months or everything, a filter, a legend, a table, and how many items were left out.

Saved charts with Time on the X axis come after this.
