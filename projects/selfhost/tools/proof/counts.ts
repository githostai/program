// Counts what a restore must bring back, the same way from a backup's folder and from the instance it
// was restored onto, so the two outputs compare line for line (githost/githost#300): accounts and what
// they carry, the instance's sign-in, each Project's tables, and each owner's statuses.
//
//   node counts.ts backup <backup dir> <out.json>
//   GITHOST_TOKEN=<a site administrator's token> GITHOST_CHECKOUT=<githost at the instance's commit> \
//     NODE_USE_ENV_PROXY=1 node counts.ts instance <URL> <out.json>
//
// The acceptance interface's own accounts (`acceptance`, `acceptance-agents`, and what they own) are
// left out on both sides, as a restore leaves them out; on the instance, so is whoever claimed it.
// It prints totals only. <out.json> holds counts by owner and Project: it names accounts of another
// instance, so it stays where only the checker reads it, and is deleted once compared.
import { existsSync, mkdtempSync, readdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

const [mode, from, out] = process.argv.slice(2);
if ((mode !== "backup" && mode !== "instance") || from === undefined || out === undefined)
  throw new Error("usage: counts.ts backup <dir> <out.json> | counts.ts instance <URL> <out.json>");

interface Account {
  readonly login: string;
  readonly type: string;
  readonly owner?: string | null;
  readonly siteAdmin?: boolean;
  readonly grant?: unknown;
  readonly chosen?: unknown;
  readonly revoked?: boolean;
  readonly plan?: unknown;
  readonly rateLimit?: unknown;
  readonly members?: readonly unknown[];
  readonly teams?: readonly { readonly members?: readonly unknown[] }[];
  readonly identities?: readonly unknown[];
}
interface Signin {
  readonly name?: unknown;
  readonly join?: unknown;
  readonly domains?: unknown;
  readonly verifiedEmail?: unknown;
  readonly invites?: readonly unknown[];
}
interface Counts {
  accounts: Record<string, number>;
  leftOut: number;
  signin: { name: unknown; join: unknown; domains: number; verifiedEmail: unknown; invites: number };
  projects: Record<string, Record<string, number>>;
  statuses: Record<string, number>;
}

const OWN = new Set(["acceptance", "acceptance-agents"]);
const own = (a: Account): boolean =>
  OWN.has(a.login.toLowerCase()) || OWN.has((a.owner ?? "").toLowerCase());

/** What an account carries, as counts by kind. */
function tally(all: readonly Account[], claimer: string | undefined): Counts["accounts"] {
  const n: Record<string, number> = {};
  const add = (k: string, by = 1): void => {
    n[k] = (n[k] ?? 0) + by;
  };
  for (const a of all) {
    if (claimer !== undefined && a.login.toLowerCase() === claimer.toLowerCase()) continue;
    add("type:" + a.type);
    if (a.siteAdmin === true) add("siteAdmin");
    if (a.grant !== undefined && a.grant !== null) add("agents with a grant");
    if (a.chosen !== undefined && a.chosen !== null) add("grants a person chose");
    if (a.revoked === true) add("revoked");
    if (a.plan !== undefined && a.plan !== null) add("plans");
    if (a.rateLimit !== undefined && a.rateLimit !== null) add("rate limits");
    add("members", a.members?.length ?? 0);
    add("teams", a.teams?.length ?? 0);
    add("team members", (a.teams ?? []).reduce((s, t) => s + (t.members?.length ?? 0), 0));
    add("identities", a.identities?.length ?? 0);
  }
  return n;
}

const signinOf = (s: Signin): Counts["signin"] => ({
  name: s.name,
  join: s.join,
  domains: Array.isArray(s.domains) ? s.domains.length : 0,
  verifiedEmail: s.verifiedEmail,
  invites: s.invites?.length ?? 0,
});

async function fromBackup(dir: string): Promise<Counts> {
  const lines = readFileSync(join(dir, "accounts.jsonl"), "utf8").split("\n").filter(Boolean);
  const head = JSON.parse(lines.shift() ?? "{}") as { signin?: Signin };
  const all = lines.map((l) => JSON.parse(l) as Account);
  const projects: Counts["projects"] = {};
  const root = join(dir, "_projects");
  if (existsSync(root))
    for (const owner of readdirSync(root))
      for (const number of readdirSync(join(root, owner))) {
        const m = JSON.parse(readFileSync(join(root, owner, number, "manifest.json"), "utf8")) as {
          tables: { name: string; rows: number }[];
        };
        projects[`${owner}/${number}`] = Object.fromEntries(m.tables.map((t) => [t.name, t.rows]));
      }
  const statuses: Counts["statuses"] = {};
  const sc = join(dir, "_statuses", "contents.json");
  if (existsSync(sc)) {
    const c = JSON.parse(readFileSync(sc, "utf8")) as { tables: Record<string, { rows: number }> };
    for (const [owner, t] of Object.entries(c.tables)) statuses[owner] = t.rows;
  }
  return {
    accounts: tally(all.filter((a) => !own(a)), undefined),
    leftOut: all.filter(own).length,
    signin: signinOf(head.signin ?? {}),
    projects,
    statuses,
  };
}

/**
 * The instance, exported into a folder of the backup's shape by githost's own export code (the
 * githost checkout at GITHOST_CHECKOUT, at the instance's commit), then counted as a backup is. The
 * folder is deleted once counted.
 */
async function fromInstance(base: string): Promise<Counts> {
  const token = process.env["GITHOST_TOKEN"];
  if (token === undefined || token === "") throw new Error("GITHOST_TOKEN is not set");
  const checkout = process.env["GITHOST_CHECKOUT"];
  if (checkout === undefined || checkout === "") throw new Error("GITHOST_CHECKOUT is not set");
  const backup = (await import(join(checkout, "scripts/backup.ts"))) as {
    client: (base: string, token: string) => unknown;
    exportAccounts: (c: unknown, file: string) => Promise<number>;
  };
  const statusesOf = (await import(join(checkout, "scripts/backup-statuses.ts"))) as {
    backupStatuses: (c: unknown, dir: string) => Promise<unknown>;
  };
  const projectsOf = (await import(join(checkout, "scripts/backup-projects.ts"))) as {
    backupProjects: (c: unknown, dir: string, said: (s: string) => void) => Promise<unknown>;
  };
  const c = backup.client(base, token);
  const dir = mkdtempSync(join(tmpdir(), "proof-counts-"));
  try {
    await backup.exportAccounts(c, join(dir, "accounts.jsonl"));
    await statusesOf.backupStatuses(c, dir);
    await projectsOf.backupProjects(c, dir, () => undefined);
    const r = await fetch(base + "/api/v3/user", { headers: { authorization: "Bearer " + token } });
    const me = ((await r.json()) as { login: string }).login;
    const counts = await fromBackup(dir);
    // Whoever claimed the instance isn't the backup's.
    const lines = readFileSync(join(dir, "accounts.jsonl"), "utf8").split("\n").filter(Boolean).slice(1);
    const all = lines.map((l) => JSON.parse(l) as Account);
    delete counts.statuses[me];
    return { ...counts, accounts: tally(all.filter((a) => !own(a)), me) };
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
}

const counts = mode === "backup" ? await fromBackup(from) : await fromInstance(from);
writeFileSync(out, JSON.stringify(counts, null, 2) + "\n", { mode: 0o600 });
const sum = (r: Record<string, number>): number => Object.values(r).reduce((a, b) => a + b, 0);
console.log(
  JSON.stringify({
    accounts: counts.accounts,
    leftOut: counts.leftOut,
    signin: { ...counts.signin, name: typeof counts.signin.name === "string" ? "set" : "none", join: typeof counts.signin.join === "string" ? counts.signin.join : "set" },
    projects: Object.keys(counts.projects).length,
    projectRows: sum(Object.fromEntries(Object.entries(counts.projects).map(([k, v]) => [k, sum(v)]))),
    statusOwners: Object.keys(counts.statuses).length,
    statuses: sum(counts.statuses),
  }),
);
