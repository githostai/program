// Adds what's missing from the program's Project (orgs/githost/projects/3) when its issues stop being
// files: the issues it doesn't hold yet, with Status, Area and Start date, and those three where an
// item has none. It never replaces a value, never moves an item and never changes a view. Where a file
// and the Project disagree it says so, for whoever keeps the Project to decide.
//
//   node fill-project.ts [--numbers <file>] [--leave <numbers>] [--apply]
//
// Run it from a clone of the program repository: the files are read at origin/main (or --ref <ref>).
// Without --apply it only reads, through the public API, and prints what it would do. With --apply it
// writes as the person whose token is in GITHOST_TOKEN, who needs write access to the Project.
// --numbers is `path<TAB>number`, a line each; without it a file is matched to its issue by title, and
// a file that matches none or several is listed. --host is another githost, to try it on a copy.
//
// Safe to run again: an issue already there is left, and a value already set is kept. If a run stops
// between adding an issue and setting its values, the next one fills Area and Start date, and lists the
// issue if its Status is wrong.
import { execFileSync } from "node:child_process";
import { readFileSync } from "node:fs";

const arg = (name: string): string | undefined => {
  const i = process.argv.indexOf("--" + name);
  return i < 0 ? undefined : process.argv[i + 1];
};
const HOST = arg("host") ?? "https://githost.ai";
const OWNER = "githost";
const REPO = "program";
const REF = arg("ref") ?? "origin/main";
const APPLY = process.argv.includes("--apply");
// Left out: 405-437 and 460, each closed with a newer issue in its place that the Project already holds
// (their comments say which; 460's is 461), and 482-484, which were only tests. --leave adds to these.
const LEAVE = new Set([
  ...Array.from({ length: 33 }, (_, i) => 405 + i),
  460, 482, 483, 484,
  ...(arg("leave") ?? "").split(",").filter(Boolean).map(Number),
]);
const API = `${HOST}/api/v3`;
const PROJECT = `${API}/orgs/${OWNER}/projectsV2/${arg("project") ?? "3"}`;
const TOKEN = process.env["GITHOST_TOKEN"];
if (APPLY && !TOKEN) throw new Error("--apply needs GITHOST_TOKEN");

interface Field { id: number; name: string; data_type: string; options?: { id: string; name: { raw: string } | string }[] }
interface Issue { number: number; title: string; state: string; pull_request?: unknown }
interface Item {
  id: number;
  content_type: string;
  content: { number: number; state: string; title: string; repository_url: string } | null;
  fields: { id: number; value: unknown }[];
}
interface File { path: string; title: string; state: string; start: string | undefined; area: string }

async function call(method: string, url: string, body?: unknown): Promise<{ json: any; next: string | undefined }> {
  const r = await fetch(url, {
    method,
    headers: {
      accept: "application/vnd.github+json",
      ...(body === undefined ? {} : { "content-type": "application/json" }),
      ...(APPLY ? { authorization: `Bearer ${String(TOKEN)}` } : {}),
    },
    ...(body === undefined ? {} : { body: JSON.stringify(body) }),
  });
  if (!r.ok) throw new Error(`${method} ${url}: ${String(r.status)} ${(await r.text()).slice(0, 300)}`);
  return { json: await r.json(), next: /<([^>]+)>; rel="next"/.exec(r.headers.get("link") ?? "")?.[1] };
}
async function all<T>(url: string): Promise<T[]> {
  const out: T[] = [];
  for (let at: string | undefined = url; at !== undefined; ) {
    const { json, next }: { json: T[]; next: string | undefined } = await call("GET", at);
    out.push(...json);
    at = next;
  }
  return out;
}

// ---- The files.
const git = (...a: string[]): string => execFileSync("git", a, { encoding: "utf8", maxBuffer: 1 << 28 });
const files: File[] = git("ls-tree", "-r", "--name-only", REF)
  .split("\n")
  .filter((p) => /(^|\/)issues\/[^/]+\.md$/.test(p))
  .map((path) => {
    const text = git("show", `${REF}:${path}`);
    const front = /^---\n([\s\S]*?)\n---/.exec(text)?.[1] ?? "";
    const of = (k: string): string | undefined => new RegExp(`^${k}:[ \\t]*["']?([^"'\\n]*?)["']?[ \\t]*$`, "m").exec(front)?.[1] || undefined;
    return {
      path,
      title: /^# (.+)$/m.exec(text)?.[1]?.trim() ?? "",
      state: of("state") ?? "todo",
      start: of("start"),
      area: /^projects\/([^/]+)\//.exec(path)?.[1] ?? "program",
    };
  });

// ---- The issues and the Project.
const issues = await all<Issue>(`${API}/repos/${OWNER}/${REPO}/issues?state=all&per_page=100`);
const fields = (await call("GET", `${PROJECT}/fields?per_page=100`)).json as Field[];
const field = (name: string): Field => {
  const f = fields.find((x) => x.name === name);
  if (f === undefined) throw new Error(`the Project has no field ${name}`);
  return f;
};
const [status, area, start] = [field("Status"), field("Area"), field("Start date")];
const optionName = (o: { name: { raw: string } | string }): string => (typeof o.name === "string" ? o.name : o.name.raw);
const option = (f: Field, name: string): string => {
  const o = f.options?.find((x) => optionName(x) === name);
  if (o === undefined) throw new Error(`${f.name} has no option ${name}`);
  return o.id;
};
const items = await all<Item>(`${PROJECT}/items?per_page=100&fields=${[status, area, start].map((f) => f.id).join(",")}`);
const here = new Map(
  items.flatMap((i) => (i.content?.repository_url?.endsWith(`/repos/${OWNER}/${REPO}`) === true ? [[i.content.number, i] as const] : [])),
);
const held = (i: Item, f: Field): string | undefined => {
  const v = i.fields.find((x) => x.id === f.id)?.value;
  if (v === null || v === undefined) return undefined;
  return typeof v === "string" ? v : optionName(v as { name: { raw: string } | string });
};

// ---- Each file's issue.
const byNumber = new Map<number, File>();
const unmatched: string[] = [];
const list = arg("numbers");
if (list !== undefined) {
  const numbers = new Map(readFileSync(list, "utf8").split("\n").filter(Boolean).map((l) => { const [p, n] = l.split("\t"); return [p ?? "", Number(n)] as const; }));
  for (const f of files) {
    const n = numbers.get(f.path);
    if (n === undefined) unmatched.push(f.path);
    else byNumber.set(n, f);
  }
} else {
  for (const f of files) {
    const same = issues.filter((i) => i.pull_request === undefined && i.title.trim() === f.title);
    const only = same.length === 1 ? same[0] : undefined;
    if (only === undefined) unmatched.push(`${f.path} (${String(same.length)} issues by that title)`);
    else byNumber.set(only.number, f);
  }
}

// ---- What to do.
const STARTED = new Set(["doing", "building"]);
const wanted = (i: Issue, f: File | undefined): string => (i.state === "closed" ? "Done" : f !== undefined && STARTED.has(f.state) ? "In Progress" : "Todo");
const said: string[] = [];
const differ: string[] = [];
const noArea: string[] = [];
let added = 0;
let filled = 0;

async function set(itemId: number, sets: readonly (readonly [Field, string])[]): Promise<void> {
  if (APPLY && sets.length > 0) await call("PATCH", `${PROJECT}/items/${String(itemId)}`, { fields: sets.map(([f, value]) => ({ id: f.id, value })) });
}
for (const i of [...issues].sort((a, b) => a.number - b.number)) {
  if (i.pull_request !== undefined || LEAVE.has(i.number)) continue;
  const f = byNumber.get(i.number);
  const item = here.get(i.number);
  const name = `#${String(i.number)} ${i.title}`;
  const st = wanted(i, f);
  if (item === undefined) {
    said.push(`add   ${name}: ${[st, f?.area ?? "no Area", ...(f?.start === undefined ? [] : [f.start])].join(", ")}`);
    if (f === undefined) noArea.push(name);
    added += 1;
    if (APPLY) {
      const made = (await call("POST", `${PROJECT}/items`, { type: "Issue", owner: OWNER, repo: REPO, number: i.number })).json as { id: number };
      await set(made.id, [
        [status, option(status, st)],
        ...(f === undefined ? [] : [[area, option(area, f.area)] as const]),
        ...(f?.start === undefined ? [] : [[start, f.start] as const]),
      ]);
    }
    continue;
  }
  const sets: (readonly [Field, string])[] = [];
  const has = { status: held(item, status), area: held(item, area), start: held(item, start) };
  if (has.status === undefined) sets.push([status, option(status, st)]);
  // An open issue with no file has nothing to compare its Status with.
  else if (has.status !== st && (i.state === "closed" || f !== undefined)) differ.push(`${name}: Status is ${has.status}; ${i.state === "closed" ? "the issue is closed" : `its file says ${String(f?.state)}`}`);
  if (f === undefined) { if (has.area === undefined) noArea.push(name); }
  else if (has.area === undefined) sets.push([area, option(area, f.area)]);
  else if (has.area !== f.area) differ.push(`${name}: Area is ${has.area}; its file is in ${f.area}`);
  if (f?.start !== undefined) {
    if (has.start === undefined) sets.push([start, f.start]);
    else if (has.start !== f.start) differ.push(`${name}: Start date is ${has.start}; its file says ${f.start}`);
  }
  if (sets.length > 0) {
    filled += 1;
    said.push(`fill  ${name}: ${sets.map(([x, v]) => `${x.name} ${x.options?.find((o) => o.id === v) === undefined ? v : optionName(x.options.find((o) => o.id === v)!)}`).join(", ")}`);
    await set(item.id, sets);
  }
}

const part = (title: string, lines: readonly string[]): void => { console.log(`\n${title}: ${String(lines.length)}`); for (const l of lines) console.log("  " + l); };
console.log(`${String(files.length)} files, ${String(issues.length)} issues and pull requests, ${String(here.size)} on the Project`);
part(APPLY ? "Done" : "To do", said);
part("The Project and a file or issue differ; nothing changed", differ);
part("No file, so no Area to give", noArea);
part("Files with no one issue", unmatched);
console.log(`\n${APPLY ? "added" : "to add"} ${String(added)}, ${APPLY ? "filled in" : "to fill in"} ${String(filled)}`);
