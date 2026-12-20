// Gives one ordinary account read access to every repository on a restored instance, so it can check
// the restore with clones and fsck (projects/selfhost/notebooks/restore-proof.md). Run by the instance's
// administrator once the restore has ended:
//
//   GITHOST_TOKEN=<administrator's token> node grant-read.ts https://proof.githost.ai restore-proof <out dir>
//
// It prints the instance's accounts by type, then counts only, never a repository's name: a restored instance holds another instance's private
// data. Any names that failed go to <out dir>/grant-read.failed.json, for whoever runs it to read and
// then delete.
import { writeFileSync } from "node:fs";
import { join } from "node:path";

const [base, who, out] = process.argv.slice(2);
if (base === undefined || who === undefined || out === undefined)
  throw new Error("usage: grant-read.ts <instance URL> <login> <out dir>");
const token = process.env["GITHOST_TOKEN"];
if (token === undefined || token === "") throw new Error("GITHOST_TOKEN is not set");
const headers = { authorization: `Bearer ${token}`, "content-type": "application/json" };

interface Listed {
  readonly full_name: string;
}

/** Every repository on the instance (GET /api/admin/repos), 500 a page, by the Link header's next. */
async function* all(): AsyncGenerator<Listed> {
  let url: string | undefined = `${base}/api/admin/repos?limit=500`;
  while (url !== undefined) {
    const r: Response = await fetch(url, { headers });
    if (!r.ok) throw new Error(`GET ${new URL(url).pathname}: ${String(r.status)}`);
    for (const x of (await r.json()) as Listed[]) yield x;
    const next = /<([^>]+)>;\s*rel="next"/.exec(r.headers.get("link") ?? "")?.[1];
    url = next === undefined ? undefined : new URL(next, base).href;
  }
}

/** A page list's every row, by the Link header's next. */
async function* rows<T>(first: string): AsyncGenerator<T> {
  let url: string | undefined = `${base}${first}`;
  while (url !== undefined) {
    const r: Response = await fetch(url, { headers });
    if (!r.ok) throw new Error(`GET ${new URL(url).pathname}: ${String(r.status)}`);
    for (const x of (await r.json()) as T[]) yield x;
    const next = /<([^>]+)>;\s*rel="next"/.exec(r.headers.get("link") ?? "")?.[1];
    url = next === undefined ? undefined : new URL(next, base).href;
  }
}

// The instance's accounts by type, which only its administrator can list, to compare with the backup's.
const accounts: Record<string, number> = {};
for await (const a of rows<{ type: string; revoked: boolean }>(
  "/api/admin/export/accounts?limit=500",
)) {
  const k = a.type + (a.revoked ? " (revoked)" : "");
  accounts[k] = (accounts[k] ?? 0) + 1;
}
console.log(`accounts here: ${JSON.stringify(accounts)}`);

const names: string[] = [];
for await (const r of all()) names.push(r.full_name);
const lower = new Set(names.map((n) => n.toLowerCase()));
// A wiki follows its repository's grant: `<owner>/<name>.wiki` beside `<owner>/<name>` gets none of its own.
const isWiki = (n: string): boolean =>
  n.endsWith(".wiki") && lower.has(n.slice(0, -".wiki".length).toLowerCase());
const repos = names.filter((n) => !isWiki(n));

let granted = 0;
const failed: { repo: string; status: number; body: string }[] = [];
for (const full of repos) {
  const r = await fetch(
    `${base}/api/admin/repos/${encodeURIComponent(full)}/grants/${encodeURIComponent(who)}`,
    { method: "PUT", headers, body: JSON.stringify({ role: "read" }) },
  );
  const body = await r.text();
  if (r.ok) granted++;
  else failed.push({ repo: full, status: r.status, body: body.slice(0, 300) });
}
if (failed.length > 0)
  writeFileSync(join(out, "grant-read.failed.json"), JSON.stringify(failed, null, 2));
console.log(
  `listed ${String(names.length)}: ${String(repos.length)} repositories and ${String(names.length - repos.length)} wikis beside them; ` +
    `read given on ${String(granted)}, failed ${String(failed.length)}` +
    (failed.length > 0 ? " (names in grant-read.failed.json)" : ""),
);
