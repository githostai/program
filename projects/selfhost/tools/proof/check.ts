// Checks a restored instance against what its backup held (githost/githost#300):
// each repository the backup has, apart from the acceptance interface's own, cloned from the instance
// with an ordinary account's read access, `git fsck --full`, and its refs compared with the export's.
//
//   GITHOST_TOKEN=<the checking account's token> node check.ts <instance URL> <expected.json> <work dir>
//
// expected.json: {repos: {"owner/name": {refs: {"refs/heads/main": "<sha>", …}, acceptance_own?: boolean}}}.
// It prints counts only, never a name: the instance holds another instance's private data. What differs
// goes to <work dir>/check.problems.json, by repository, for the checker to read and then delete with the
// clones, which go in <work dir>/clones and are removed as each is checked. <work dir>/check.done.json has
// each repository's result as it's found, and a check run again goes on from it: delete it to start over.
import { execFileSync } from "node:child_process";
import { existsSync, mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const [base, expectedFile, work] = process.argv.slice(2);
if (base === undefined || expectedFile === undefined || work === undefined)
  throw new Error("usage: check.ts <instance URL> <expected.json> <work dir>");
const token = process.env["GITHOST_TOKEN"];
if (token === undefined || token === "") throw new Error("GITHOST_TOKEN is not set");

interface Expected {
  readonly repos: Readonly<
    Record<string, { readonly refs: Readonly<Record<string, string>>; readonly acceptance_own?: boolean }>
  >;
}
const expected = JSON.parse(readFileSync(expectedFile, "utf8")) as Expected;
const clones = join(work, "clones");
mkdirSync(clones, { recursive: true });

/** git with the token as a header, never in a URL or an argument a log would keep. */
const git = (args: readonly string[], cwd?: string): string =>
  execFileSync("git", ["-c", "http.extraHeader=Authorization: Bearer " + token, ...args], {
    cwd,
    encoding: "utf8",
    maxBuffer: 1 << 30,
    stdio: ["ignore", "pipe", "pipe"],
    env: { ...process.env, GIT_TERMINAL_PROMPT: "0" },
  });

/** What one repository's check found. */
interface Checked {
  readonly cloned: boolean;
  readonly fsck: boolean;
  readonly refs: number;
  readonly problems: readonly string[];
}

const said = (e: unknown): string =>
  String((e as { stderr?: string }).stderr ?? e).slice(0, 300);

function check(full: string, want: Readonly<Record<string, string>>): Checked {
  const dir = join(clones, "one");
  rmSync(dir, { recursive: true, force: true });
  const refs = Object.keys(want).length;
  try {
    git(["clone", "--mirror", "--quiet", `${base}/${full}.git`, dir]);
  } catch (e) {
    return { cloned: false, fsck: false, refs, problems: ["clone: " + said(e)] };
  }
  const problems: string[] = [];
  let fsck = true;
  try {
    git(["fsck", "--full", "--no-dangling", "--no-progress"], dir);
  } catch (e) {
    fsck = false;
    problems.push("fsck: " + said(e));
  }
  const got = new Map(
    git(["for-each-ref", "--format=%(refname) %(objectname)"], dir)
      .split("\n")
      .filter(Boolean)
      .map((l): [string, string] => {
        const [ref = "", sha = ""] = l.split(" ");
        return [ref, sha];
      }),
  );
  for (const [r, sha] of Object.entries(want))
    if (got.get(r) !== sha) problems.push(`ref ${r}: backup ${sha}, here ${got.get(r) ?? "none"}`);
  for (const r of got.keys()) if (!(r in want)) problems.push(`ref ${r}: here, not in the backup`);
  rmSync(dir, { recursive: true, force: true });
  return { cloned: true, fsck, refs, problems };
}

// Each repository's result is kept as it's found, so a check that's stopped goes on from there.
const doneFile = join(work, "check.done.json");
const done: Record<string, Checked> = existsSync(doneFile)
  ? (JSON.parse(readFileSync(doneFile, "utf8")) as Record<string, Checked>)
  : {};
const all = Object.entries(expected.repos);
const ours = all.filter(([, r]) => r.acceptance_own !== true);
for (const [full, { refs }] of ours) {
  if (done[full] !== undefined) continue;
  done[full] = check(full, refs);
  writeFileSync(doneFile, JSON.stringify(done), { mode: 0o600 });
  console.error(`${String(Object.keys(done).length)} of ${String(ours.length)} checked`);
}
const results = ours.flatMap(([full]) => done[full] ?? []);
const problems = Object.fromEntries(
  Object.entries(done).flatMap(([full, r]) => (r.problems.length > 0 ? [[full, r.problems]] : [])),
);
const counts = {
  of: ours.length,
  acceptance: all.length - ours.length,
  cloned: results.filter((r) => r.cloned).length,
  fsck: results.filter((r) => r.fsck).length,
  refsMatch: results.filter((r) => r.cloned && !r.problems.some((p) => p.startsWith("ref "))).length,
  refs: results.reduce((n, r) => n + r.refs, 0),
  empty: results.filter((r) => r.cloned && r.refs === 0).length,
};
writeFileSync(join(work, "check.problems.json"), JSON.stringify(problems, null, 2));
console.log(
  `${String(counts.of)} repositories to check (${String(counts.acceptance)} of the acceptance interface's left out): ` +
    `${String(counts.cloned)} cloned, ${String(counts.fsck)} pass fsck, ${String(counts.refsMatch)} with every ref as the backup had it ` +
    `(${String(counts.refs)} refs in all, ${String(counts.empty)} repositories with none); ` +
    `${String(Object.keys(problems).length)} with a problem (in check.problems.json)`,
);
