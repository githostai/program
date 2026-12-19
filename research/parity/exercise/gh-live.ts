/**
 * Runs gh's everyday reading commands against a live githost, as gh treats an Enterprise host, which a
 * local github.localhost isn't. It only reads. Each command prints whether it answered and how it began.
 *
 *   GH_HOST=githost.ai GH_ENTERPRISE_TOKEN=... node gh-live.ts [owner/repo] [pull request number]
 */
import { spawnSync } from "node:child_process";
import { mkdtempSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

const host = process.env.GH_HOST ?? "githost.ai";
const repo = process.argv[2] ?? "githost/githost";
const pull = process.argv[3] ?? "147";
const owner = repo.split("/")[0] ?? repo;
const own = mkdtempSync(join(tmpdir(), "gh-live-"));
const env = {
  ...process.env,
  GH_HOST: host,
  GH_CONFIG_DIR: own,
  // gh keeps some of a host's answers, /meta among them, so an earlier run's would hide a deploy.
  XDG_CACHE_HOME: own,
  GH_PROMPT_DISABLED: "1",
  GH_NO_UPDATE_NOTIFIER: "1",
};

function gh(args: string[]): { status: number; out: string } {
  const ran = spawnSync("gh", args, { env, encoding: "utf8", timeout: 60_000 });
  return { status: ran.status ?? -1, out: (ran.stdout + ran.stderr).trim() };
}

const at = ["-R", `${host}/${repo}`];
const head = gh(["pr", "view", pull, ...at, "--json", "headRefName", "--jq", ".headRefName"]);
if (head.status !== 0) {
  console.error(`couldn't read ${repo}#${pull}: ${head.out}`);
  process.exit(1);
}
const branch = head.out;

const commands: string[][] = [
  ["pr", "view", branch, ...at],
  ["pr", "view", branch, ...at, "--json", "number,state,headRefName"],
  ["pr", "checks", branch, ...at],
  ["pr", "diff", branch, ...at, "--name-only"],
  ["pr", "list", ...at, "-H", branch, "--state", "all"],
  ["pr", "view", pull, ...at, "--comments"],
  ["pr", "view", pull, ...at, "--json", "commits"],
  ["pr", "view", pull, ...at, "--json", "files"],
  ["pr", "view", pull, ...at, "--json", "commits,files"],
  ["pr", "status", ...at],
  ["pr", "list", ...at, "--search", "gate", "--state", "all", "-L", "3"],
  ["issue", "list", ...at, "-L", "3"],
  ["issue", "list", ...at, "--search", "index", "--state", "all", "-L", "3"],
  ["issue", "status", ...at],
  ["search", "issues", "index", "--repo", repo, "-L", "3"],
  ["search", "prs", "gate", "--repo", repo, "-L", "3"],
  ["search", "repos", owner, "-L", "3"],
  ["search", "commits", "index", "--repo", repo, "-L", "3"],
  ["search", "code", "installed_version", "--repo", repo, "-L", "3"],
  ["label", "list", ...at, "-L", "3"],
  ["release", "list", ...at, "-L", "3"],
  ["run", "list", ...at, "-L", "3"],
  ["workflow", "list", ...at],
  ["repo", "view", `${host}/${repo}`, "--json", "name,visibility"],
  ["repo", "list", owner, "-L", "3"],
];

const meta = gh(["api", "meta"]);
console.log(`${host} ${meta.out}`);
let failed = 0;
for (const args of commands) {
  const { status, out } = gh(args);
  if (status !== 0) failed++;
  const start = out === "" ? "(nothing)" : out.replace(/\s+/g, " ").slice(0, 140);
  console.log(`${status === 0 ? "ok  " : `FAIL ${status}`} gh ${args.join(" ")}\n       ${start}`);
}
console.log(`${commands.length - failed} of ${commands.length} answered`);
