// file-notices-gone.ts on an Inbox's own tables, made by githost's migrations.
//   GITHOST=<clone with apps/repo/migrations> node --test file-notices-gone.test.ts
import assert from "node:assert/strict";
import { readdirSync, readFileSync } from "node:fs";
import { DatabaseSync } from "node:sqlite";
import { test } from "node:test";
import type { Statement } from "./file-notices.ts";
import { AFTER, BEFORE, statements } from "./file-notices-gone.ts";

const DIR = (process.env.GITHOST ?? "../../../../githost") + "/apps/repo/migrations/";
const files = (aspect: string): string[] =>
  readdirSync(DIR + aspect)
    .filter((f) => f.endsWith(".sql"))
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

function put(
  db: DatabaseSync,
  type: "File" | "Issue",
  id: string,
  done: 0 | 1,
): { key: string; thread: number } {
  const key = `7|${type}|${id}`;
  const subject = JSON.stringify({
    type,
    title: key,
    url: "/x",
    ...(type === "Issue" ? { number: Number(id) } : { path: id }),
  });
  const t = db
    .prepare(
      "INSERT INTO threads (key, repo_id, subject, reason, unread, done, updated_at) VALUES (?, 7, ?, 'assign', 0, ?, 10) RETURNING thread_id AS id",
    )
    .get(key, subject, done) as { id: number };
  db.prepare(
    "INSERT INTO slots (key, repo_id, subject, reason, seen_facets, now_facets, fired, delivered, due, at, updated_at) VALUES (?, 7, ?, 'assign', '{}', '{}', 'f', 'f', NULL, 10, 10)",
  ).run(key, subject);
  db.prepare("INSERT INTO asks (key, outside) VALUES (?, 1)").run(key);
  db.prepare("INSERT INTO mention_pending (slot_key, repo_id, seq) VALUES (?, 7, 1)").run(key);
  db.prepare(
    "INSERT INTO mutes (kind, key, target, repo_id, label, until, created_at) VALUES ('subject', ?, ?, 7, 'x', NULL, 1)",
  ).run(key, key);
  db.prepare("INSERT INTO viewing (thread_id, until) VALUES (?, 99)").run(t.id);
  return { key, thread: t.id };
}

const exec = (db: DatabaseSync, s: Statement): unknown[] => db.prepare(s.sql).all(...s.params);
const n = (db: DatabaseSync, s: Statement): unknown => Object(exec(db, s)[0]).n;
const count = (db: DatabaseSync, table: string): number =>
  Number(Object(db.prepare(`SELECT count(*) AS n FROM ${table}`).get()).n);
function run(db: DatabaseSync): void {
  db.exec("BEGIN");
  for (const s of statements()) exec(db, s);
  db.exec("COMMIT");
}

void test("deletes done File notifications with what hangs off them, and keeps an issue's", () => {
  const db = inbox();
  put(db, "File", "issues/a.md", 1);
  put(db, "File", "decisions/b.md", 1);
  const issue = put(db, "Issue", "3", 0);
  db.prepare(
    "INSERT INTO involved (repo_id, kind, key, title, updated_at) VALUES (7, 'file', 'issues/a.md', 'A', 10)",
  ).run();
  db.prepare(
    "INSERT INTO involved (repo_id, kind, key, title, updated_at) VALUES (7, 'issue', '3', 'Three', 10)",
  ).run();
  db.prepare(
    "INSERT INTO involved_fts (rowid, title) SELECT involved_id, title FROM involved",
  ).run();
  assert.equal(n(db, BEFORE), 0);
  assert.notEqual(n(db, AFTER), 0);
  run(db);
  assert.equal(n(db, AFTER), 0);
  assert.deepEqual(
    [
      "threads",
      "slots",
      "asks",
      "mention_pending",
      "mutes",
      "viewing",
      "involved",
      "involved_fts",
    ].map((t) => [t, count(db, t)]),
    [
      ["threads", 1],
      ["slots", 1],
      ["asks", 1],
      ["mention_pending", 1],
      ["mutes", 1],
      ["viewing", 1],
      ["involved", 1],
      ["involved_fts", 1],
    ],
  );
  assert.equal(Object(db.prepare("SELECT key FROM threads").get()).key, issue.key);
  run(db);
  assert.equal(n(db, AFTER), 0);
  assert.equal(count(db, "threads"), 1);
});

void test("before counts a File notification that is still open or due", () => {
  const db = inbox();
  put(db, "File", "issues/a.md", 0);
  assert.equal(n(db, BEFORE), 1);
  db.prepare("UPDATE threads SET done = 1").run();
  db.prepare("UPDATE slots SET due = 5").run();
  assert.equal(n(db, BEFORE), 1);
});
