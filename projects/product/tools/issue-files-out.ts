// Take the issue files off a branch once their issues are checked: links to them in the
// repository's other Markdown become links to the issues, and the files and their comment folders go.
//
//   node issue-files-out.ts --clone <dir> --repo owner/name --numbers <file> [--origin https://githost.ai] [--write]
//
// `--numbers` is `path<TAB>number`, a line each (issue-numbers.tsv). Only files named there go, so one
// that was never imported stays, and it's listed. A path that names one of them, in code type or bare
// (`issues/x.md`), becomes `owner/name#12`: the document's own project's file by that name, or the only
// one there is. One that could be two, and any in a code block, is left and listed.
// Without --write it prints what it would do. It can run again after a project branch merges. It
// commits nothing: look at `git diff --stat` first.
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

/** The documents about the files themselves, whose paths stay. */
const ABOUT = /(^|\/)(ISSUES|dogfood-issues)\.md$/;

/** The one issue file a path written in `doc` names, whole or from its `issues/` folder; else every one it could be. */
function named(doc: string, path: string): readonly string[] {
  const to = posix.normalize(path.replace(/^\//, ""));
  const beside = issueOf(posix.normalize(posix.join(posix.dirname(doc), to)));
  if (beside !== undefined) return [beside];
  const project = /^projects\/[^/]+\//.exec(doc)?.[0] ?? "";
  const own = issueOf(project + to);
  if (own !== undefined) return [own];
  const end = issueOf(to);
  const tail = to.endsWith(".md") ? "/" + to : to;
  return [
    ...new Set([
      ...(end === undefined ? [] : [end]),
      ...[...numbers.keys()].filter((f) => f.endsWith(tail)),
    ]),
  ];
}

const leftAlone: string[] = [];
let mentions = 0;
/** `text` with each path in code type that names one issue file as its issue's number; code blocks as they are. */
function numbered(doc: string, text: string): string {
  let fence: string | undefined;
  return text
    .split("\n")
    .map((line, i) => {
      const mark = /^\s*(?:>\s*)*(`{3,}|~{3,})/.exec(line)?.[1];
      if (mark !== undefined && (fence === undefined || mark.startsWith(fence))) {
        fence = fence === undefined ? mark : undefined;
        return line;
      }
      const number = (whole: string, path: string): string => {
        const is = fence === undefined ? named(doc, path) : [];
        const [one] = is;
        if (one === undefined || is.length > 1) {
          const why = is.length > 1 ? `could be ${is.join(", ")}` : fence === undefined ? "no such file" : "code block";
          leftAlone.push(`${doc}:${String(i + 1)}: ${path} (${why})`);
          return whole;
        }
        mentions += 1;
        return `${repo ?? ""}#${String(numbers.get(one))}`;
      };
      // A code span that is a path and nothing else, then bare paths between the spans.
      return line
        .split(/(`+[^`]*`+)/)
        .map((part) => {
          const span = /^`([^`\s]*issues\/[^`\s*<>{}]+\.md)`$/.exec(part)?.[1];
          if (span !== undefined) return number(part, span);
          if (part.startsWith("`")) return part;
          return part.replace(/(?<![\w/.:@%-]|\]\()((?:\.{0,2}\/)?(?:[\w.-]+\/)*issues\/[\w./-]+\.md)(?![\w/])/g, number);
        })
        .join("");
    })
    .join("\n");
}

let links = 0;
const changed: string[] = [];
for (const path of tracked) {
  if (!path.endsWith(".md") || going.has(path)) continue;
  const text = readFileSync(join(clone, path), "utf8");
  const linked = text.replace(/\[([^\]]*)\]\(([^)\s]+\.md)(?:#[^)\s]*)?\)/g, (whole, says: string, to: string) => {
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
  const now = ABOUT.test(path) ? linked : numbered(path, linked);
  if (now === text) continue;
  changed.push(path);
  if (write) writeFileSync(join(clone, path), now);
}
if (write) for (const p of gone) rmSync(join(clone, p));

const files = gone.filter((p) => numbers.has(p)).length;
console.log(`${write ? "" : "Would: "}${files} issue files and ${gone.length - files} comment files go; ${links} links and ${mentions} paths in ${changed.length} files change.`);
if (leftAlone.length > 0) console.log(`Paths left as they are:\n${leftAlone.map((p) => "- " + p).join("\n")}`);
if (left.length > 0) console.log(`Left, not in --numbers:\n${left.map((p) => "- " + p).join("\n")}`);
