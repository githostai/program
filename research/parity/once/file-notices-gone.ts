// Run once on every Inbox of githost.ai, after file-notices.ts: the notifications that still name an issue
// file, all marked done by it, are deleted with everything that hangs off them. githost main no longer reads
// a File subject (it skips such a row), so nobody can see or reach these; they go so the tables say what they
// are. Written for the Inbox's tables on githost main after slots/0008 (no lease columns).
//
//   node file-notices-gone.ts   prints {before, run, after} as JSON
//
// For each Inbox: save its rows, run `before` (it must read 0: every File row is done and nothing is due),
// then `run` in order in one transaction, then `after` (it reads 0). A second run changes nothing.
import type { Statement } from "./file-notices.ts";

const IS_FILE = "json_extract(subject, '$.type') = 'File'";
/** Every key a File notification has: its thread's and its slot's. */
const KEYS = `SELECT key FROM threads WHERE ${IS_FILE} UNION SELECT key FROM slots WHERE ${IS_FILE}`;
const THREADS = `SELECT thread_id FROM threads WHERE ${IS_FILE}`;

/** Must read 0 before the run: a File row that is still open or due would be lost unseen. */
export const BEFORE: Statement = {
  why: "File notifications that aren't done, or are still due",
  sql: `SELECT (SELECT count(*) FROM threads WHERE ${IS_FILE} AND (done = 0 OR unread <> 0))
  + (SELECT count(*) FROM slots WHERE ${IS_FILE} AND (due IS NOT NULL OR held <> 0 OR delivered IS NOT fired)) AS n`,
  params: [],
};

/** Reads 0 once the run is done: nothing anywhere names a File notification. */
export const AFTER: Statement = {
  why: "rows that still name a File notification",
  sql: `SELECT (SELECT count(*) FROM threads WHERE ${IS_FILE})
  + (SELECT count(*) FROM slots WHERE ${IS_FILE})
  + (SELECT count(*) FROM asks WHERE key LIKE '%|File|%')
  + (SELECT count(*) FROM mention_pending WHERE slot_key LIKE '%|File|%')
  + (SELECT count(*) FROM mutes WHERE kind IN ('thread', 'subject') AND target LIKE '%|File|%')
  + (SELECT count(*) FROM push_queue WHERE key LIKE '%|File|%')
  + (SELECT count(*) FROM involved WHERE kind = 'file') AS n`,
  params: [],
};

/** In order, in one transaction. Children first, while the File threads and slots are still there to name them. */
export function statements(): Statement[] {
  return [
    {
      why: "a File thread's open-on-screen mark",
      sql: `DELETE FROM viewing WHERE thread_id IN (${THREADS})`,
      params: [],
    },
    {
      why: "pushes queued for a File thread",
      sql: `DELETE FROM push_queue WHERE thread_id IN (${THREADS}) OR key LIKE '%|File|%'`,
      params: [],
    },
    {
      why: "mutes of a File thread or subject (a mute's target is the slot key)",
      sql: `DELETE FROM mutes WHERE kind IN ('thread', 'subject') AND (target IN (${KEYS}) OR target LIKE '%|File|%')`,
      params: [],
    },
    {
      why: "mentions waiting on a File slot",
      sql: `DELETE FROM mention_pending WHERE slot_key IN (${KEYS}) OR slot_key LIKE '%|File|%'`,
      params: [],
    },
    {
      why: "asks about a File subject",
      sql: `DELETE FROM asks WHERE key IN (${KEYS}) OR key LIKE '%|File|%'`,
      params: [],
    },
    { why: "the File slots", sql: `DELETE FROM slots WHERE ${IS_FILE}`, params: [] },
    { why: "the File threads", sql: `DELETE FROM threads WHERE ${IS_FILE}`, params: [] },
    {
      why: "the search text of a file the person was involved in",
      sql: "DELETE FROM involved_fts WHERE rowid IN (SELECT involved_id FROM involved WHERE kind = 'file')",
      params: [],
    },
    {
      why: "files the person was involved in",
      sql: "DELETE FROM involved WHERE kind = 'file'",
      params: [],
    },
  ];
}

if (import.meta.main)
  console.log(JSON.stringify({ before: BEFORE, run: statements(), after: AFTER }, null, 2));
