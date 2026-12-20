// issues-mcp.ts as a walk for githost's scripts/look.ts, on a fresh githost: mara stands in for ines. Put
// agent-kit.ts and issues-mcp.ts beside it. Its result is its own last line, "nothing failed" or "N failed".
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
export default async function walk(w: any): Promise<void> {
  const here = dirname(fileURLToPath(import.meta.url));
  process.env["TMPDIR"] ??= "/tmp";
  process.env["BASE"] = w.base;
  process.env["PACE"] ??= "300";
  mkdirSync(join(process.env["TMPDIR"], "use"), { recursive: true });
  writeFileSync(join(process.env["TMPDIR"], "use", "mara.txt"), w.seed.session, { mode: 0o600 });
  const copy = join(here, "issues-mcp-as-mara.ts");
  writeFileSync(copy, readFileSync(join(here, "issues-mcp.ts"), "utf8").replace(/\bines\b/g, "mara"));
  await import(pathToFileURL(copy).href);
}
