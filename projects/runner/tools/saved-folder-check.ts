// Whether one agent's saved folder still needs code that's only for old ones (notebooks/githostd-edge.md,
// "Code for old saved folders"). It reads the folder's `manifest`, as R2 holds it, on stdin:
//
//   <fetch the manifest to stdout> | node projects/runner/tools/saved-folder-check.ts
//
// and prints one line of yes or no, and nothing else. A manifest names an agent's files, so it's never
// written to disk here, and no name in it is ever printed, in an error either.
//
//   processes  it holds Claude Code's records of running processes, which githostd's `remember` removes
//   history    it holds a clone saved without its history, which githostd's clones.rs fetches back
import { inflateSync } from "node:zlib";

/** runner.rs CLAUDE_PROCESSES, under the home folder that's saved. */
const PROCESSES = ["sessions", "daemon", "daemon.lock", "daemon.status.json"].map((p) => ".claude/" + p);
/** clones.rs LISTED and AGAIN, in a clone's `.git`. */
const LISTED = ".git/githost-unpushed.list";
const AGAIN = "githost-wake-again";

function check(stored: Buffer): string {
  const manifest = JSON.parse(inflateSync(stored).toString("utf8")) as { version: unknown; entries: unknown };
  if (manifest.version !== 1 || typeof manifest.entries !== "object" || manifest.entries === null) throw new Error();
  const paths = Object.keys(manifest.entries);
  const held = new Set(paths);
  const processes = paths.some((p) => PROCESSES.some((q) => p === q || p.startsWith(q + "/")));
  // As clones.rs `waiting`: the list is there, and its objects aren't, or a wake couldn't finish.
  const history = paths
    .filter((p) => p.endsWith(LISTED))
    .map((p) => p.slice(0, p.lastIndexOf("/") + 1))
    .some((git) => !held.has(git + "objects") || held.has(git + AGAIN));
  return `processes=${processes ? "yes" : "no"} history=${history ? "yes" : "no"}`;
}

const chunks: Buffer[] = [];
for await (const c of process.stdin) chunks.push(c as Buffer);
try {
  console.log(check(Buffer.concat(chunks)));
} catch {
  // The error itself could quote the manifest.
  console.log("unreadable");
  process.exitCode = 1;
}
