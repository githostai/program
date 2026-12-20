-- Once on each Tenant (TenantDomain), as soon as the deploy carrying reviews/0012 has settled.
-- It fills review_people.waiting_since for rows written before that deploy. Rows written since
-- already hold it. A person's narrowed review lists in waiting order (Home's requested and
-- mentioned) read only rows that hold it, so older open pull requests are missing from those lists
-- until this runs. Nothing is lost meanwhile. Safe to run twice: it changes only rows that differ.

-- 1. Before: rows that should hold a key and don't, or hold the wrong one.
SELECT COUNT(*) AS behind FROM review_people p JOIN reviews v
  ON v.repo_id = p.repo_id AND v.number = p.number
WHERE v.kind = 'pull' AND v.state = 'open' AND p.waiting_since IS NOT v.waiting_since;

-- 2. The fill.
UPDATE review_people SET waiting_since = (
  SELECT v.waiting_since FROM reviews v
  WHERE v.repo_id = review_people.repo_id AND v.number = review_people.number
    AND v.kind = 'pull' AND v.state = 'open'
)
WHERE waiting_since IS NOT (
  SELECT v.waiting_since FROM reviews v
  WHERE v.repo_id = review_people.repo_id AND v.number = review_people.number
    AND v.kind = 'pull' AND v.state = 'open'
);

-- 3. After: 1 again, which should be 0. Also, no row may hold a key for what isn't an open pull:
SELECT COUNT(*) AS stray FROM review_people p
WHERE p.waiting_since IS NOT NULL AND NOT EXISTS (
  SELECT 1 FROM reviews v WHERE v.repo_id = p.repo_id AND v.number = p.number
    AND v.kind = 'pull' AND v.state = 'open'
);
