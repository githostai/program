// One-time repair (comment-author, 2026-12-19): the paths to issue files that githost/program's links
// call left in issues' and comments' text (parity-record's links-left-on-program.tsv), each made its
// issue's number. It reads each text as it stands now and writes one statement per text, which
// changes it only while it is still exactly that text: text only, no version, event or notification.
// The issues these name don't list where they were mentioned before the import.
//
//   node links-left.ts --list links-left-on-program.tsv --repo githost/program --out <dir>
//
// Reads through `gh api --hostname githost.ai`, signed in as the caller.
import { execFileSync } from "node:child_process";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";

function need(k: string): string {
  const all = process.argv.slice(2);
  const v = all[all.indexOf("--" + k) + 1];
  if (!all.includes("--" + k) || v === undefined) throw new Error("--" + k + " is required");
  return v;
}
const repo = need("repo");
const out = need("out");

interface Row {
  readonly issue: number;
  readonly path: string;
  readonly number: string;
  readonly comment: number | null;
}
const rows: Row[] = readFileSync(need("list"), "utf8")
  .split("\n")
  .filter((l) => l !== "" && !l.startsWith("# "))
  .map((l) => {
    const [issue = "", , path = "", number = "", where = ""] = l.split("\t");
    const comment = /#issuecomment-(\d+)$/.exec(where)?.[1];
    return { issue: Number(issue.replace("#", "")), path, number, comment: comment === undefined ? null : Number(comment) };
  });

const read = (p: string): string =>
  (JSON.parse(execFileSync("gh", ["api", "--hostname", "githost.ai", p], { encoding: "utf8" })) as { body: string }).body;

const escape = (s: string): string => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
/** `text` with each of `paths` made its number: a link to it whole, else the path where it stands alone. */
function rewrite(text: string, paths: readonly Row[]): string {
  let t = text;
  for (const { path, number } of [...paths].sort((a, b) => b.path.length - a.path.length)) {
    const p = escape(path);
    t = t.replace(new RegExp("\\[([^\\]]*)\\]\\(" + p + "\\)", "g"), (_, label: string) =>
      label === path || label === "" ? number : label + " (" + number + ")",
    );
    t = t.replace(new RegExp("(?<![\\w./-])" + p + "(?![\\w/-])", "g"), number);
  }
  return t;
}

const q = (s: string): string => "'" + s.replaceAll("'", "''") + "'";
const sql: string[] = [
  "-- Paths to issue files left in githost/program's issues and comments, each made its number (links-left.ts).",
  "-- Each changes a text only while it is exactly as read; text only. The issues named don't list where",
  "-- they were mentioned before the import.",
];
const groups = new Map<string, Row[]>();
for (const r of rows) {
  const key = r.comment === null ? "issue/" + String(r.issue) : "comment/" + String(r.comment);
  groups.set(key, [...(groups.get(key) ?? []), r]);
}
let changed = 0;
for (const [key, paths] of groups) {
  const [kind, id] = key.split("/");
  const before = read("repos/" + repo + (kind === "issue" ? "/issues/" + id : "/issues/comments/" + id));
  const after = rewrite(before, paths);
  if (after === before) {
    console.error(key + ": nothing to change (" + paths.map((p) => p.path).join(", ") + ")");
    continue;
  }
  changed++;
  sql.push(
    "",
    "-- " + key + " (#" + String(paths[0]?.issue) + "): " + paths.map((p) => p.path + " → " + p.number).join(", "),
    kind === "issue"
      ? "UPDATE issues SET body = " + q(after) + " WHERE number = " + id + " AND body = " + q(before) + ";"
      : "UPDATE issue_comments SET body = " + q(after) + " WHERE comment_id = " + id + " AND body = " + q(before) + ";",
  );
}
mkdirSync(out, { recursive: true });
writeFileSync(out + "/links-left.sql", sql.join("\n") + "\n");
console.log(changed, "texts of", groups.size, "→", out + "/links-left.sql");
