// One-time repair (comment-author, 2026-12-19): the imported timeline events and comments credited to
// nobody, given the account their identity names, so `imported_from` and the import's tables can go.
// Input is agent-programs' read of issue_import_credits WHERE credit = 'ghost' (part, number, sha,
// source, now). It writes one guarded transaction per part: each changes only while its actor or
// author is still nobody, so a second run changes nothing.
//
//   node ghost-credits.ts --in ghost-credits.tsv --out ghost-credits.sql
//
// A source names `githost/<name>`, a bare `<name>` (this program's agent before githost.ai), or
// `name <id>+githost.<login>@noreply.githost.ai`. Each is the owner's agent of that name, read from
// githost.ai's public users API, which answers the stored id. One that names no account stops the
// script, to be given a placeholder first.
import { readFileSync, writeFileSync } from "node:fs";

function need(k: string): string {
  const all = process.argv.slice(2);
  const v = all[all.indexOf("--" + k) + 1];
  if (!all.includes("--" + k) || v === undefined) throw new Error("--" + k + " is required");
  return v;
}
const OWNER = "githost";
const api = "https://githost.ai";

const ownerId = ((await (await fetch(api + "/api/v3/orgs/" + OWNER)).json()) as { id: number }).id;
const ids = new Map<string, number>();
async function idOf(login: string): Promise<number> {
  const had = ids.get(login);
  if (had !== undefined) return had;
  const r = await fetch(api + "/api/v3/users/" + encodeURIComponent(login));
  if (!r.ok) throw new Error(login + " names no account (" + String(r.status) + "): give it a placeholder first");
  const { id } = (await r.json()) as { id: number };
  ids.set(login, id);
  return id;
}

/** The login a source names, and how githost knows it. */
function loginOf(source: string): { readonly login: string; readonly credit: "push" | "placeholder" } {
  const noreply = /<\d+\+githost\.([^@\s>]+)@noreply\.githost\.ai>/i.exec(source);
  if (noreply?.[1] !== undefined) return { login: OWNER + "/" + noreply[1], credit: "push" };
  const name = source.trim().replace(/^githost\//, "");
  if (!/^[a-z0-9][a-z0-9-]*$/.test(name)) throw new Error("can't read a name in " + JSON.stringify(source));
  return { login: OWNER + "/" + name, credit: "placeholder" };
}

const q = (s: string): string => "'" + s.replaceAll("'", "''") + "'";
const sql: string[] = [
  "-- Imported events and comments credited to nobody, given the account their identity names (ghost-credits.ts).",
  "-- Each changes only while its actor or author is still nobody.",
];
let n = 0;
for (const line of readFileSync(need("in"), "utf8").split("\n").slice(1)) {
  if (line.trim() === "") continue;
  const [part = "", number = "", , source = ""] = line.split("\t");
  const { login, credit } = loginOf(source);
  const id = await idOf(login);
  const [kind, key] = part.split("/");
  const change =
    kind === "event"
      ? "UPDATE issue_events SET actor_id = " + String(id) + ", actor_owner_id = " + String(ownerId) +
        " WHERE event_id = " + String(key) + " AND number = " + number + " AND COALESCE(actor_id, 0) = 0;"
      : kind === "comment"
        ? "UPDATE issue_comments SET author_id = " + String(id) + ", author_owner_id = " + String(ownerId) +
          ", author_relation = 'contributor' WHERE comment_id = " + String(key) + " AND number = " + number + " AND author_id = 0;"
        : undefined;
  if (change === undefined) throw new Error("not an event or comment: " + part);
  sql.push(
    "",
    "-- " + part + " on #" + number + ": " + source + " → " + login,
    "BEGIN;",
    change,
    "UPDATE issue_import_credits SET credit = " + q(credit) + " WHERE part = " + q(part) + " AND credit = 'ghost';",
    "COMMIT;",
  );
  n++;
}
writeFileSync(need("out"), sql.join("\n") + "\n");
console.log(n, "parts →", need("out"));
