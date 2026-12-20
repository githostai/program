-- Once on each Inbox (InboxDomain), as soon as the deploy carrying slots/0010 has settled.
-- It fills slots.ask and ask_at for rows written before that deploy, which all hold null, so GET /ready
-- (and Home and an agent's wake, which read it) don't start empty. Rows written since hold the right ask
-- already, and only rows whose ask is still null are touched, so a second run changes nothing.
--
-- The rule is the code's (apps/repo/src/inbox/slots/asks.ts askOf), read off the same facets, with one
-- difference: before slots/0010 a reviewer's own review left no mark on their request, so a request
-- stands here only when nobody has reviewed since it was made. It can leave one out; it never offers
-- one that's answered. Nothing was put away (Done) before, so ask_done is 0 everywhere.
-- ask_at is the slot's `at`, the newest event it holds: the closest the old rows know to when it asked.

-- Size first: run step 1 on every Inbox before step 2 anywhere. Step 2 is one UPDATE over the slots,
-- with json_extract on each, so on an Inbox of more than about 20,000 slots run it in pieces by key
-- (slots is WITHOUT ROWID, so there's no rowid range): add `AND key >= ? AND key < ?` to its WHERE,
-- with bounds from `SELECT key FROM slots ORDER BY key LIMIT 1 OFFSET ?` every 10,000. Any order of
-- pieces is safe: it only touches rows whose ask is null and that nobody has put away.

-- 1. Before: slots with no ask, of all.
SELECT COUNT(*) AS without_ask, (SELECT COUNT(*) FROM slots) AS slots FROM slots WHERE ask IS NULL;

-- 2. The fill.
UPDATE slots SET ask_at = at, ask = CASE
  -- Asked until answered, while the issue or pull request is open.
  WHEN coalesce(json_extract(now_facets, '$.state[0]'), 'open') NOT IN ('closed', 'merged') AND (
    json_extract(now_facets, '$.review[0]') = '1'
    AND json_extract(now_facets, '$.review[1]') > max(
      ifnull(json_extract(now_facets, '$.approved[1]'), 0),
      ifnull(json_extract(now_facets, '$.changes[1]'), 0),
      ifnull(json_extract(now_facets, '$.reviewed[1]'), 0)
    )
  ) THEN 'review'
  WHEN coalesce(json_extract(now_facets, '$.state[0]'), 'open') NOT IN ('closed', 'merged')
    AND EXISTS (SELECT 1 FROM json_each(now_facets) f
      WHERE f.key LIKE 'approval:%' AND json_extract(f.value, '$[0]') != '') THEN 'approval'
  WHEN coalesce(json_extract(now_facets, '$.state[0]'), 'open') NOT IN ('closed', 'merged')
    AND json_extract(subject, '$.type') = 'KeyAsk' THEN
    CASE
      WHEN json_extract(now_facets, '$.ask[0]') IS NOT NULL THEN
        CASE WHEN json_extract(now_facets, '$.ask[0]') = '1' THEN 'key' END
      WHEN json_extract(now_facets, '$.event[0]') IS NOT json_extract(seen_facets, '$.event[0]') THEN 'key'
    END
  WHEN coalesce(json_extract(now_facets, '$.state[0]'), 'open') NOT IN ('closed', 'merged')
    AND json_extract(now_facets, '$.assigned[0]') = '1' THEN 'assigned'
  WHEN coalesce(json_extract(now_facets, '$.state[0]'), 'open') NOT IN ('closed', 'merged')
    AND json_extract(now_facets, '$.mention[0]') IS NOT NULL
    AND json_extract(now_facets, '$.mention[0]') IS NOT json_extract(seen_facets, '$.mention[0]') THEN 'mention'
  -- Ready until read: a reason that wakes, with something unread, while it's open.
  WHEN reason IN ('goal', 'key_ask', 'invitation', 'budget', 'account', 'watch_done', 'delegated',
      'goal_closed', 'next', 'ci_activity')
    AND coalesce(json_extract(now_facets, '$.state[0]'), 'open') NOT IN ('closed', 'merged')
    AND EXISTS (SELECT 1 FROM json_each(now_facets) f
      WHERE json_extract(f.value, '$[0]') IS NOT json_extract(seen_facets, '$."' || f.key || '"[0]'))
  THEN CASE
    WHEN reason = 'ci_activity' THEN 'build'
    WHEN json_extract(subject, '$.type') IN ('RepositoryInvitation', 'OrganizationInvitation') THEN 'invitation'
    WHEN reason = 'key_ask' THEN NULL
    ELSE 'ask'
  END
END
-- Not a row someone has put away (Done) since the deploy: its null ask is theirs.
WHERE ask IS NULL AND ask_done = 0;

-- 3. Rows the fill left with an ask_at and no ask go back to null (a slot with nothing ready). In pieces
-- too, with the same key bounds, where step 2 was.
UPDATE slots SET ask_at = NULL WHERE ask IS NULL AND ask_at IS NOT NULL;

-- 4. After: what's ready, by kind.
SELECT ask, COUNT(*) AS n FROM slots WHERE ask IS NOT NULL GROUP BY ask;
