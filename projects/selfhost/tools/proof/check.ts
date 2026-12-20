// Checks a restored instance against what its backup held (projects/selfhost/notebooks/restore-proof.md):
// each repository the backup has, apart from the acceptance interface's own, cloned from the instance
// with an ordinary account's read access, `git fsck --full`, and its refs compared with the export's.
//
//   GITHOST_TOKEN=<the checking account's token> node check.ts <instance URL> <expected.json> <work dir>
//
// expected.json: {repos: {"owner/name": {refs: {"refs/heads/main": "<sha>", …}, acceptance_own?: boolean}}}.
// It prints counts only, never a name: the instance holds another instance's private data. What differs
// goes to <work dir>/check.problems.json, by repository, for the checker to read and then delete with the
// clones, which go in <work dir>/clones and are removed as each is checked.
import { execFileSync } from "node:child_process";
import { mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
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

const counts = { of: 0, acceptance: 0, cloned: 0, fsck: 0, refsMatch: 0, refs: 0, empty: 0 };
const problems: Record<string, string[]> = {};
const problem = (repo: string, what: string): void => {
  (problems[repo] ??= []).push(what);
};

let n = 0;
for (const [full, want] of Object.entries(expected.repos)) {
  if (want.acceptance_own === true) {
    counts.acceptance++;
    continue;
  }
  counts.of++;
  const dir = join(clones, String(++n));
  try {
    git(["clone", "--mirror", "--quiet", `${base}/${full}.git`, dir]);
    counts.cloned++;
  } catch (e) {
    problem(full, "clone: " + String((e as { stderr?: string }).stderr ?? e).slice(0, 300));
    continue;
  }
  try {
    try {
      git(["fsck", "--full", "--no-dangling", "--no-progress"], dir);
      counts.fsck++;
    } catch (e) {
      problem(full, "fsck: " + String((e as { stderr?: string }).stderr ?? e).slice(0, 300));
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
    const wantRefs = Object.entries(want.refs);
    counts.refs += wantRefs.length;
    if (wantRefs.length === 0) counts.empty++;
    const missing = wantRefs.filter(([r, sha]) => got.get(r) !== sha);
    const extra = [...got.keys()].filter((r) => !(r in want.refs));
    if (missing.length === 0 && extra.length === 0) counts.refsMatch++;
    for (const [r, sha] of missing)
      problem(full, `ref ${r}: backup ${sha}, here ${got.get(r) ?? "none"}`);
    for (const r of extra) problem(full, `ref ${r}: here, not in the backup`);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
}
writeFileSync(join(work, "check.problems.json"), JSON.stringify(problems, null, 2));
console.log(
  `${String(counts.of)} repositories to check (${String(counts.acceptance)} of the acceptance interface's left out): ` +
    `${String(counts.cloned)} cloned, ${String(counts.fsck)} pass fsck, ${String(counts.refsMatch)} with every ref as the backup had it ` +
    `(${String(counts.refs)} refs in all, ${String(counts.empty)} repositories with none); ` +
    `${String(Object.keys(problems).length)} with a problem (in check.problems.json)`,
);
