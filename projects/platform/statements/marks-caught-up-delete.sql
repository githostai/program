-- Once on each Inbox (InboxDomain), after the deploy carrying githost a7fd3957c66 (githost/githost#157) has
-- settled. Home counts "since you last looked" from visits now, so nothing in githost reads or writes the
-- mark its old "I'm caught up" button kept. Before that deploy the old Home still reads it: don't run it early.
--
-- At most one row in each Inbox, found by the table's primary key. The place it held is let go: it isn't
-- copied anywhere (platform-head and design-chief agreed). A second run changes nothing.

-- 1. Before: 0 or 1.
SELECT COUNT(*) AS caught_up FROM marks WHERE thing = 'caught-up';

-- 2. The delete.
DELETE FROM marks WHERE thing = 'caught-up';

-- 3. After: 0.
SELECT COUNT(*) AS caught_up FROM marks WHERE thing = 'caught-up';
