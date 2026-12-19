// Did rewriting links to issue files change only those links? Takes what the API answered before and after (two --cache
// folders made by compare-issue-files.ts, or any .json lists of issues, pull requests, comments, reviews and statuses)
// and holds every text to the one change expected: a path to an issue file becomes its issue's number, and
// [the plan](issues/plan.md) becomes the plan (#12). Code stays as it was, and so do authors and times.
//
//   node compare-issue-links.ts --before <folder> --after <folder> --map <path<TAB>number lines> --repo owner/name
//
// A path inside `inline code` may be rewritten or left: both are counted, neither is a fault. Prints the first words
// around each fault, so keep its output to yourself for a private repository.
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
/** The issue a path names: from the root, else beside the file the text came from. A comment's file is its issue's. */
const resolve = (path: string, n: number | null): number | undefined => {
  const clean = path.replace(/#.*$/, ""), at = [clean.replace(/^\/+/, "")]; const base = n === null ? undefined : from.get(n);
  if (base) at.push(new URL(clean, `x:/${base}`).pathname.slice(1), new URL(clean, `x:/${base.replace(/\.md$/, "/x.md")}`).pathname.slice(1));
  for (const p of at) { const hit = number.get(p) ?? number.get(p.replace(/\/[^/]+\.md$/, ".md")); if (hit !== undefined) return hit; }
  return undefined;
};
const CODE = /(```[\s\S]*?(?:```|$)|~~~[\s\S]*?(?:~~~|$)|`[^`\n]+`)/;
const LINK = /\[([^\]]*)\]\(([^()\s]*issues\/[^()\s]+?\.md(?:#[^()\s]*)?)\)|((?:\.{0,2}\/)*(?:[\w.-]+\/)*issues\/(?:[\w.-]+\/)?[\w.-]+?\.md(?:#[\w-]+)?)(?![\w/])/g;
/** One text as it should read after: `#n` standing for either way of writing the number. */
const expected = (t: string, n: number | null, inline: boolean) => t.split(CODE).map((part, i) => {
  if (i % 2 === 1) { if (!inline || part.startsWith("```") || part.startsWith("~~~")) return part; const hit = resolve(part.slice(1, -1), n); return hit === undefined ? part : `#${hit}`; }
  return part.replace(LINK, (whole, label, a, b) => { const hit = resolve(a ?? b, n); return hit === undefined ? whole : label === undefined ? `#${hit}` : /^`?[^\s]*issues\/\S+\.md`?$/.test(label) ? `#${hit}` : `${label} (#${hit})`; });
}).join("");
const short = (t: string) => t.replaceAll(`${repo}#`, "#");

const before = read(opt("before")), after = read(opt("after")); let same = 0, rewritten = 0, inline = 0; const faults: string[] = [];
for (const [key, b] of before) {
  const a = after.get(key); if (!a) { faults.push(`gone: #${b.number} ${key}`); continue; }
  if (a.who !== b.who) faults.push(`author changed: #${b.number} ${key}`);
  if (a.at !== b.at) faults.push(`time changed: #${b.number} ${key}`);
  const got = short(a.text), want = short(expected(b.text, b.number, false)), other = short(expected(b.text, b.number, true));
  if (got === want) { a.text === b.text ? same++ : rewritten++; continue; }
  if (got === other) { inline++; continue; }
  let at = 0; while (got[at] === want[at]) at++;
  faults.push(`text: #${b.number} ${key}\n    should be: ${JSON.stringify(want.slice(Math.max(0, at - 50), at + 70))}\n    reads:     ${JSON.stringify(got.slice(Math.max(0, at - 50), at + 70))}`);
}
for (const key of after.keys()) if (!before.has(key)) faults.push(`new: ${key}`);
console.log(`${before.size} texts before, ${after.size} after: ${same} unchanged, ${rewritten} with only their links rewritten, ${inline} with a path in inline code rewritten too, ${faults.length} faults`);
for (const f of faults.slice(0, 40)) console.log(f);
process.exitCode = faults.length ? 1 : 0;
