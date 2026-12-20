// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/gh-wide.ts. Used in run 50562208335, at main 2bbd1dd161.
// A parity check by use, not for main: the gh commands that still wait to be used, with gh 2.107.0 (the pin in
// tests/gh) pointed at githost as an Enterprise host, as on githost.ai, not as github.localhost, which gh treats
// as github.com's twin. A loopback https port with a certificate made for the run stands in front of the server.
//   1. `gh pr merge <branch>`: by the branch's name, and REST then says merged.
//   2. `gh issue edit --add-assignee @me`, then by login.
//   3. `gh workflow run <file>`: a run is queued (not that it ran).
//   4. `review-requested:`: mara asks ines to review two pull requests; ines lists them by her login and by @me,
//      and `gh search prs --review-requested`.
// Only on repositories and people it makes. For scripts/look.ts, on githost main 28f7da22618 or later.
import { spawn, execFileSync } from "node:child_process";
import { existsSync, mkdtempSync, readFileSync } from "node:fs";
import { request, type IncomingMessage, type ServerResponse } from "node:http";
import { createServer } from "node:https";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { signInByLink } from "../../tests/signin/claim.ts";
import type { Walk } from "../look.ts";

const PORT = 18443;
const HOST = `localhost:${PORT}`;

export default async function walk(w: Walk): Promise<void> {
  const { base: B, check } = w;
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  // What the server answers is printed as it came, so it stays unknown-shaped here.
  const call = async (method: string, path: string, body?: unknown, token: string = w.seed.token): Promise<{ status: number; json: any }> => {
    if (method !== "GET") await pause(1200);
    const r = await fetch(B + path, {
      method,
      redirect: "manual",
      headers: { accept: "application/json", "content-type": "application/json", authorization: `Bearer ${token}` },
      ...(body === undefined ? {} : { body: JSON.stringify(body) }),
    });
    const text = await r.text();
    try { return { status: r.status, json: JSON.parse(text) }; } catch { return { status: r.status, json: text.slice(0, 200) }; }
  };
  const part = async (name: string, f: () => Promise<void>): Promise<void> => {
    console.log(`\n## ${name}`);
    try { await f(); } catch (e) { check(`${name}: ran to its end`, false, String(e).slice(0, 300)); }
  };
  const b64 = (s: string): string => Buffer.from(s).toString("base64");

  // The https port in front of the server, once for the walk.
  const folder = mkdtempSync(join(tmpdir(), "gh-wide-"));
  const key = join(folder, "key.pem"), cert = join(folder, "cert.pem");
  execFileSync("openssl", [
    "req", "-x509", "-newkey", "rsa:2048", "-nodes", "-keyout", key, "-out", cert, "-days", "2",
    "-subj", "/CN=localhost", "-addext", "subjectAltName=DNS:localhost", "-addext", "extendedKeyUsage=serverAuth",
  ], { stdio: "ignore" });
  const upstream = new URL(B);
  const pass = (incoming: IncomingMessage, outgoing: ServerResponse): void => {
    const onward = request(new URL(incoming.url ?? "/", upstream), { method: incoming.method, headers: { ...incoming.headers, host: upstream.host } }, (answer) => {
      outgoing.writeHead(answer.statusCode ?? 502, answer.headers);
      answer.pipe(outgoing);
    });
    onward.on("error", (e) => { outgoing.writeHead(502, { "content-type": "text/plain" }); outgoing.end(`gh-wide: ${e.message}\n`); });
    incoming.pipe(onward);
  };
  const server = createServer({ key: readFileSync(key), cert: readFileSync(cert) }, pass);
  await new Promise<void>((r) => server.listen(PORT, "127.0.0.1", r));

  // githost's checkout: the first folder up from here that has tests/gh.
  let root = import.meta.dirname;
  while (!existsSync(join(root, "tests/gh/fetch-gh.ts")) && root !== "/") root = join(root, "..");
  const gh = process.env.GH_BIN ?? execFileSync(process.execPath, [join(root, "tests/gh/fetch-gh.ts")], { encoding: "utf8" }).trim().split("\n").pop()!;

  // gh, as whoever `token` is. Spawned, not run in a blocking call, since the https port is in this process.
  const run = async (args: string[], want?: RegExp, token: string = w.seed.token): Promise<string> => {
    await pause(1200);
    const env = {
      ...process.env,
      GH_HOST: HOST, GH_ENTERPRISE_TOKEN: token, GH_TOKEN: "", GITHUB_TOKEN: "",
      GH_CONFIG_DIR: mkdtempSync(join(folder, "config-")), XDG_CACHE_HOME: mkdtempSync(join(folder, "cache-")),
      SSL_CERT_FILE: cert, NO_PROXY: "localhost", no_proxy: "localhost", HTTP_PROXY: "", HTTPS_PROXY: "",
      GH_PROMPT_DISABLED: "1", GH_NO_UPDATE_NOTIFIER: "1", GH_TELEMETRY: "false",
    };
    const { code, out } = await new Promise<{ code: number | null; out: string }>((resolve) => {
      const child = spawn(gh, args, { env, stdio: ["ignore", "pipe", "pipe"] });
      let out = "";
      child.stdout.on("data", (d) => (out += d));
      child.stderr.on("data", (d) => (out += d));
      const timer = setTimeout(() => child.kill(), 60_000);
      child.on("close", (code) => { clearTimeout(timer); resolve({ code, out }); });
    });
    check(`gh ${args.join(" ")}`, code === 0 && (want === undefined || want.test(out)), out.trim().split("\n").slice(0, 4).join(" | ").slice(0, 300));
    return out;
  };

  const me = String((await call("GET", "/api/v3/user")).json.login);
  const name = `gh-wide-${t}`, own = `${me}/${name}`, R = `/api/v3/repos/${own}`, at = `${HOST}/${own}`;
  const made = await call("POST", "/api/v3/user/repos", { name, auto_init: true, private: false });
  check("made a public repository", made.status === 201, made.status);
  const head = (await call("GET", `${R}/git/ref/heads/main`)).json?.object?.sha;
  const pull = async (branch: string, title: string): Promise<number> => {
    await call("POST", `${R}/git/refs`, { ref: `refs/heads/${branch}`, sha: head });
    await call("PUT", `${R}/contents/${branch}.txt`, { message: title, content: b64(`${branch}\n`), branch });
    const p = await call("POST", `${R}/pulls`, { title, head: branch, base: "main", body: "Made by the parity walk" });
    return Number(p.json?.number);
  };

  try {
    await part("gh pr merge, by the branch's name", async () => {
      const n = await pull("merge-me", "Merge me by name");
      check("opened a pull request to merge", n > 0, n);
      await pause(3000);
      await run(["pr", "merge", "merge-me", "-R", at, "--merge"]);
      const p = await call("GET", `${R}/pulls/${n}`);
      check("REST says it's merged", p.json?.merged === true && p.json?.state === "closed", [p.status, p.json?.merged, p.json?.state, p.json?.message]);
    });

    await part("gh issue edit --add-assignee", async () => {
      const i = await call("POST", `${R}/issues`, { title: "Assign me", body: "x" });
      const n = Number(i.json?.number);
      await run(["issue", "edit", String(n), "-R", at, "--add-assignee", "@me"]);
      const a = await call("GET", `${R}/issues/${n}`);
      check("assigned to me by @me", (a.json?.assignees ?? []).some((x: any) => x.login === me), (a.json?.assignees ?? []).map((x: any) => x.login));
      await run(["issue", "edit", String(n), "-R", at, "--remove-assignee", me]);
      await run(["issue", "edit", String(n), "-R", at, "--add-assignee", me]);
      const b = await call("GET", `${R}/issues/${n}`);
      check(`assigned to ${me} by login`, (b.json?.assignees ?? []).some((x: any) => x.login === me), (b.json?.assignees ?? []).map((x: any) => x.login));
    });

    await part("gh workflow run", async () => {
      const yml = ["name: by-hand", "on:", "  workflow_dispatch:", "jobs:", "  hello:", "    runs-on: ubuntu-latest", "    steps:", "      - run: echo hello", ""].join("\n");
      const put = await call("PUT", `${R}/contents/.github/workflows/by-hand.yml`, { message: "A workflow run by hand", content: b64(yml) });
      check("committed a workflow_dispatch workflow", put.status === 201, put.status);
      await pause(3000);
      const before = (await call("GET", `${R}/actions/runs`)).json?.total_count ?? 0;
      await run(["workflow", "list", "-R", at], /by-hand/);
      await run(["workflow", "run", "by-hand.yml", "-R", at, "--ref", "main"]);
      let runs: any = {};
      for (let i = 0; i < 10; i++) {
        await pause(2000);
        runs = (await call("GET", `${R}/actions/runs?event=workflow_dispatch`)).json;
        if ((runs?.workflow_runs ?? []).length > 0) break;
      }
      const r = runs?.workflow_runs?.[0];
      check("a run by hand is queued", r !== undefined && r.event === "workflow_dispatch", [before, runs?.total_count, r?.event, r?.status, r?.name]);
      await run(["run", "list", "-R", at, "--workflow", "by-hand.yml"], /by-hand|workflow_dispatch/);
    });

    await part("review-requested, as ines", async () => {
      await call("POST", "/api/principals", { name: "ines", kind: "user", token: false });
      const link = await call("POST", "/api/admin/signin/links", { login: "ines" }, w.seed.session);
      const ines = await signInByLink(B, String(link.json?.url), "ines", "ines");
      check("ines is signed in", ines.token.length > 0);
      // A reviewer has to be able to write, as on GitHub: ines is asked in, and says yes.
      const inv = await call("PUT", `${R}/collaborators/ines`, { permission: "push" });
      console.log("collaborator:", inv.status, JSON.stringify(inv.json).slice(0, 200));
      const invites = await call("GET", "/api/v3/user/repository_invitations", undefined, ines.token);
      for (const i of Array.isArray(invites.json) ? invites.json : []) await call("PATCH", `/api/v3/user/repository_invitations/${i.id}`, undefined, ines.token);
      const asked: number[] = [];
      for (const b of ["ask-one", "ask-two"]) {
        const n = await pull(b, `Review ${b}`);
        const r = await call("POST", `${R}/pulls/${n}/requested_reviewers`, { reviewers: ["ines"] });
        check(`asked ines to review #${n}`, r.status === 201, [r.status, r.json?.message]);
        asked.push(n);
      }
      await pause(5000);
      const both = new RegExp(asked.map((n) => `(?=[\\s\\S]*\\b${n}\\b)`).join(""));
      await run(["pr", "list", "-R", at, "--search", "review-requested:ines"], both, ines.token);
      await run(["pr", "list", "-R", at, "--search", "review-requested:@me"], both, ines.token);
      await run(["search", "prs", "--review-requested", "ines", "--owner", me], /Review ask-one[\s\S]*Review ask-two|Review ask-two[\s\S]*Review ask-one/, ines.token);
      await run(["pr", "status", "-R", at], /Review ask-/, ines.token);
    });
  } finally {
    server.close();
  }
}
