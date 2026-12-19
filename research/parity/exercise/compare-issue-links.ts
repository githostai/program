// Did rewriting links to issue files change only those links? Takes what the API answered before and after (two --cache
// folders made by compare-issue-files.ts, or any .json lists of issues, pull requests, comments, reviews and statuses)
// and holds every text to the one change expected: a path to an issue file becomes its issue's number, and
// [the plan](issues/plan.md) becomes the plan (#12). Code stays as it was, and so do authors and times.
//
//   node compare-issue-links.ts --before <folder> --after <folder> --map <path<TAB>number lines> --repo owner/name [--files <list>]
//
// Code stays as written.
// A path from the repository's root must become its number. A shorter one, meant beside the issue's own file or from its
// project's folder, may stay as written: counted, not a fault. --files names every issue file there was, one a line, so a
// path to a comment's file is told from a README beside it. A path behind another repository's name stays.
// Its output quotes texts, so
// keep it to yourself for a private repository.
import { readdirSync, readFileSync } from "node:fs";
const opt = (n: string) => { const i = process.argv.indexOf(`--${n}`); if (i < 0) throw new Error(`--${n} is needed`); return process.argv[i + 1]; };
const repo = opt("repo"), number = new Map(readFileSync(opt("map"), "utf8").split("\n").filter(Boolean).map((l) => { const [p, n] = l.split("\t"); return [p, Number(n)] as const; }));
const from = new Map([...number].map(([p, n]) => [n, p]));
interface Text { key: string; text: string; who: string; at: string; number: number | null }
const read = (dir: string) => {
  const out = new Map<string, Text>();
  for (const f of readdirSync(dir).filter((x) => x.endsWith(".json") && !x.includes("timeline"))) for (const x of JSON.parse(readFileSync(`${dir}/${f}`, "utf8")) as any[]) {
    const text = x.body ?? x.text; if (typeof text !== "string") continue;
    const key = x.node_id ?? `${f}:${x.id}`, n = x.number ?? Number(/\/(?:issues|pulls)\/(\d+)$/.exec(x.issue_url ?? x.pull_request_url ?? "")?.[1]);
    out.set(key, { key, text, who: x.user?.login ?? x.agent ?? "", at: `${x.created_at ?? x.at} ${x.updated_at ?? ""}`, number: Number.isFinite(n) ? n : null });
  }
  return out;
};
/** Comments' files, when --files lists every issue file there was: a path to one names its issue. */
const files = process.argv.includes("--files") ? new Set(readFileSync(opt("files"), "utf8").split("\n")) : null;
const own = (p: string) => number.get(p) ?? (files === null ? p.includes("issues/") : files.has(p)) ? number.get(p) ?? number.get(p.replace(/\/[^/]+\.md$/, ".md")) : undefined;
/** The issue a path names, and whether it says so from the root; else beside the file the text came from, or from its project's folder. */
const resolve = (named: string, n: number | null): { hit: number; root: boolean } | undefined => {
  const full = /^([\w.-]+\/[\w.-]+):(.*)$/.exec(named); if (full && full[1] !== repo) return undefined;
  const path = full ? full[2] : named.startsWith(`${repo}/`) ? named.slice(repo.length + 1) : named;
  const clean = path.replace(/#.*$/, ""), root = own(clean.replace(/^\/+/, "")); if (root !== undefined) return { hit: root, root: true };
  const base = n === null ? undefined : from.get(n); if (!base) return undefined;
  for (const b of [base, base.replace(/\.md$/, "/x.md"), base.replace(/issues\/[^/]+$/, "x.md")]) { const hit = own(new URL(clean, `x:/${b}`).pathname.slice(1)); if (hit !== undefined) return { hit, root: false }; }
  return undefined;
};
const CODE = /(```[\s\S]*?(?:```|$)|~~~[\s\S]*?(?:~~~|$)|`[^`\n]+`)/;
const LINK = /\[([^\]]*)\]\(([^()\s:]+?\.md(?:#[^()\s]*)?)\)|((?:[\w.-]+\/[\w.-]+:)?(?:[\w.-]+\/|\/)*[\w.-]+\.md(?:#[\w-]+)?)(?![\w/])/g;
/** Each place a text names an issue file: what may stand there after. A path from the root must be its number; a shorter one may stay. */
const places = (t: string, n: number | null): (string | string[])[] => t.split(CODE).flatMap((part, i): (string | string[])[] => {
  if (i % 2 === 1) return [part];
  const out: (string | string[])[] = []; let end = 0;
  for (const m of part.matchAll(LINK)) {
    const to = resolve(m[2] ?? m[3], n); if (to === undefined) continue;
    const want = m[1] === undefined || /^`?\S+\.md`?$/.test(m[1]) ? `#${to.hit}` : `${m[1]} (#${to.hit})`;
    out.push(part.slice(end, m.index), to.root ? [want] : [want, m[0]]); end = m.index + m[0].length;
  }
  return [...out, part.slice(end)];
});
const short = (t: string) => t.replaceAll(`${repo}#`, "#");

const before = read(opt("before")), after = read(opt("after")); let same = 0, rewritten = 0, kept = 0; const faults: string[] = [];
for (const [key, b] of before) {
  const a = after.get(key); if (!a) { faults.push(`gone: #${b.number} ${key}`); continue; }
  if (a.who !== b.who) faults.push(`author changed: #${b.number} ${key}`);
  if (a.at !== b.at) faults.push(`time changed: #${b.number} ${key}`);
  const got = short(a.text), parts = places(b.text, b.number), want = short(parts.map((p) => typeof p === "string" ? p : p[0]).join(""));
  const escaped = (p: string) => short(p).replace(/[\\^$.*+?()[\]{}|\/-]/g, "\\$&"), shape = new RegExp(`^${parts.map((p) => typeof p === "string" ? escaped(p) : `(${p.map(escaped).join("|")})`).join("")}$`);
  const fit = shape.exec(got);
  if (fit) { const stay = parts.filter((p) => typeof p !== "string").filter((p, i) => fit[i + 1] !== short(p[0])).length; kept += stay; a.text === b.text ? same++ : rewritten++; continue; }
  let at = 0; while (got[at] === want[at]) at++;
  faults.push(`text: #${b.number} ${key}\n    should be: ${JSON.stringify(want.slice(Math.max(0, at - 50), at + 70))}\n    reads:     ${JSON.stringify(got.slice(Math.max(0, at - 50), at + 70))}`);
}
for (const key of after.keys()) if (!before.has(key)) faults.push(`new: ${key}`);
console.log(`${before.size} texts before, ${after.size} after: ${same} unchanged, ${rewritten} with only their links rewritten, ${kept} short paths kept as written, ${faults.length} faults`);
for (const f of faults.slice(0, 40)) console.log(f);
process.exitCode = faults.length ? 1 : 0;
