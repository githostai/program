// One-time repair (comment-author, 2026-12-19): when each imported issue in githost/program was really
// closed, and by whom, read from the history of its file; and the authors and times of the imported
// comments credited to nobody. It writes a table to check and SQL statements to run in the
// repository's Durable Object, one transaction per issue or comment. It changes nothing by itself.
//
//   node closing-times.ts --clone <program clone> --ref <commit that still has the files>
//     --numbers issue-numbers.tsv --mapping <.githost/imported-identities.yml> --out <dir>
//     [--comments <file>]   (comment id, issue number, comment file path: a line each, tab-separated)
//
// Rules, the same as the importer's where it had one:
// - An issue file is closed while its front matter says `state: done`. Its closing is the last commit
//   that turned it done; for a file added already done, that's the commit that added it.
// - The time is the commit's author time; the closer is whom its author names: a noreply address
//   `<id>+githost.<login>@noreply.githost.ai` names that account, and `<name>@agents.invalid` names
//   the account the owner's identity mapping gives, or else the owner's agent `githost/<name>`, as
//   does `<id>+<name>@noreply.localhost`, the same program's agent on its local githost before.
//   Anything else names nobody, and its statement leaves the closer as it is.
// - Account ids are read from githost.ai's public users API, which answers the stored id.
import { execFileSync } from "node:child_process";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";

function argv(k: string): string | undefined {
  const all = process.argv.slice(2);
  const i = all.indexOf("--" + k);
  return i >= 0 ? all[i + 1] : undefined;
}
const need = (k: string): string => {
  const v = argv(k);
  if (v === undefined) throw new Error("--" + k + " is required");
  return v;
};
const clone = need("clone");
const ref = need("ref");
const out = need("out");
const api = argv("api") ?? "https://githost.ai";
const OWNER = "githost";
const repoName = argv("repo") ?? "githost/program";

const git = (...a: string[]): string =>
  execFileSync("git", ["-C", clone, ...a], { encoding: "utf8", maxBuffer: 1 << 28 });

const mappedIn = git("log", "-1", "--format=%H", ref, "--", ".githost/imported-identities.yml").trim();

// ---- the owner's identity mapping: identities: {email: owner/agent}
const mapping = new Map<string, string>();
for (const line of readFileSync(need("mapping"), "utf8").split("\n")) {
  const m = /^\s+([^:\s]+@[^:\s]+):\s*(\S+)\s*$/.exec(line);
  if (m?.[1] !== undefined && m[2] !== undefined) mapping.set(m[1].toLowerCase(), m[2]);
}

const NOREPLY = /^(\d+)\+githost\.([^@\s]+)@noreply\.githost\.ai$/i;
const LEGACY = /^([^@\s]+)@agents\.invalid$/i;
// An agent of this program's local githost before githost.ai, which the owner's placeholder of that name stands for.
const LOCAL = /^\d+\+([^@\s]+)@noreply\.localhost$/i;

/** The login an author's email names, as the rules above say, and how; undefined for nobody. */
function loginOf(email: string): { readonly login: string; readonly credit: "push" | "mapped" | "placeholder" } | undefined {
  const e = email.trim().toLowerCase();
  const n = NOREPLY.exec(e);
  if (n?.[2] !== undefined) return { login: OWNER + "/" + n[2], credit: "push" };
  const mapped = mapping.get(e);
  if (mapped !== undefined) return { login: mapped, credit: "mapped" };
  const l = LEGACY.exec(e) ?? LOCAL.exec(e);
  return l?.[1] === undefined ? undefined : { login: OWNER + "/" + l[1], credit: "placeholder" };
}

const ids = new Map<string, number | null>();
async function idOf(login: string): Promise<number | null> {
  const had = ids.get(login);
  if (had !== undefined) return had;
  const r = await fetch(api + "/api/v3/users/" + encodeURIComponent(login));
  const id = r.ok ? ((await r.json()) as { id: number }).id : null;
  ids.set(login, id);
  return id;
}
const ownerId = await (async () => {
  const r = await fetch(api + "/api/v3/orgs/" + OWNER);
  return ((await r.json()) as { id: number }).id;
})();

interface Commit {
  readonly sha: string;
  readonly at: number;
  readonly name: string;
  readonly email: string;
}
function history(path: string): Commit[] {
  return git("log", "--reverse", "--format=%H%x09%at%x09%an%x09%ae", ref, "--", path)
    .split("\n")
    .filter((l) => l !== "")
    .map((l) => {
      const [sha = "", at = "0", name = "", email = ""] = l.split("\t");
      return { sha, at: Number(at) * 1000, name, email };
    });
}
function stateAt(sha: string, path: string): string | undefined {
  let text: string;
  try {
    text = git("show", sha + ":" + path);
  } catch {
    return undefined;
  }
  const front = /^---\n([\s\S]*?)\n---/.exec(text)?.[1] ?? "";
  return /^state:\s*(\S+)\s*$/m.exec(front)?.[1];
}

const repoId = argv("repo-id") !== undefined ? Number(argv("repo-id")) : await (async () => {
  const r = await fetch(api + "/api/v3/repos/" + repoName);
  if (!r.ok) throw new Error(repoName + ": " + String(r.status));
  return ((await r.json()) as { id: number }).id;
})();
const tenant: string[] = [
  "-- The organization's copy of each issue's closing time (its list of issues and pull requests), as the issue's.",
];
const q = (s: string): string => "'" + s.replaceAll("'", "''") + "'";
const iso = (ms: number): string => new Date(ms).toISOString();

const rows: string[] = [
  ["number", "path", "closed_at", "sha", "author", "closer", "closer_id"].join("\t"),
];
const sql: string[] = [
  "-- Closing times and closers of issues imported from files, from each file's history (closing-times.ts).",
  "-- Each changes only an issue that is still closed at the moment it was opened, or that names no closer.",
];
const numbers = readFileSync(need("numbers"), "utf8")
  .split("\n")
  .filter((l) => l !== "" && !l.startsWith("#"))
  .map((l) => l.split("\t"))
  .map(([path = "", n = ""]) => ({ path, number: Number(n) }));

for (const { path, number } of numbers) {
  const commits = history(path);
  let closing: Commit | undefined;
  let was = false;
  for (const c of commits) {
    const state = stateAt(c.sha, path);
    if (state === undefined) continue; // a commit that took the file away
    const done = state === "done";
    if (done && !was) closing = c;
    if (!done) closing = undefined;
    was = done;
  }
  if (closing === undefined) continue; // open in its file
  const who_ = loginOf(closing.email);
  const login = who_?.login;
  const id = login === undefined ? null : await idOf(login);
  rows.push(
    [number, path, iso(closing.at), closing.sha, closing.name + " <" + closing.email + ">", login ?? "", id ?? ""].join("\t"),
  );
  const who = id === null ? "" : ", closed_by_id = " + String(id) + ", closed_by_owner_id = " + String(ownerId);
  const by = id === null ? "NULL" : String(id);
  const ownerBy = id === null ? "NULL" : String(ownerId);
  sql.push(
    "",
    "-- #" + String(number) + " " + path + ": closed " + iso(closing.at) + " in " + closing.sha.slice(0, 12) + " by " + (login ?? "nobody"),
    "BEGIN;",
    // The time, where the import gave only the opening's.
    "UPDATE issues SET closed_at = " + String(closing.at) + who + ", version = version + 1" +
      " WHERE number = " + String(number) + " AND state = 'closed' AND closed_at = created_at AND created_at < " + String(closing.at) + ";",
    // The closer, where none is named (an issue added already closed keeps its time).
    ...(id === null
      ? []
      : [
          "UPDATE issues SET closed_by_id = " + by + ", closed_by_owner_id = " + ownerBy + ", version = version + 1" +
            " WHERE number = " + String(number) + " AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;",
        ]),
    // Its timeline's closing, where it has none.
    "INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data)" +
      " SELECT number, 'closed', " + by + ", " + ownerBy + ", closed_at, " +
      "json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', " + q(closing.sha) + ", 'pull', NULL)" +
      " FROM issues WHERE number = " + String(number) + " AND state = 'closed' AND (closed_at = " + String(closing.at) + " OR closed_at = created_at)" +
      " AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = " + String(number) + " AND event = 'closed');",
    "COMMIT;",
  );
  tenant.push(
    "UPDATE reviews SET closed_at = " + String(closing.at) + " WHERE repo_id = " + String(repoId) + " AND number = " + String(number) +
      " AND state = 'closed' AND closed_at = created_at AND created_at < " + String(closing.at) + ";",
  );
}

// ---- comments credited to nobody: their author and time, from the commit that added their file
const comments = argv("comments");
if (comments !== undefined) {
  rows.push("", ["comment", "number", "path", "created_at", "sha", "author", "login", "id", "words alike its file's (and the nearest other listed file's)"].join("\t"));
  sql.push("", "-- Imported comments credited to nobody: their author and time, from the commit that added their file.");
  const lines = readFileSync(comments, "utf8").split("\n").filter((l) => l !== "" && !l.startsWith("#"));
  const listed = lines.map((l) => l.split("\t")[2] ?? "");
  for (const line of lines) {
    if (line === "" || line.startsWith("#")) continue;
    const [comment = "", number = "", path = ""] = line.split("\t");
    const added = history(path)[0];
    if (added === undefined) throw new Error(path + " has no history at " + ref);
    // The comment is this file's when its words are nearest this file's, at any of its commits, of all
    // the files listed: a comment edited here since keeps nearly all its words.
    const words = (t: string): string[] => t.replace(/^---\n[\s\S]*?\n---\n/, "").split(/\s+/).filter((w) => w !== "");
    const alike = (a: string[], b: string[]): number => {
      const left = new Map<string, number>();
      for (const w of a) left.set(w, (left.get(w) ?? 0) + 1);
      let both = 0;
      for (const w of b) {
        const n = left.get(w) ?? 0;
        if (n > 0) {
          both++;
          left.set(w, n - 1);
        }
      }
      return both / Math.max(a.length, b.length);
    };
    const stored = words(
      (
        JSON.parse(
          execFileSync("gh", ["api", "--hostname", "githost.ai", "repos/" + repoName + "/issues/comments/" + comment], { encoding: "utf8" }),
        ) as { body: string }
      ).body,
    );
    const nearest = (file: string): number =>
      Math.max(
        0,
        ...history(file).map((c) => {
          try {
            return alike(stored, words(git("show", c.sha + ":" + file)));
          } catch {
            return 0;
          }
        }),
      );
    const own = nearest(path);
    const others = Math.max(0, ...listed.filter((f) => f !== path).map(nearest));
    if (own < 0.9 || own <= others)
      throw new Error("comment " + comment + " is " + own.toFixed(3) + " like " + path + " and " + others.toFixed(3) + " like another");
    const match = own.toFixed(3) + " (next " + others.toFixed(3) + ")";
    const who_ = loginOf(added.email);
    const login = who_?.login;
    const id = login === undefined ? null : await idOf(login);
    rows.push([comment, number, path, iso(added.at), added.sha, added.name + " <" + added.email + ">", login ?? "", id ?? "", match].join("\t"));
    sql.push(
      "",
      "-- comment " + comment + " on #" + number + ": " + path + ", added " + iso(added.at) + " in " + added.sha.slice(0, 12) + " by " + (login ?? "nobody") +
        (LOCAL.test(added.email)
          ? " (a judgment, not the importer's rule: this address is the program's local githost, credited by name to the placeholder the mapping gives for that name)"
          : ""),
      "BEGIN;",
      "UPDATE issue_comments SET created_at = " + String(added.at) +
        ", updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE " + String(added.at) + " END" +
        (id === null ? "" : ", author_id = " + String(id) + ", author_owner_id = " + String(ownerId) + ", author_relation = 'contributor'") +
        " WHERE comment_id = " + comment + " AND number = " + number + " AND author_id = 0;",
      ...(id === null
        ? []
        : [
            "UPDATE issue_import_credits SET credit = " + q(who_?.credit ?? "ghost") + ", mapped_in = " + (who_?.credit === "mapped" ? q(mappedIn) : "NULL") +
              ", sha = " + q(added.sha) + ", source = " + q(added.name + " <" + added.email + ">") +
              " WHERE part = 'comment/" + comment + "' AND credit = 'ghost';",
          ]),
      "COMMIT;",
    );
  }
}

mkdirSync(out, { recursive: true });
writeFileSync(out + "/closing-times.tsv", rows.join("\n") + "\n");
writeFileSync(out + "/closing-times.sql", sql.join("\n") + "\n");
writeFileSync(out + "/closing-times-tenant.sql", tenant.join("\n") + "\n");
console.log("closings", rows.length - 1, "→", out);
