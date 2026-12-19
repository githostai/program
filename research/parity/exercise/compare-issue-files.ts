// Did every issue kept as a file become an ordinary issue, with nothing lost? Reads the files from git and the issues
// from a githost's REST API, and compares both ways: each file against its issue, and each issue that came from a file
// against everything its file's history ever said. It reads the files itself, never through the importer's code, so
// the two can disagree. It writes only --out and --cache.
//
//   node compare-issue-files.ts --git <clone> --ref <main's ref> [--branches <prefix>] --api <origin>/api/v3
//     --repo owner/name --map <path<TAB>number lines> [--project <number>] [--cache <folder> [--offline]] [--out <file.json>] [--private]
//
// --branches   where project branches are, such as refs/remotes/origin/project/: a project's issues are read from its own
//              branch when it has one, as the record reads them.
// --project    the organization's Project that holds the issues' Status and Area, which is their folder.
// --cache      an existing folder for what the API answered, so a rerun asks nothing again. Any answer but 200 stops it.
//              With --offline it asks nothing at all: a difference whose timeline isn't kept is "look".
// --private    print and save only counts and field names: no path, title, text or person.
// A token, if the repository needs one, comes from $COMPARE_TOKEN and is never printed.
//
// An issue that has moved on since its file isn't a fault: where a field differs and the issue's own timeline changes it
// after the file last did, it counts as "newer". A body that differs with nothing to date it is "look", for a person.
import { execFileSync } from "node:child_process";
import { existsSync, readFileSync, writeFileSync } from "node:fs";

const opt = (n: string) => { const i = process.argv.indexOf(`--${n}`); return i < 0 ? undefined : process.argv[i + 1]; };
const need = (n: string) => opt(n) ?? (() => { throw new Error(`--${n} is needed`); })();
const clone = need("git"), main = need("ref"), api = need("api"), repo = need("repo"), quiet = process.argv.includes("--private");
const owner = repo.split("/")[0];
const git = (...a: string[]) => execFileSync("git", ["-C", clone, ...a], { maxBuffer: 1 << 30, stdio: ["ignore", "pipe", "ignore"] }).toString();

// --- the files ---------------------------------------------------------------------------------------------------
type Front = Record<string, string | string[]>;
const unquote = (s: string) => (s.length > 1 && /^(".*"|'.*')$/.test(s) ? s.slice(1, -1) : s);
const list = (v: string | string[] | undefined) => (v === undefined ? [] : Array.isArray(v) ? v : v.split(",")).map((x) => x.trim()).filter(Boolean);
function parse(text: string): { front: Front; body: string } {
  const m = /^---\r?\n([\s\S]*?)(?:^|\n)---[^\n]*(?:\n|$)/.exec(text);
  if (!m) return { front: {}, body: text };
  const front: Front = {}; let open: string | null = null;
  for (const raw of m[1].split("\n")) {
    const l = raw.trimEnd(); if (!l.trim() || l.trimStart().startsWith("#")) continue;
    const item = /^\s*- (.*)$/.exec(l);
    if (item) { if (open) (front[open] as string[]).push(unquote(item[1].trim())); continue; }
    if (/^\s/.test(l)) continue;
    open = null; const at = l.indexOf(":"); if (at < 1) continue;
    const k = l.slice(0, at).trim(), v = l.slice(at + 1).trim();
    if (v === "") { front[k] = []; open = k; } else if (v.startsWith("[") && v.endsWith("]")) front[k] = v.slice(1, -1).split(",").map((x) => unquote(x.trim())).filter(Boolean); else front[k] = unquote(v);
  }
  return { front, body: text.slice(m[0].length) };
}
const headingOf = (body: string) => /^\s*#\s+(.+?)\s*$/m.exec(body)?.[1];
const titleOf = (path: string, p: { front: Front; body: string }) => (typeof p.front.title === "string" ? p.front.title : headingOf(p.body) ?? path.split("/").pop()!.replace(/\.md$/, ""));
const textOf = (path: string, p: { front: Front; body: string }) => { const h = /^\s*#\s+(.+?)\s*$/m.exec(p.body); return (h && h[1] === titleOf(path, p) ? p.body.slice(0, h.index) + p.body.slice(h.index + h[0].length) : p.body).trim(); };
interface Commit { sha: string; name: string; email: string; at: number; from: string | null; to: string | null }
const identities = () => { try { return git("show", `${main}:.githost/imported-identities.yml`); } catch { return ""; } };
const people = new Map<string, string>();
for (const l of (identities()).split("\n")) { const m = /^\s+["']?([^\s"']+@[^\s"':]+)["']?:\s*["']?([^\s"']+)/.exec(l); if (m) people.set(m[1].toLowerCase(), m[2]); }
/** Who a commit's author is on githost, as far as the commit itself says. */
const loginOf = (c: Commit): string | null => { const e = c.email.toLowerCase(); const m = /^\d+\+([^@]+)@(?:users\.)?noreply\./.exec(e); return people.get(e) ?? (m ? m[1].replace(".", "/") : /^([a-z0-9-]+)@agents\.invalid$/.exec(e) ? `${owner}/${e.split("@")[0]}` : null); };
const same = (a: string, b: string) => a.toLowerCase() === b.toLowerCase() || `${owner}/${a}`.toLowerCase() === b.toLowerCase();

const prefix = opt("branches"); const branches = new Map<string, string>();
if (prefix) for (const r of git("for-each-ref", "--format=%(refname)", prefix).trim().split("\n").filter(Boolean)) branches.set(r.slice(prefix.length), r);
const ISSUE = /^(?:(.*)\/)?issues\/(?!readme\.md$)[^/]+\.md$/i;
/** Each ref's record files, path to blob, and every commit that changed one: two passes over git, however many files. */
const RECORD = /^(?:.*\/)?issues\/.+\.md$/i, trees = new Map<string, Map<string, string>>();
for (const r of [main, ...branches.values()]) trees.set(r, new Map(git("ls-tree", "-r", "-z", r).split("\0").map((l) => { const [m, p] = l.split("\t"); return [p, m.split(" ")[2]] as [string, string]; }).filter(([p]) => p && RECORD.test(p))));
const history = new Map<string, Commit[]>();
for (const c of git("log", "--no-merges", "--no-renames", "--raw", "--no-abbrev", "-z", "--format=%x01%H%x02%an%x02%ae%x02%at", main, ...branches.values(), "--", ":(glob)**/issues/**/*.md").split("\x01").slice(1)) {
  const [head, ...rest] = c.split("\0"), [sha, name, email, at] = head.split("\x02"), parts = rest.map((x) => x.replace(/^\n/, "")).filter(Boolean);
  for (let i = 0; i + 1 < parts.length; i += 2) { const [, , a, b] = parts[i].split(" "), none = (o: string) => (/^0+$/.test(o) ? null : o); history.set(parts[i + 1], [...(history.get(parts[i + 1]) ?? []), { sha, name, email, at: Number(at) * 1000, from: none(a), to: none(b) }]); }
}
const blob = new Map<string, string>();
{ const want = [...new Set([...[...trees.values()].flatMap((t) => [...t.values()]), ...[...history.values()].flat().flatMap((c) => [c.from, c.to])])].filter((x): x is string => !!x);
  const out = execFileSync("git", ["-C", clone, "cat-file", "--batch"], { input: want.join("\n") + "\n", maxBuffer: 1 << 30 }); let at = 0;
  for (const oid of want) { const nl = out.indexOf(10, at), size = Number(out.subarray(at, nl).toString().split(" ")[2]); blob.set(oid, out.subarray(nl + 1, nl + 1 + size).toString()); at = nl + 1 + size + 1; } }
const show = (ref: string, path: string) => blob.get(trees.get(ref)?.get(path) ?? "") ?? null;
const logOf = (path: string): Commit[] => (history.get(path) ?? []).slice().sort((a, b) => a.at - b.at);
const listed = (ref: string) => [...trees.get(ref)!.keys()].filter((p) => ISSUE.test(p));
const projectOf = (path: string) => /^projects\/([^/]+)\//.exec(path)?.[1];
const refOf = (path: string) => { const p = projectOf(path); const b = p ? branches.get(p) : undefined; return b && show(b, path) !== null ? b : main; };
const paths = [...new Set([...listed(main), ...[...branches].flatMap(([n, r]) => listed(r).filter((p) => projectOf(p) === n))])].sort();

const stateIn = (oid: string | null) => (oid === null ? null : list(parse(blob.get(oid) ?? "").front.state)[0] ?? "");
/** When the file became done: each commit that makes it so from a version that wasn't. */
const closings = (commits: Commit[]) => commits.filter((c) => stateIn(c.to) === "done" && stateIn(c.from) !== "done").map((c) => c.at);

interface FileComment { path: string; text: string; by: Commit | undefined; adds: Commit[]; last: number }
interface FileIssue { path: string; ref: string; title: string; body: string; front: Front; commits: Commit[]; changed: Record<string, number>; said: string; comments: FileComment[] }
function readIssue(path: string): FileIssue {
  const ref = refOf(path), now = parse(show(ref, path) ?? ""), commits = logOf(path);
  const changed: Record<string, number> = {}; let last: Record<string, string> = {}, said = "";
  for (const c of commits) {
    const text = c.to === null ? null : blob.get(c.to)!; if (text === null) continue;
    const p = parse(text); said += "\n" + p.body;
    const v: Record<string, string> = { title: titleOf(path, p), body: textOf(path, p), state: list(p.front.state)[0] ?? "", labels: list(p.front.labels).sort().join(), assignees: list(p.front.assignees).sort().join(), parent: list(p.front.parent)[0] ?? "" };
    for (const k of Object.keys(v)) if (v[k] !== last[k]) changed[k] = c.at;
    last = v;
  }
  const dir = path.replace(/\.md$/, "/");
  const comments = [...trees.get(ref)!.keys()].filter((p) => p.startsWith(dir) && /^[^/]+\.md$/.test(p.slice(dir.length))).map((p) => ({ path: p, text: parse(show(ref, p) ?? "").body.trim(), log: logOf(p) })).map(({ log, ...c }) => ({ ...c, adds: log.filter((x) => x.from === null), by: log[0], last: log.at(-1)?.at ?? 0 }));
  return { path, ref, title: titleOf(path, now), body: textOf(path, now), front: now.front, commits, changed, said, comments };
}

// --- the issues --------------------------------------------------------------------------------------------------
const headers: Record<string, string> = { accept: "application/json", "user-agent": "compare-issue-files" };
if (process.env.COMPARE_TOKEN) headers.authorization = `Bearer ${process.env.COMPARE_TOKEN}`;
let asked = 0; const offline = process.argv.includes("--offline");
async function all(path: string): Promise<any[]> {
  const kept = opt("cache") && `${opt("cache")}/${path.replace(/[^\w]+/g, "-")}.json`;
  if (kept && existsSync(kept)) return JSON.parse(readFileSync(kept, "utf8"));
  if (offline) return Promise.reject(new Error(`${path} isn't in --cache`));
  const out: any[] = [];
  for (let url: string | undefined = `${api}${path}${path.includes("?") ? "&" : "?"}per_page=100`; url; ) {
    asked++; if (!process.env.COMPARE_TOKEN) await new Promise((go) => setTimeout(go, 1200)); // Not signed in, githost takes 60 reads a minute.
    const r = await fetch(url, { headers }); if (!r.ok) throw new Error(`GET ${path.split("?")[0]}: ${r.status}`);
    out.push(...((await r.json()) as any[])); url = /<([^>]+)>;\s*rel="next"/.exec(r.headers.get("link") ?? "")?.[1];
  }
  if (kept) writeFileSync(kept, JSON.stringify(out));
  return out;
}
const number = new Map(readFileSync(need("map"), "utf8").split("\n").filter(Boolean).map((l) => { const [p, n] = l.split("\t"); return [p, Number(n)] as const; }));
const files = paths.map(readIssue);
const raw = await all(`/repos/${repo}/issues?state=all&sort=created&direction=asc`);
const comments = Map.groupBy(await all(`/repos/${repo}/issues/comments?sort=created&direction=asc`), (c: any) => Number(String(c.issue_url).split("/").pop()));
const issues = new Map(raw.map((i) => [Number(i.number), i]));

// --- comparing ---------------------------------------------------------------------------------------------------
type Verdict = "missing" | "wrong" | "look" | "newer";
const found: { verdict: Verdict; field: string; path: string; number: number | null; file?: unknown; issue?: unknown }[] = [];
const tally: Record<string, Record<string, number>> = {};
const count = (field: string, v: string) => { (tally[field] ??= {})[v] = (tally[field][v] ?? 0) + 1; };
const say = (verdict: Verdict, field: string, f: { path: string }, n: number | null, file?: unknown, issue?: unknown) => { count(field, verdict); found.push({ verdict, field, path: f.path, number: n, file, issue }); };
/** A path in a link, as the repository's: from the root with a leading slash, else beside `from`, else from the root. */
const resolve = (from: string, to: string): number | undefined => {
  const clean = to.replace(/[#?].*$/, ""); const beside = new URL(clean, `x:/${from}`).pathname.slice(1);
  return number.get(clean.replace(/^\/+/, "")) ?? number.get(beside);
};
/** Text with every way of naming an issue file said one way (#n), and spacing evened out, so only words are compared. */
const PATHS = /\[([^\]]*)\]\(([^()\s]*issues\/[^()\s]+?\.md(?:#[^()\s]*)?)\)|`?((?:\.{0,2}\/)*(?:[\w.-]+\/)*issues\/[\w.-]+\.md)`?/g;
const LINKS = /\[([^\]]*)\]\([^()\s]*\/(?:issues|pull)\/(\d+)\)/g;
const plain = (from: string, t: string) => t.replace(PATHS, (whole, _l, a, b) => { const n = resolve(from, a ?? b); return n === undefined ? whole : `#${n}`; }).replace(LINKS, "#$2").replace(new RegExp(`${repo}#`, "g"), "#").replace(/[`*_>]/g, "").replace(/\s+/g, " ").trim();
const blocks = (t: string) => t.split(/\n\s*\n|\n(?=\s*[-*] )/).map((x) => x.trim()).filter((x) => x.length > 0);
const words = (t: string) => new Set(t.toLowerCase().match(/[a-z0-9]{3,}/g) ?? []);
/** The closest of `to` to `b`, by how many of b's words it has: past half, b was reworded there rather than lost. */
const nearest = (b: string, to: string[]) => { const w = words(b); let best = 0; for (const t of to) { const x = words(t); best = Math.max(best, [...w].filter((k) => x.has(k)).length / Math.max(1, w.size)); } return best; };
const left = (t: string, from: string) => [...t.replace(/```[\s\S]*?```/g, "").matchAll(PATHS)].map((m) => m[2] ?? m[3]).filter((p) => resolve(from, p) !== undefined);
const KIND: Record<string, string[]> = { state: ["closed", "reopened"], labels: ["labeled", "unlabeled"], assignees: ["assigned", "unassigned"], title: ["renamed"], parent: ["parent_issue_added", "parent_issue_removed", "sub_issue_added", "sub_issue_removed"] };
/** Read only for an issue that differs, so agreement costs no request. */
const later = async (n: number, field: string, since: number): Promise<Verdict> => {
  if (field === "state" && Date.parse(issues.get(n)?.closed_at ?? "") > since + 1000) return "newer";
  const t = await all(`/repos/${repo}/issues/${n}/timeline`).catch((e) => { if (offline) return null; throw e; });
  return t === null ? "look" : t.some((e: any) => KIND[field]?.includes(e.event) && Date.parse(e.created_at) > since + 1000) ? "newer" : "wrong";
};
const close = (a: number | null | undefined, b: string | null | undefined) => a != null && b != null && Math.abs(a - Date.parse(b)) < 2000;

const byNumber = Map.groupBy([...number], ([, n]) => n);
for (const [n, ps] of byNumber) if (ps.length > 1) say("wrong", "number held by two files", { path: ps[0][0] }, n, ps.map(([p]) => p));
for (const f of files) {
  const n = number.get(f.path);
  if (n === undefined) { say("missing", "number", f, null); continue; }
  const i = issues.get(n);
  if (!i) { say("missing", "issue", f, n); continue; }
  if (i.pull_request) { say("wrong", "number", f, n, "an issue file", "a pull request"); continue; }
  count("issue", "there");
  const since = (k: string) => f.changed[k] ?? 0;
  const check = async (field: string, ok: boolean, file: unknown, issue: unknown) => (ok ? count(field, "same") : say(await later(n, field, since(field)), field, f, n, file, issue));
  await check("title", plain(f.path, i.title) === plain(f.path, f.title), f.title, i.title);
  const closed = list(f.front.state)[0] === "done";
  await check("state", closed === (i.state === "closed"), list(f.front.state)[0] ?? null, i.state);
  if (closed && i.state === "closed") { const at = closings(f.commits); at.some((a) => close(a, i.closed_at)) ? count("closed date", "same") : say(i.closed_at === i.created_at ? "wrong" : await later(n, "state", Math.max(0, ...at)), "closed date", f, n, at.map((a) => new Date(a).toISOString()), i.closed_at); }
  const labels = list(f.front.labels).map((x) => x.toLowerCase()).sort(), has = (i.labels as any[]).map((l) => String(l.name).toLowerCase()).sort();
  await check("labels", labels.join() === has.join(), labels, has);
  const want = list(f.front.assignees), got = (i.assignees as any[]).map((a) => String(a.login));
  await check("assignees", want.length === got.length && want.every((w) => got.some((g) => same(w, g))), want, got);
  const adds = f.commits.filter((c) => c.from === null), first = adds.find((c) => close(c.at, i.created_at)) ?? adds[0], who = first ? loginOf(first) : null;
  if (!first) say("look", "author", f, n, "no commit adds it", i.user?.login);
  else {
    who === null ? say("look", "author", f, n, `${first.name}, no account in the commit`, i.user?.login) : same(who, i.user?.login ?? "") ? count("author", "same") : say("wrong", "author", f, n, who, i.user?.login);
    close(first.at, i.created_at) ? count("opened date", "same") : say("wrong", "opened date", f, n, new Date(first.at).toISOString(), i.created_at);
  }
  const named = list(f.front.parent)[0], parent = named ? resolve(f.path, named) : undefined, is = i.parent_issue_url ? Number(String(i.parent_issue_url).split("/").pop()) : undefined;
  if (named && parent === undefined) say("look", "parent", f, n, `${named}, which isn't an issue file`, is ?? null); else await check("parent", parent === is, parent ?? null, is ?? null);

  // Comments: each file against the issue's, by its words; then who and when.
  const mine = [...(comments.get(n) ?? [])], used = new Set<any>();
  for (const c of f.comments) {
    const words = plain(c.path, c.text), hits = mine.filter((m) => !used.has(m) && plain(c.path, m.body ?? "") === words), hit = hits.find((m) => close(c.by?.at, m.created_at)) ?? hits[0];
    if (!hit) { const at = mine.find((m) => !used.has(m) && close(c.by?.at, m.created_at)); if (at) { used.add(at); say(Date.parse(at.updated_at) > c.last + 1000 ? "newer" : "wrong", "comment text", c, n, c.text.slice(0, 200), String(at.body).slice(0, 200)); } else say("missing", "comment", c, n, c.text.slice(0, 200)); continue; }
    used.add(hit); count("comment", "there"); c.by = c.adds.find((x) => close(x.at, hit.created_at)) ?? c.by;
    const by = c.by ? loginOf(c.by) : null;
    by === null ? say("look", "comment author", c, n, c.by?.name ?? null, hit.user?.login) : same(by, hit.user?.login ?? "") ? count("comment author", "same") : say("wrong", "comment author", c, n, by, hit.user?.login);
    close(c.by?.at, hit.created_at) ? count("comment date", "same") : say("wrong", "comment date", c, n, c.by && new Date(c.by.at).toISOString(), hit.created_at);
  }
  // The body: text others added to a file became their comments, so the file's words are looked for in the body and
  // every comment together; and the other way, the body's words in everything the file ever said.
  const everything = plain(f.path, [i.body ?? "", ...mine.map((m) => m.body ?? "")].join("\n\n")), ever = plain(f.path, f.said);
  const lost = blocks(f.body).filter((b) => !everything.includes(plain(f.path, b))), extra = blocks(i.body ?? "").filter((b) => !ever.includes(plain(f.path, b)));
  if (lost.length === 0 && extra.length === 0) count("body", "same");
  const now = [i.body ?? "", ...mine.map((m) => m.body ?? "")].flatMap(blocks), gone = lost.filter((b) => nearest(b, now) <= 0.5), reworded = lost.filter((b) => nearest(b, now) > 0.5);
  if (gone.length) say("missing", "body text", f, n, gone.map((x) => x.slice(0, 200)));
  if (reworded.length) say("look", "body text, reworded", f, n, reworded.map((x) => x.slice(0, 160)));
  if (extra.length) say("look", "body text not from the file", f, n, undefined, extra.map((x) => x.slice(0, 160)));
  for (const m of mine) if (!used.has(m)) ever.includes(plain(f.path, m.body ?? "")) ? count("comment", "from the file's own text") : count("comment", "only on the issue");
  // Links: no issue file should still be named by its path, outside code.
  for (const t of [i.body ?? "", ...mine.map((m) => m.body ?? "")]) for (const p of left(t, f.path)) say("wrong", "link still a path", f, n, p, resolve(f.path, p));
}
for (const [p, n] of number) if (!files.some((f) => f.path === p)) say("look", "numbered, but no file now", { path: p }, n, undefined, issues.get(n)?.state ?? "no issue");
const ghosts = raw.filter((i) => [...number.values()].includes(Number(i.number)) && (!i.user || i.user.login === "ghost")); if (ghosts.length) for (const g of ghosts) say("wrong", "credited to ghost", { path: `#${g.number}` }, g.number);
const others = raw.filter((i) => !i.pull_request && !byNumber.has(Number(i.number)));
for (const i of others) for (const t of [i.body ?? "", ...(comments.get(Number(i.number)) ?? []).map((m: any) => m.body ?? "")]) for (const p of left(t, "")) say("wrong", "link still a path", { path: `#${i.number}` }, i.number, p, resolve("", p));

// --- the Project: Status and Area (the folder), and the dates and estimate where a file has them. What someone set on
// the Project since stands, so an open issue's Status that differs from its file is "look", and a date set there "newer".
if (opt("project")) {
  const base = `/orgs/${owner}/projectsV2/${opt("project")}`, fields = await all(`${base}/fields`);
  const items = new Map((await all(`${base}/items?fields=${fields.map((x) => x.id).join(",")}`)).map((x) => [Number(x.content?.number), x]));
  const value = (x: any, name: RegExp) => { const v = x.fields?.find((y: any) => name.test(y.name))?.value; return v == null ? null : typeof v === "object" ? (v.name?.raw ?? v.name ?? v.title ?? v.raw ?? null) : v; };
  const STATUS: Record<string, RegExp> = { todo: /^to ?do$/i, doing: /^(doing|in progress)$/i, done: /^done$/i };
  for (const f of files) {
    const n = number.get(f.path), x = n === undefined ? undefined : items.get(n), i = n === undefined ? undefined : issues.get(n);
    if (!x || !i) { say(i?.state === "closed" ? "look" : "missing", "Project item", f, n ?? null); continue; }
    count("Project item", "there"); const s = list(f.front.state)[0] ?? "todo", v = String(value(x, /^status$/i) ?? "");
    const right = i.state === "closed" ? STATUS.done.test(v) : s === "done" ? true : (STATUS[s] ?? new RegExp(`^${s}$`, "i")).test(v);
    right ? count("Status", "same") : say(i.state === "closed" ? "wrong" : "look", "Status", f, n!, s, `${v || "none"}, the issue is ${i.state}`);
    for (const [k, name] of [["start", /^start/i], ["due", /^(due|target)/i], ["estimate", /^estimate$/i]] as const) { const w = list(f.front[k])[0]; if (w === undefined) continue; const g = value(x, name); g != null && (String(g).slice(0, 10) === w || Number(g) === Number(w)) ? count(k, "same") : say(g == null ? "missing" : "newer", k, f, n!, w, g); }
    const folder = ISSUE.exec(f.path)?.[1] ?? "", g = String(value(x, /^(area|folder)$/i) ?? ""); (folder === "" ? /^(program|root|\/)$/i.test(g) : g === folder || g === folder.replace(/^projects\//, "")) ? count("folder", "same") : say("wrong", "folder", f, n!, folder || "(the root)", g);
  }
}

// --- what came of it ---------------------------------------------------------------------------------------------
const closedHere = files.filter((f) => list(f.front.state)[0] === "done").length;
console.log(`files: ${files.length} issues and ${files.reduce((a, f) => a + f.comments.length, 0)} comments (${closedHere} done); ${files.filter((f) => f.ref !== main).length} read from a project's own branch`);
console.log(`issues: ${raw.filter((i) => !i.pull_request).length} in the repository, ${files.filter((f) => issues.has(number.get(f.path) ?? -1)).length} with a file, ${others.length} with none; ${[...comments.values()].flat().length} comments; highest number ${Math.max(0, ...issues.keys())}; ${asked} reads`);
for (const [k, v] of Object.entries(tally)) console.log(`  ${k}: ${Object.entries(v).map(([a, b]) => `${b} ${a}`).join(", ")}`);
const bad = found.filter((x) => x.verdict === "missing" || x.verdict === "wrong");
if (!quiet) for (const x of bad.slice(0, 60)) console.log(`${x.verdict.toUpperCase()} ${x.field}: ${x.path}${x.number ? ` #${x.number}` : ""} | file: ${JSON.stringify(x.file ?? null)?.slice(0, 160)} | issue: ${JSON.stringify(x.issue ?? null)?.slice(0, 160)}`);
if (opt("out")) writeFileSync(opt("out")!, JSON.stringify(quiet ? { tally } : { tally, found }, null, 1));
console.log(bad.length ? `${bad.length} to put right` : "nothing missing or wrong");
process.exitCode = bad.length ? 1 : 0;
