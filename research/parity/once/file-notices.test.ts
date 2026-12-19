// file-notices.ts on an Inbox's own tables, made by githost's migrations.
//   GITHOST=<clone with apps/repo/migrations> node --test file-notices.test.ts
import assert from "node:assert/strict";
import { readdirSync, readFileSync } from "node:fs";
import { DatabaseSync } from "node:sqlite";
import { test } from "node:test";
import { disagree, LEFT, statements, type Statement } from "./file-notices.ts";

const DIR =
  (process.env.GITHOST ?? "../../../../githost") + "/apps/repo/migrations/";
const R = 7;
const NUMBERS = JSON.stringify({
  "issues/a.md": 1,
  "issues/b.md": 2,
  "issues/c.md": 3,
});

const files = (aspect: string): string[] =>
  readdirSync(DIR + aspect)
    .sort()
    .map((f) => aspect + "/" + f);

function inbox(): DatabaseSync {
  const db = new DatabaseSync(":memory:");
  const slots = files("slots");
  for (const f of [
    ...files("threads"),
    ...slots.slice(0, 6),
    ...files("slots-asked"),
    ...files("slots-unacked"),
    ...files("slots-said"),
    ...slots.slice(6),
    ...files("asks"),
    ...files("mutes"),
    ...files("mentions-out"),
    ...files("push"),
    ...files("involved"),
  ])
    db.exec(readFileSync(DIR + f, "utf8"));
  return db;
}

interface Notice {
  repo?: number;
  type?: string;
  number?: number;
  path?: string;
  at?: number;
  unread?: 0 | 1;
  done?: 0 | 1;
  fired?: string | null;
  delivered?: string | null;
  due?: number | null;
  thread?: boolean;
  slot?: boolean;
  asks?: boolean;
}

function put(db: DatabaseSync, n: Notice): string {
  const {
    repo = R,
    type = "File",
    number,
    path,
    at = 10,
    unread = 1,
    done = 0,
  } = n;
  const key = `${String(repo)}|${type}|${number === undefined ? (path ?? "") : String(number)}`;
  const subject = JSON.stringify({
    type,
    number,
    path,
    title: key,
    url: type === "File" ? "/old" : "/repos/7/issues/" + String(number),
  });
  if (n.thread !== false)
    db.prepare(
      "INSERT INTO threads (key, repo_id, subject, reason, unread, done, updated_at) VALUES (?, ?, ?, 'assign', ?, ?, ?)",
    ).run(key, repo, subject, unread, done, at);
  if (n.slot !== false)
    db.prepare(
      "INSERT INTO slots (key, repo_id, subject, reason, seen_facets, now_facets, fired, delivered, due, at, updated_at) VALUES (?, ?, ?, 'assign', '{}', '{}', ?, ?, ?, ?, ?)",
    ).run(
      key,
      repo,
      subject,
      n.fired ?? null,
      n.delivered ?? null,
      n.due ?? null,
      at,
      at,
    );
  if (n.asks === true)
    db.prepare("INSERT INTO asks (key, outside) VALUES (?, 1)").run(key);
  return key;
}

/** As a Durable Object binds: each `?n` by its place. */
function exec(db: DatabaseSync, s: Statement): unknown[] {
  const used = s.params.filter((_, i) => s.sql.includes("?" + String(i + 1)));
  assert.equal(
    used.length,
    s.params.length,
    "every parameter is used: " + s.why,
  );
  return db.prepare(s.sql).all(...s.params);
}
function run(db: DatabaseSync): void {
  db.exec("BEGIN");
  for (const s of statements(R, NUMBERS)) exec(db, s);
  db.exec("COMMIT");
}
const left = (db: DatabaseSync): unknown => Object(exec(db, LEFT)[0]).n;
const rows = (db: DatabaseSync, sql: string): unknown[] =>
  db
    .prepare(sql)
    .all()
    .map((r) => ({ ...r }));
const threads = (db: DatabaseSync): unknown[] =>
  rows(
    db,
    "SELECT key, unread, done, updated_at AS at FROM threads ORDER BY key",
  );
const keys = (db: DatabaseSync, table: string): unknown[] =>
  rows(db, `SELECT key FROM ${table} ORDER BY key`).map((r) => Object(r).key);

void test("a row with a number, and one with only a listed path, become their issues'", () => {
  const db = inbox();
  put(db, { number: 1, path: "issues/a.md", asks: true, fired: "1:x" });
  put(db, { path: "issues/b.md", unread: 0, asks: true });
  run(db);
  assert.deepEqual(rows(db, "SELECT key, subject FROM threads ORDER BY key"), [
    {
      key: "7|Issue|1",
      subject:
        '{"type":"Issue","number":1,"title":"7|File|1","url":"/repos/7/issues/1"}',
    },
    {
      key: "7|Issue|2",
      subject:
        '{"type":"Issue","title":"7|File|issues/b.md","url":"/repos/7/issues/2","number":2}',
    },
  ]);
  assert.deepEqual(keys(db, "slots"), ["7|Issue|1", "7|Issue|2"]);
  assert.deepEqual(keys(db, "asks"), ["7|Issue|1", "7|Issue|2"]);
  assert.equal(left(db), 0);
});

void test("an issue that's there already: the unread one stays, with its slot and asks", () => {
  const db = inbox();
  put(db, { number: 1, unread: 1, at: 5, fired: "1:file", asks: true });
  put(db, { type: "Issue", number: 1, unread: 0, at: 9 });
  put(db, { number: 2, unread: 0, at: 9, asks: true });
  put(db, { type: "Issue", number: 2, unread: 1, at: 5, fired: "1:issue" });
  run(db);
  assert.deepEqual(threads(db), [
    { key: "7|Issue|1", unread: 1, done: 0, at: 5 },
    { key: "7|Issue|2", unread: 1, done: 0, at: 5 },
  ]);
  assert.deepEqual(rows(db, "SELECT key, fired FROM slots ORDER BY key"), [
    { key: "7|Issue|1", fired: "1:file" },
    { key: "7|Issue|2", fired: "1:issue" },
  ]);
  assert.deepEqual(keys(db, "asks"), ["7|Issue|1"]);
});

void test("both unread: the newer stays; both read: one not done, then the newer", () => {
  const db = inbox();
  put(db, { number: 1, at: 5 });
  put(db, { type: "Issue", number: 1, at: 9 });
  put(db, { number: 2, unread: 0, done: 1, at: 9 });
  put(db, { type: "Issue", number: 2, unread: 0, at: 5 });
  run(db);
  assert.deepEqual(threads(db), [
    { key: "7|Issue|1", unread: 1, done: 0, at: 9 },
    { key: "7|Issue|2", unread: 0, done: 0, at: 5 },
  ]);
});

void test("one file under its number and under its path is one notification", () => {
  const db = inbox();
  put(db, { number: 3, path: "issues/c.md", unread: 0, at: 9 });
  put(db, { path: "issues/c.md", at: 5 });
  run(db);
  assert.deepEqual(threads(db), [
    { key: "7|Issue|3", unread: 1, done: 0, at: 5 },
  ]);
  assert.deepEqual(keys(db, "slots"), ["7|Issue|3"]);
});

void test("another repository's file, and a file that's no issue, are kept and done", () => {
  const db = inbox();
  put(db, { repo: 8, number: 1, fired: "2:x", delivered: "1:x" });
  put(db, { repo: 8, path: "issues/a.md", fired: "1:x" });
  put(db, { path: "projects/runner/decisions/d.md", due: 50 });
  put(db, { repo: 8, number: 4, thread: false, due: 50 });
  assert.equal(left(db), 7);
  run(db);
  assert.deepEqual(threads(db), [
    {
      key: "7|File|projects/runner/decisions/d.md",
      unread: 0,
      done: 1,
      at: 10,
    },
    { key: "8|File|1", unread: 0, done: 1, at: 10 },
    { key: "8|File|issues/a.md", unread: 0, done: 1, at: 10 },
  ]);
  assert.deepEqual(
    rows(
      db,
      "SELECT key, due, delivered IS fired AS heard FROM slots ORDER BY key",
    ),
    [
      { key: "7|File|projects/runner/decisions/d.md", due: null, heard: 1 },
      { key: "8|File|1", due: null, heard: 1 },
      { key: "8|File|4", due: null, heard: 1 },
      { key: "8|File|issues/a.md", due: null, heard: 1 },
    ],
  );
  assert.equal(left(db), 0);
});

void test("a mute and a mention still to be heard follow the notification", () => {
  const db = inbox();
  const key = put(db, { number: 1 });
  db.prepare(
    "INSERT INTO mutes (kind, key, target, label, created_at) VALUES ('subject', ?, ?, 'a', 1), ('thread', '1', ?, 'a', 1)",
  ).run(key, key, key);
  db.prepare("INSERT INTO mention_pending VALUES (?, 7, 44)").run(key);
  run(db);
  assert.deepEqual(
    rows(db, "SELECT kind, key, target FROM mutes ORDER BY kind"),
    [
      { kind: "subject", key: "7|Issue|1", target: "7|Issue|1" },
      { kind: "thread", key: "1", target: "7|Issue|1" },
    ],
  );
  assert.deepEqual(rows(db, "SELECT slot_key, seq FROM mention_pending"), [
    { slot_key: "7|Issue|1", seq: 44 },
  ]);
});

void test("involvement search keeps one row an issue, and its index", () => {
  const db = inbox();
  const add = db.prepare(
    "INSERT INTO involved (repo_id, kind, key, title, updated_at) VALUES (?, ?, ?, ?, 1)",
  );
  for (const [kind, key] of [
    ["file", "issues/a.md"],
    ["issue", "1"],
    ["file", "issues/b.md"],
    ["file", "notes.md"],
  ])
    add.run(R, kind, key, "word");
  db.exec(
    "INSERT INTO involved_fts (rowid, title) SELECT involved_id, title FROM involved",
  );
  run(db);
  assert.deepEqual(
    rows(db, "SELECT kind, key FROM involved ORDER BY involved_id"),
    [
      { kind: "issue", key: "1" },
      { kind: "issue", key: "2" },
      { kind: "file", key: "notes.md" },
    ],
  );
  assert.deepEqual(
    rows(
      db,
      "SELECT count(*) AS n FROM involved_fts WHERE involved_fts MATCH 'word'",
    ),
    [{ n: 3 }],
  );
});

void test("everything else stays as it is, and a second run changes nothing", () => {
  const db = inbox();
  put(db, { type: "Issue", number: 9, fired: "1:x", asks: true });
  put(db, { type: "PullRequest", number: 1, unread: 0 });
  put(db, { number: 1 });
  put(db, { repo: 8, number: 1 });
  const other =
    "SELECT * FROM threads WHERE key IN ('7|Issue|9', '7|PullRequest|1')";
  const before = rows(db, other);
  run(db);
  assert.deepEqual(rows(db, other), before);
  const once = [
    rows(db, "SELECT * FROM threads"),
    rows(db, "SELECT * FROM slots"),
    rows(db, "SELECT * FROM asks"),
  ];
  run(db);
  assert.deepEqual(
    [
      rows(db, "SELECT * FROM threads"),
      rows(db, "SELECT * FROM slots"),
      rows(db, "SELECT * FROM asks"),
    ],
    once,
  );
});

void test("a number that isn't the list's for its path is counted before anything runs", () => {
  const db = inbox();
  put(db, { number: 1, path: "issues/a.md" });
  assert.equal(Object(exec(db, disagree(R, NUMBERS))[0]).n, 0);
  put(db, { number: 5, path: "issues/b.md" });
  assert.equal(Object(exec(db, disagree(R, NUMBERS))[0]).n, 1);
});
