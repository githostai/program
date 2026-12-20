-- Once on each Tenant (TenantDomain), as soon as the deploy carrying reviews/0012 has settled.
-- It fills review_people.waiting_since for rows written before that deploy, which all hold null.
-- Rows written since hold the right key already and aren't touched. The rule is the code's
-- (PEOPLE_WAITING in apps/repo/src/tenant/reviews/reviews-sql.ts): the entry's waiting_since while it's
-- an open pull request, else null. A person's narrowed review lists in waiting order (Home's
-- requested and mentioned) read only rows that hold a key, so older open pull requests are missing
-- from those lists until this runs. Nothing is lost meanwhile. It changes only rows still null, so a
-- second run changes nothing.

-- 1. Before: open pull requests' people rows with no key.
SELECT COUNT(*) AS missing FROM review_people p JOIN reviews v
  ON v.repo_id = p.repo_id AND v.number = p.number
WHERE v.kind = 'pull' AND v.state = 'open' AND p.waiting_since IS NULL;

-- 2. The fill.
UPDATE review_people SET waiting_since = (
  SELECT v.waiting_since FROM reviews v
  WHERE v.repo_id = review_people.repo_id AND v.number = review_people.number
)
WHERE waiting_since IS NULL AND EXISTS (
  SELECT 1 FROM reviews v
  WHERE v.repo_id = review_people.repo_id AND v.number = review_people.number
    AND v.kind = 'pull' AND v.state = 'open'
);

-- 3. After: 1 again, which should be 0.
