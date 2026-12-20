// Compares every account a backup holds with the same one on the instance it was restored onto, field by
// field, where counts.ts compares only how many there are (githost/githost#300). An agent's grant that
// came back as another grant counts as different here.
//
//   GITHOST_TOKEN=<a site administrator's token> GITHOST_CHECKOUT=<githost at the instance's commit> \
//     NODE_USE_ENV_PROXY=1 node accounts.ts <backup dir> <URL> <out.json>
//
// It prints counts by field only. <out.json> has the logins that differ and in which fields: it names
// another instance's accounts, so it stays where only the checker reads it, and is deleted once read.
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

const [from, base, out] = process.argv.slice(2);
if (from === undefined || base === undefined || out === undefined)
  throw new Error("usage: accounts.ts <backup dir> <URL> <out.json>");
const token = process.env["GITHOST_TOKEN"];
if (token === undefined || token === "") throw new Error("GITHOST_TOKEN is not set");
const checkout = process.env["GITHOST_CHECKOUT"];
if (checkout === undefined || checkout === "") throw new Error("GITHOST_CHECKOUT is not set");

type Account = Readonly<Record<string, unknown>> & { readonly login: string };

const OWN = new Set(["acceptance", "acceptance-agents"]);
const own = (a: Account): boolean =>
  OWN.has(a.login.toLowerCase()) ||
  (typeof a["owner"] === "string" && OWN.has(a["owner"].toLowerCase()));

/**
 * A value with its keys in order, and a list in its members' order, so only what it holds is compared.
 * Without ids: an account or a team has a new one on each instance.
 */
function plain(v: unknown): unknown {
  if (Array.isArray(v))
    return v.map(plain).sort((x, y) => (JSON.stringify(x) < JSON.stringify(y) ? -1 : 1));
  if (typeof v !== "object" || v === null) return v;
  return Object.fromEntries(
    Object.entries(v)
      .filter(([k]) => k !== "id")
      .sort(([x], [y]) => (x < y ? -1 : 1))
      .map(([k, x]) => [k, plain(x)]),
  );
}

/** The file's accounts by login; its first line is the instance's sign-in, not an account. */
const read = (file: string): Map<string, Account> =>
  new Map(
    readFileSync(file, "utf8")
      .split("\n")
      .filter(Boolean)
      .slice(1)
      .map((l) => JSON.parse(l) as Account)
      .filter((a) => !own(a))
      .map((a) => [a.login.toLowerCase(), a]),
  );

const backup = (await import(join(checkout, "scripts/backup.ts"))) as {
  client: (base: string, token: string) => unknown;
  exportAccounts: (c: unknown, file: string) => Promise<number>;
};
const dir = mkdtempSync(join(tmpdir(), "proof-accounts-"));
try {
  const file = join(dir, "accounts.jsonl");
  await backup.exportAccounts(backup.client(base, token), file);
  const want = read(join(from, "accounts.jsonl"));
  const got = read(file);
  const fields: Record<string, { same: number; differ: number }> = {};
  const differ: Record<string, string[]> = {};
  let missing = 0;
  for (const [login, a] of want) {
    const b = got.get(login);
    if (b === undefined) {
      missing++;
      differ[login] = ["missing"];
      continue;
    }
    for (const k of new Set([...Object.keys(a), ...Object.keys(b)])) {
      if (k === "id") continue;
      const n = (fields[k] ??= { same: 0, differ: 0 });
      // A field left out says the same as one that's null.
      if (JSON.stringify(plain(a[k] ?? null)) === JSON.stringify(plain(b[k] ?? null))) n.same++;
      else {
        n.differ++;
        (differ[login] ??= []).push(k);
      }
    }
  }
  const extra = [...got.keys()].filter((l) => !want.has(l));
  writeFileSync(out, JSON.stringify({ differ, extra }, null, 2) + "\n", { mode: 0o600 });
  console.log(JSON.stringify({ accounts: want.size, missing, extra: extra.length, fields }, null, 1));
} finally {
  rmSync(dir, { recursive: true, force: true });
}
