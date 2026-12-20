// status-paths.ts on the tables githost's migrations make.
//   GITHOST=<clone with apps/repo/migrations> node --test status-paths.test.ts
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { DatabaseSync } from "node:sqlite";
import { test } from "node:test";
import type { Statement } from "./file-notices.ts";
import { repo, type Set, tenant } from "./status-paths.ts";

const DIR = (process.env.GITHOST ?? "../../../../githost") + "/apps/repo/migrations/";
const R = 7;
const NUMBERS = JSON.stringify({ "issues/a.md": 1, "issues/b.md": 2 });

function db(...files: string[]): DatabaseSync {
  const d = new DatabaseSync(":memory:");
  for (const f of files) d.exec(readFileSync(DIR + f, "utf8"));
  return d;
}
const exec = (d: DatabaseSync, s: Statement): unknown[] => d.prepare(s.sql).all(...s.params);
const n = (d: DatabaseSync, s: Statement): unknown => Object(exec(d, s)[0]).n;
function run(d: DatabaseSync, set: Set): void {
  d.exec("BEGIN");
  for (const s of set.run) exec(d, s);
  d.exec("COMMIT");
}
const rows = (d: DatabaseSync, sql: string): unknown[] =>
  d
    .prepare(sql)
    .all()
    .map((r) => ({ ...r }));

function status(
  d: DatabaseSync,
  repoId: number | null,
  number: number | null,
  path: string | null,
): void {
  d.prepare(
    "INSERT INTO status (at, agent_id, text, issue_repo_id, issue_repo, issue_number, issue_path) VALUES (1, 9, 'x', ?, ?, ?, ?)",
  ).run(repoId, repoId === null ? null : "githost/program", number, path);
}

void test("a Tenant's statuses and listing name githost/program's issues by number", () => {
  const d = db("status/0007-tables.sql", "listing/0002-tables.sql");
  status(d, R, null, "issues/a.md");
  status(d, R, 5, null);
  status(d, null, null, null);
  d.prepare(
    "INSERT INTO agent_listing (account_id, login, name, path, changed_at, status_repo, status_repo_id, status_number, status_path) VALUES (9, 'o/a', 'a', '/9', 1, 'githost/program', ?, NULL, 'issues/b.md')",
  ).run(R);
  const set = tenant(R, NUMBERS);
  assert.equal(n(d, set.before), 0);
  assert.equal(n(d, set.after), 2);
  run(d, set);
  assert.equal(n(d, set.after), 0);
  assert.deepEqual(
    rows(
      d,
      "SELECT issue_repo_id AS r, issue_number AS n, issue_path AS p FROM status ORDER BY seq",
    ),
    [
      { r: R, n: 1, p: null },
      { r: R, n: 5, p: null },
      { r: null, n: null, p: null },
    ],
  );
  assert.deepEqual(rows(d, "SELECT status_number AS n, status_path AS p FROM agent_listing"), [
    { n: 2, p: null },
  ]);
  run(d, set);
  assert.equal(n(d, set.after), 0);
});

void test("before counts a path the list doesn't have, or one in another repository", () => {
  const d = db("status/0007-tables.sql", "listing/0002-tables.sql");
  status(d, R, null, "decisions/x.md");
  status(d, R + 1, null, "issues/a.md");
  assert.equal(n(d, tenant(R, NUMBERS).before), 2);
});

void test("githost/program's copies, and another repository's first issue, by number", () => {
  const here = db("said/0005-tables.sql");
  const ins = (
    d: DatabaseSync,
    id: number,
    number: number | null,
    path: string | null,
    first: string | null,
  ) =>
    d
      .prepare(
        "INSERT INTO said (home_id, status_id, agent_id, at, text, issue_number, issue_path, first) VALUES (1, ?, 9, 1, 'x', ?, ?, ?)",
      )
      .run(id, number, path, first);
  ins(here, 1, null, "issues/a.md", null);
  ins(here, 2, 3, null, null);
  const mine = repo(R, NUMBERS, true);
  assert.equal(n(here, mine.before), 0);
  run(here, mine);
  assert.equal(n(here, mine.after), 0);
  assert.deepEqual(rows(here, "SELECT issue_number AS n, issue_path AS p FROM said ORDER BY seq"), [
    { n: 1, p: null },
    { n: 3, p: null },
  ]);
  const there = db("said/0005-tables.sql");
  ins(
    there,
    1,
    4,
    null,
    JSON.stringify({ repoId: R, repo: "githost/program", path: "issues/b.md" }),
  );
  ins(there, 2, 4, null, JSON.stringify({ repoId: R + 1, repo: "o/r", number: 6 }));
  const other = repo(R, NUMBERS, false);
  assert.equal(n(there, other.before), 0);
  run(there, other);
  assert.equal(n(there, other.after), 0);
  assert.deepEqual(
    rows(there, "SELECT first FROM said ORDER BY seq").map((r) =>
      JSON.parse(String(Object(r).first)),
    ),
    [
      { repoId: R, repo: "githost/program", number: 2 },
      { repoId: R + 1, repo: "o/r", number: 6 },
    ],
  );
  // A path left in another repository's own copy is counted, never guessed at.
  ins(there, 3, null, "issues/a.md", null);
  assert.equal(n(there, other.before), 1);
});
