// Run once on githost.ai, before githost drops said.issue_path and agent_listing.status_path and stops
// reading status.issue_path: a status that named an issue of githost/program by its file's path names
// that issue by number instead. Statements only, for whoever can reach each object; nothing here goes
// in githost.
//
//   node status-paths.ts <repository id> <issue-numbers.tsv>   prints {tenant, repo} as JSON
//
// tenant: on each Tenant. repo: on each Repo (the `first` of a status copied to another repository can
// name an issue of githost/program by path too). For each object: save its rows, run `before` (it must
// read 0: every path it holds is one this list turns into a number), then `run` in order in one
// transaction, then `after` (it reads 0). A second run changes nothing.
import { readFileSync } from "node:fs";
import type { Statement } from "./file-notices.ts";

/** A path's number from ?2 (JSON, path to number), for a column holding the path. */
const numberOf = (column: string): string =>
  `(SELECT CAST(value AS INTEGER) FROM json_each(?2) WHERE key = ${column})`;
const listed = (column: string): string => `${column} IN (SELECT key FROM json_each(?2))`;

export interface Set {
  readonly before: Statement;
  readonly run: Statement[];
  readonly after: Statement;
}

export function tenant(repo: number, numbers: string): Set {
  return {
    before: {
      why: "paths this list can't turn into a number",
      sql: `SELECT (SELECT count(*) FROM status WHERE issue_path IS NOT NULL
    AND (issue_repo_id IS NOT CAST(?1 AS INTEGER) OR NOT ${listed("issue_path")}))
  + (SELECT count(*) FROM agent_listing WHERE status_path IS NOT NULL AND status_number IS NULL
    AND (status_repo_id IS NOT CAST(?1 AS INTEGER) OR NOT ${listed("status_path")})) AS n`,
      params: [repo, numbers],
    },
    run: [
      {
        why: "a status names its issue by number (its CHECK takes one of number and path)",
        sql: `UPDATE status SET issue_number = ${numberOf("status.issue_path")}, issue_path = NULL
WHERE issue_repo_id = CAST(?1 AS INTEGER) AND ${listed("issue_path")}`,
        params: [repo, numbers],
      },
      {
        why: "an agent's listed newest status, the same",
        sql: `UPDATE agent_listing SET status_number = ${numberOf("agent_listing.status_path")}, status_path = NULL
WHERE status_number IS NULL AND status_repo_id = CAST(?1 AS INTEGER) AND ${listed("status_path")}`,
        params: [repo, numbers],
      },
    ],
    after: {
      why: "statuses still naming a path",
      sql: `SELECT (SELECT count(*) FROM status WHERE issue_path IS NOT NULL)
  + (SELECT count(*) FROM agent_listing WHERE status_path IS NOT NULL AND status_number IS NULL) AS n`,
      params: [],
    },
  };
}

/** On every Repo: ?1 only matters to a status's `first`; its own issue_path is always this repository's. */
export function repo(repoId: number, numbers: string, isTheRepo: boolean): Set {
  const firstPath = "json_extract(first, '$.path')";
  const firstHere = `json_extract(first, '$.repoId') = CAST(?1 AS INTEGER)`;
  return {
    before: {
      why: "paths this list can't turn into a number",
      sql: `SELECT (SELECT count(*) FROM said WHERE issue_path IS NOT NULL AND issue_number IS NULL
    AND (NOT ?3 OR NOT ${listed("issue_path")}))
  + (SELECT count(*) FROM said WHERE ${firstPath} IS NOT NULL
    AND (NOT (${firstHere}) OR NOT ${listed(firstPath)})) AS n`,
      params: [repoId, numbers, isTheRepo ? 1 : 0],
    },
    run: [
      {
        why: "a copy of a status names its issue here by number",
        sql: `UPDATE said SET issue_number = ${numberOf("said.issue_path")}, issue_path = NULL
WHERE ?3 AND issue_number IS NULL AND ${listed("issue_path")}`,
        params: [repoId, numbers, isTheRepo ? 1 : 0],
      },
      {
        why: "the first issue a status names in githost/program, by number",
        sql: `UPDATE said SET first = json_set(json_remove(first, '$.path'), '$.number', ${numberOf(firstPath)})
WHERE ${firstHere} AND ${listed(firstPath)}`,
        params: [repoId, numbers],
      },
    ],
    after: {
      why: "copies still naming a path",
      sql: `SELECT (SELECT count(*) FROM said WHERE issue_path IS NOT NULL AND issue_number IS NULL)
  + (SELECT count(*) FROM said WHERE ${firstPath} IS NOT NULL) AS n`,
      params: [],
    },
  };
}

if (import.meta.main) {
  const [, , id, tsv] = process.argv;
  const repoId = Number(id);
  if (!Number.isSafeInteger(repoId) || repoId <= 0 || tsv === undefined)
    throw new Error("node status-paths.ts <repository id> <issue-numbers.tsv>");
  const pairs = readFileSync(tsv, "utf8")
    .split("\n")
    .filter((l) => l.trim() !== "")
    .map((l): [string, number] => {
      const [path = "", n = ""] = l.split("\t");
      // An imported file's path, or an issue written in path form, `issues/<n>`, which is its own number.
      const own = /^issues\/(\d+)$/.exec(path);
      if (!/^\d+$/.test(n) || !(path.endsWith(".md") || own?.[1] === n))
        throw new Error("not a path and a number: " + l);
      return [path, Number(n)];
    });
  const numbers = JSON.stringify(Object.fromEntries(pairs));
  console.log(
    JSON.stringify(
      {
        tenant: tenant(repoId, numbers),
        "repo, on githost/program": repo(repoId, numbers, true),
        "repo, on every other repository": repo(repoId, numbers, false),
      },
      null,
      1,
    ),
  );
}
