// Take the issue files off a branch once their issues are checked: links to them in the
// repository's other Markdown become links to the issues, and the files and their comment folders go.
//
//   node issue-files-out.ts --clone <dir> --repo owner/name --numbers <file> [--origin https://githost.ai] [--write]
//
// `--numbers` is what issues-import-run.ts wrote: `path<TAB>number`, a line each. Only files named
// there go, so one that was never imported stays, and it's listed. Without --write it prints what
// it would do. It commits nothing: look at `git diff --stat` first.
import { execFileSync } from "node:child_process";
import { readFileSync, rmSync, writeFileSync } from "node:fs";
import { join, posix } from "node:path";

const args = process.argv.slice(2);
const argv = (k: string): string | undefined => args[args.indexOf("--" + k) + 1 || args.length];
const clone = argv("clone");
const repo = argv("repo");
const numbersFile = argv("numbers");
if (clone === undefined || repo === undefined || numbersFile === undefined)
  throw new Error("usage: --clone <dir> --repo owner/name --numbers <file> [--origin url] [--write]");
const origin = argv("origin") ?? "https://githost.ai";
const write = args.includes("--write");

const numbers = new Map(
  readFileSync(numbersFile, "utf8")
    .split("\n")
    .filter((l) => l !== "")
    .map((l) => {
      const [path = "", n = ""] = l.split("\t");
      if (!/^\d+$/.test(n)) throw new Error("no number: " + l);
      return [path, Number(n)] as const;
    }),
);
const tracked = execFileSync("git", ["-C", clone, "ls-files", "-z"], { encoding: "utf8", maxBuffer: 1 << 28 })
  .split("\0")
  .filter((p) => p !== "");

/** The imported issue file `path` is, or is a comment of. */
const issueOf = (path: string): string | undefined =>
  numbers.has(path) ? path : numbers.has(posix.dirname(path) + ".md") ? posix.dirname(path) + ".md" : undefined;

const gone = tracked.filter((p) => issueOf(p) !== undefined);
const going = new Set(gone);
const left = tracked.filter((p) => /(^|\/)issues\/.+\.md$/.test(p) && !going.has(p));

let links = 0;
const changed: string[] = [];
for (const path of tracked) {
  if (!path.endsWith(".md") || going.has(path)) continue;
  const text = readFileSync(join(clone, path), "utf8");
  const now = text.replace(/\[([^\]]*)\]\(([^)\s]+\.md)(?:#[^)\s]*)?\)/g, (whole, says: string, to: string) => {
    if (/^[a-z]+:/i.test(to)) return whole;
    const at = to.startsWith("/") ? to.slice(1) : posix.normalize(posix.join(posix.dirname(path), to));
    const issue = issueOf(at);
    if (issue === undefined) return whole;
    links += 1;
    console.log(`${path}: ${to} -> #${String(numbers.get(issue))}`);
    // A link that says the file's path says the number instead.
    const words = /^`?[^\s]*\.md`?$/.test(says) ? `#${String(numbers.get(issue))}` : says;
    return `[${words}](${origin}/${repo}/issues/${String(numbers.get(issue))})`;
  });
  if (now === text) continue;
  changed.push(path);
  if (write) writeFileSync(join(clone, path), now);
}
if (write) for (const p of gone) rmSync(join(clone, p));

const files = gone.filter((p) => numbers.has(p)).length;
console.log(`${write ? "" : "Would: "}${files} issue files and ${gone.length - files} comment files go; ${links} links in ${changed.length} files change.`);
if (left.length > 0) console.log(`Left, not in --numbers:\n${left.map((p) => "- " + p).join("\n")}`);
