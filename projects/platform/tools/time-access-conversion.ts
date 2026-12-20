// Times access-set/0001 on a made-up organization: node run.ts <clone> <agents> <repos> <repos a grant names, 0: all> <depth>
import { createRequire, registerHooks } from "node:module";
import { readFileSync } from "node:fs";
import { fileURLToPath, pathToFileURL } from "node:url";
import { DatabaseSync } from "node:sqlite";
registerHooks({
  load(url, context, next) {
    if (!url.endsWith(".sql")) return next(url, context);
    return { format: "module", shortCircuit: true, source: "export default " + JSON.stringify(readFileSync(fileURLToPath(url), "utf8")) };
  },
});
const [root = "", ...ns] = process.argv.slice(2);
const [nA = 10, nR = 10, nN = 0, depth = 3] = ns.map(Number);
const src = readFileSync(root + "/apps/repo/src/tenant/tenant-domain.ts", "utf8");
type M = { aspect: string; version: number; sql: string };
const db = new DatabaseSync(":memory:");
let conv = "";
for (const name of ["QueueSql", "TenantSql", "DirectorySql", "AuditSql", "ReachSql"]) {
  const spec = new RegExp("import \\* as " + name + " from \"([^\"]+)\"").exec(src)?.[1] ?? "";
  const url = spec.startsWith(".")
    ? pathToFileURL(root + "/apps/repo/src/tenant/" + spec).href
    : pathToFileURL(createRequire(root + "/apps/repo/src/tenant/x.ts").resolve(spec)).href;
  if (url === "") { console.log("skipped", name, spec); continue; }
  const { migrations } = (await import(url)) as { migrations: M[] };
  for (const m of migrations) {
    if (m.aspect === "access-set") { conv = m.sql; continue; }
    try { db.exec(m.sql); } catch (e) { console.log("migration", m.aspect, m.version, String(e).slice(0, 120)); }
  }
}
const T = 4, A0 = 1073741824 + 1000;
const triggers = db.prepare("SELECT name, sql FROM sqlite_master WHERE type = 'trigger'").all() as { name: string; sql: string }[];
for (const t of triggers) db.exec("DROP TRIGGER " + t.name);
const run = (q: string, ...b: (string | number | null)[]) => db.prepare(q).run(...b);
db.exec("BEGIN");

run("INSERT INTO tenant (tenant_id, kind, created_at) VALUES (?, 'Organization', 0)", T);
run("INSERT INTO accounts (account_id, login, kind, name) VALUES (?, 'org', 'Organization', '')", T);
for (const p of [11, 12]) { run("INSERT INTO accounts (account_id, login, kind, name) VALUES (?, ?, 'User', '')", p, "p" + p); run("INSERT INTO members (account_id, role) VALUES (?, 'owner')", p); }
run("INSERT INTO base (id, role) VALUES (1, 'read')");
for (const t of [1, 2, 3]) run("INSERT INTO teams (team_id, slug, name) VALUES (?, ?, 'T')", t, "t" + t);
for (let r = 1; r <= nR; r++) {
  run("INSERT INTO repos (repo_id, name, owner_id, visibility) VALUES (?, ?, ?, 'private')", r, "r" + r, T);
  run("INSERT INTO team_grants (repo_id, team_id, role) VALUES (?, ?, 'write')", r, 1 + (r % 3));
}
const chains: number[][] = [];
for (let a = 0; a < nA; a++) {
  const id = A0 + a;
  const maker = a % depth === 0 ? undefined : a - 1;
  const chain = maker === undefined ? [11] : [A0 + maker, ...(chains[maker] ?? [])];
  chains.push(chain);
  run("INSERT INTO accounts (account_id, login, kind, name, owner_id, chain) VALUES (?, ?, 'Bot', '', ?, ?)", id, "a" + id, T, JSON.stringify(chain));
  const repos = nN === 0 ? "all" : Array.from({ length: nN }, (_, i) => 1 + ((a + i) % nR));
  run("INSERT INTO agent_grants (account_id, version, limits) VALUES (?, 1, ?)", id, JSON.stringify({ scopes: { contents: "write" }, repos, refs: null, paths: null, expiresAt: null, makesRepos: false }));
  if (a % 2 === 0) { run("INSERT INTO members (account_id, role) VALUES (?, 'member')", id); run("INSERT INTO team_members (team_id, account_id) VALUES (?, ?)", 1 + (a % 3), id); }
  for (let r = 1; r <= nR; r++) if ((a * 7 + r) % 4 === 0) run("INSERT INTO access (repo_id, account_id, role) VALUES (?, ?, 'write')", r, id);
}
db.exec("COMMIT");
for (const t of triggers) db.exec(t.sql);
for (const [i, part] of [conv].entries()) { const t0 = performance.now(); db.exec("BEGIN"); db.exec(part); db.exec("COMMIT"); console.log("conversion", i, { nA, nR, nN, depth }, Math.round(performance.now() - t0) + " ms"); }
const n = (t: string) => (db.prepare("SELECT count(*) n FROM " + t).get() as { n: number }).n;
console.log({ access: n("access"), agent_all: n("agent_all"), shut_out: n("shut_out") });
