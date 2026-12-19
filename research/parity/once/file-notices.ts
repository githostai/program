// RAN, 2026-12-19: on all 439 Inboxes, one transaction each; every `after` read 0. Don't run it again: the slots
// table it writes (lease, lease_until) has since changed on githost main, so these statements no longer fit it.
//
// Run once on every Inbox of githost.ai: the stored notifications that name an issue file. One in the
// repository whose files were imported becomes its issue's; every other is marked done, so it's off
// the list and kept. Statements only, for whoever can reach each Inbox; nothing here goes in githost.
//
//   node file-notices.ts <repository id> <issue-numbers.tsv>   prints the statements as JSON
//
// Run an Inbox's statements in order, in one transaction. A second run changes nothing.
import { readFileSync } from "node:fs";

export interface Statement {
  readonly why: string;
  readonly sql: string;
  readonly params: readonly (string | number)[];
}

const IS_FILE = "json_extract(subject, '$.type') = 'File'";

/** What's still to do: 0 before the code that reads a file's notification goes. */
export const LEFT: Statement = {
  why: "File notifications that aren't done",
  sql: `SELECT (SELECT count(*) FROM threads WHERE ${IS_FILE} AND done = 0)
  + (SELECT count(*) FROM slots WHERE ${IS_FILE}
      AND (due IS NOT NULL OR lease IS NOT NULL OR (fired IS NOT NULL AND delivered IS NOT fired))) AS n`,
  params: [],
};

/** Rows whose own number isn't the one the list has for their path: expected 0, so look before running. */
export function disagree(repo: number, numbers: string): Statement {
  return {
    why: "File notifications whose number and path name different issues",
    sql: `SELECT count(*) AS n FROM threads JOIN json_each(?2) p ON p.key = json_extract(subject, '$.path')
WHERE ${IS_FILE} AND repo_id = ?1 AND json_extract(subject, '$.number') <> p.value`,
    params: [repo, numbers],
  };
}

/** `numbers`: JSON, each imported file's path to its issue's number. */
export function statements(repo: number, numbers: string): Statement[] {
  const keyed = ["threads", "slots", "asks"] as const;
  const all = "SELECT old FROM notice_fix UNION SELECT new FROM notice_fix";
  return [
    {
      why: "each file's key, and its issue's",
      sql: `CREATE TABLE notice_fix (old TEXT PRIMARY KEY, new TEXT NOT NULL, number INTEGER NOT NULL)`,
      params: [],
    },
    {
      why: "the number is the row's own, else the list's for its path",
      sql: `INSERT OR IGNORE INTO notice_fix
SELECT key, CAST(?1 AS INTEGER) || '|Issue|' || CAST(n AS INTEGER), n FROM (
  SELECT r.key, COALESCE(json_extract(r.subject, '$.number'), p.value) AS n
  FROM (SELECT key, subject, repo_id FROM threads UNION ALL SELECT key, subject, repo_id FROM slots) r
  LEFT JOIN json_each(?2) p ON p.key = json_extract(r.subject, '$.path')
  WHERE r.repo_id = ?1 AND json_extract(r.subject, '$.type') = 'File' AND r.key NOT LIKE '%|answer:%'
) WHERE n IS NOT NULL`,
      params: [repo, numbers],
    },
    {
      why: "which one stays where an Inbox has an issue twice: the unread, then one not done, then the newer",
      sql: `CREATE TABLE notice_keep AS SELECT new, old FROM (
  SELECT c.new, c.old, ROW_NUMBER() OVER (PARTITION BY c.new ORDER BY
    (t.unread = 1 AND t.done = 0) DESC NULLS LAST, (t.done = 0) DESC NULLS LAST,
    COALESCE(t.updated_at, s.updated_at) DESC, c.old) AS place
  FROM (SELECT new, old FROM notice_fix UNION SELECT new, new FROM notice_fix) c
  LEFT JOIN threads t ON t.key = c.old LEFT JOIN slots s ON s.key = c.old
  WHERE t.key IS NOT NULL OR s.key IS NOT NULL
) WHERE place = 1`,
      params: [],
    },
    ...keyed.map((table) => ({
      why: `the others go (${table})`,
      sql: `DELETE FROM ${table} WHERE key IN (${all}) AND key NOT IN (SELECT old FROM notice_keep)`,
      params: [],
    })),
    ...(["threads", "slots"] as const).map((table) => ({
      why: `a file's becomes its issue's (${table})`,
      sql: `UPDATE ${table} SET key = f.new, subject = json_remove(json_set(subject, '$.type', 'Issue',
  '$.number', f.number, '$.url', '/repos/' || CAST(?1 AS INTEGER) || '/issues/' || f.number), '$.path')
FROM notice_fix f WHERE f.old = ${table}.key`,
      params: [repo],
    })),
    {
      why: "what waits on it moves with it",
      sql: `UPDATE asks SET key = f.new FROM notice_fix f WHERE f.old = asks.key`,
      params: [],
    },
    {
      why: "a comment's mention still to be heard moves too",
      sql: `INSERT OR IGNORE INTO mention_pending (slot_key, repo_id, seq)
SELECT f.new, m.repo_id, m.seq FROM mention_pending m JOIN notice_fix f ON f.old = m.slot_key`,
      params: [],
    },
    {
      why: "from its old key",
      sql: `DELETE FROM mention_pending WHERE slot_key IN (SELECT old FROM notice_fix)`,
      params: [],
    },
    {
      why: "what was muted stays muted",
      sql: `UPDATE OR IGNORE mutes SET target = f.new, key = CASE kind WHEN 'subject' THEN f.new ELSE key END
FROM notice_fix f WHERE kind IN ('thread', 'subject') AND f.old = mutes.target`,
      params: [],
    },
    {
      why: "a push still queued for a file would open a page that's gone",
      sql: `DELETE FROM push_queue WHERE key LIKE '%|File|%'`,
      params: [],
    },
    {
      why: "involvement search: a file it has as an issue too",
      sql: `DELETE FROM involved_fts WHERE rowid IN (SELECT f.involved_id FROM involved f
  JOIN json_each(?2) p ON p.key = f.key JOIN involved i ON i.repo_id = ?1 AND i.kind = 'issue' AND i.key = CAST(p.value AS TEXT)
  WHERE f.repo_id = ?1 AND f.kind = 'file')`,
      params: [repo, numbers],
    },
    {
      why: "its row",
      sql: `DELETE FROM involved WHERE involved_id IN (SELECT f.involved_id FROM involved f
  JOIN json_each(?2) p ON p.key = f.key JOIN involved i ON i.repo_id = ?1 AND i.kind = 'issue' AND i.key = CAST(p.value AS TEXT)
  WHERE f.repo_id = ?1 AND f.kind = 'file')`,
      params: [repo, numbers],
    },
    {
      why: "the other files it was in, as their issues",
      sql: `UPDATE OR IGNORE involved SET kind = 'issue', key = CAST(p.value AS TEXT)
FROM json_each(?2) p WHERE involved.repo_id = ?1 AND involved.kind = 'file' AND p.key = involved.key`,
      params: [repo, numbers],
    },
    {
      why: "a file that's no issue: done, so nobody is shown it",
      sql: `UPDATE threads SET unread = 0, done = 1 WHERE ${IS_FILE} AND (unread <> 0 OR done <> 1)`,
      params: [],
    },
    {
      why: "and never offered again",
      sql: `UPDATE slots SET delivered = fired, due = NULL, held = 0, lease = NULL, lease_until = NULL
WHERE ${IS_FILE} AND (due IS NOT NULL OR held <> 0 OR lease IS NOT NULL OR delivered IS NOT fired)`,
      params: [],
    },
    { why: "", sql: "DROP TABLE notice_keep", params: [] },
    { why: "", sql: "DROP TABLE notice_fix", params: [] },
  ];
}

if (import.meta.main) {
  const [, , id, tsv] = process.argv;
  const repo = Number(id);
  if (!Number.isSafeInteger(repo) || repo <= 0 || tsv === undefined)
    throw new Error("node file-notices.ts <repository id> <issue-numbers.tsv>");
  const pairs = readFileSync(tsv, "utf8")
    .split("\n")
    .filter((l) => l.trim() !== "")
    .map((l): [string, number] => {
      const [path = "", n = ""] = l.split("\t");
      if (!path.endsWith(".md") || !/^\d+$/.test(n))
        throw new Error("not a path and a number: " + l);
      return [path, Number(n)];
    });
  const numbers = JSON.stringify(Object.fromEntries(pairs));
  console.log(
    JSON.stringify(
      {
        before: disagree(repo, numbers),
        run: statements(repo, numbers),
        after: LEFT,
      },
      null,
      1,
    ),
  );
}
