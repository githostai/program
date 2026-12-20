// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/deployments.ts. Used in run 50562208335, at main 2bbd1dd161.
// A parity check by use, not for main: the Deployments page with deployments on it (branches.md row 7). As a
// workflow would, over REST, it makes three environments and five deployments whose newest statuses are success,
// inactive (marked so by a later success), in_progress and failure; then reads /deployments and the activity log,
// each environment's and everyone's, signed in and signed out, and pictures them. Only on a repository it makes, as
// mara. For scripts/look.ts, on githost main 28f7da22618 or later.
import type { Walk } from "../look.ts";

export default async function walk(w: Walk): Promise<void> {
  const { page, base: B, check, shot } = w;
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  // What the server answers is printed as it came, so it stays unknown-shaped here.
  const api = async (method: string, path: string, body?: unknown, token: string | null = w.seed.token): Promise<{ status: number; json: any }> => {
    if (method !== "GET") await pause(900);
    const r = await fetch(B + path, { method, headers: { accept: "application/vnd.github+json", "content-type": "application/json", ...(token === null ? {} : { authorization: `Bearer ${token}` }) }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const text = await r.text();
    try { return { status: r.status, json: JSON.parse(text) }; } catch { return { status: r.status, json: text.slice(0, 200) }; }
  };
  const says = async (): Promise<string> => (await page.locator("main").innerText()).replace(/\s+/g, " ");
  const part = async (name: string, f: () => Promise<void>): Promise<void> => {
    console.log(`\n## ${name}`);
    try { await f(); } catch (e) { check(`${name}: ran to its end`, false, String(e).slice(0, 300)); await shot(`stopped-${name.replace(/\W+/g, "-")}`).catch(() => undefined); }
  };
  const four = async (name: string): Promise<void> => {
    for (const width of [1440, 390])
      for (const colorScheme of ["light", "dark"] as const) {
        await page.setViewportSize({ width, height: 900 });
        await page.emulateMedia({ colorScheme });
        await shot(`${name}-${String(width)}-${colorScheme}`, true);
      }
    await page.setViewportSize({ width: 1440, height: 900 });
    await page.emulateMedia({ colorScheme: "light" });
  };
  page.setDefaultTimeout(30_000);

  const made = await api("POST", "/api/v3/user/repos", { name: `deployments-${t}`, auto_init: true, private: false });
  const own = String(made.json.full_name), R = `/api/v3/repos/${own}`;
  check("made a public repository", made.status === 201, made.status);
  const main = String((await api("GET", `${R}/git/ref/heads/main`)).json?.object?.sha);
  await api("PUT", `${R}/contents/next.txt`, { message: "Next", content: Buffer.from("next\n").toString("base64"), branch: "main" });
  const head = String((await api("GET", `${R}/git/ref/heads/main`)).json?.object?.sha);
  await api("POST", `${R}/git/refs`, { ref: "refs/heads/next", sha: head });

  // As a workflow would: a deployment, then its statuses.
  const deploy = async (ref: string, environment: string, statuses: { state: string; description: string; environment_url?: string; log_url?: string }[]): Promise<number> => {
    const d = await api("POST", `${R}/deployments`, { ref, environment, auto_merge: false, required_contexts: [], description: `Deploy ${ref} to ${environment}` });
    check(`a deployment of ${ref} to ${environment} is made`, d.status === 201, [d.status, d.json?.message]);
    for (const s of statuses) {
      const r = await api("POST", `${R}/deployments/${d.json?.id}/statuses`, s);
      check(`  its status ${s.state}`, r.status === 201, [r.status, r.json?.message]);
    }
    return Number(d.json?.id);
  };
  const prodUrl = (n: number): string => `https://prod-${t}.example.com/build-${String(n)}`;

  await part("a workflow reports deployments", async () => {
    for (const env of ["production", "staging", "qa"]) {
      const e = await api("PUT", `${R}/environments/${env}`, {});
      check(`environment ${env} made`, e.status === 200, [e.status, e.json?.message]);
    }
    await deploy(main, "production", [{ state: "in_progress", description: "Rolling out build 1" }, { state: "success", description: "Serving build 1", environment_url: prodUrl(1) }]);
    await deploy("main", "production", [{ state: "queued", description: "Waiting" }, { state: "success", description: "Serving build 2", environment_url: prodUrl(2), log_url: `https://logs-${t}.example.com/2` }]);
    await deploy("next", "staging", [{ state: "in_progress", description: "Rolling out next" }]);
    await deploy("next", "staging", [{ state: "failure", description: "Health check failed", log_url: `https://logs-${t}.example.com/4` }]);
    const list = await api("GET", `${R}/deployments?per_page=10`);
    console.log("  .. REST lists:", Array.isArray(list.json) ? list.json.map((d: any) => [d.id, d.environment, d.ref]) : list.json);
    const first = Array.isArray(list.json) ? list.json.find((d: any) => d.environment === "production" && d.sha === main && d.ref === main) : undefined;
    const st = first === undefined ? undefined : await api("GET", `${R}/deployments/${first.id}/statuses`);
    check("the first production deployment's newest status is inactive, after the second's success", st?.json?.[0]?.state === "inactive", st?.json?.map?.((s: any) => s.state));
    const envs = await api("GET", `${R}/environments`);
    check("REST lists three environments", envs.json?.total_count === 3, envs.json?.environments?.map((e: any) => e.name));
  });

  await part("the Deployments page", async () => {
    const r = await page.goto(`${B}/${own}/deployments`);
    check("/deployments opens", r?.status() === 200, r?.status());
    const text = await says();
    check("it counts three environments", /3 environments/.test(text), text.slice(0, 200));
    check("its first line says staging failed", /staging failed/.test(text), text.slice(0, 200));
    const rowOf = async (env: string): Promise<string> => (await page.locator("tbody tr").filter({ has: page.locator(`th:text-is("${env}")`) }).first().innerText().catch(() => "")).replace(/\s+/g, " ");
    const prod = await rowOf("production"), stag = await rowOf("staging"), qa = await rowOf("qa");
    console.log("  .. production:", prod, "\n  .. staging:", stag, "\n  .. qa:", qa);
    check("production shows its newest: Serving build 2, on main", /Serving build 2/.test(prod) && /main/.test(prod), prod);
    check("production offers View deployment, to where it's served", (await page.locator(`a[href="${prodUrl(2)}"]`).count()) === 1);
    check("staging shows its newest: Health check failed, on next", /Health check failed/.test(stag) && /next/.test(stag), stag);
    check("qa says No deployments", /No deployments/.test(qa), qa);
    const sha = head.slice(0, 7);
    check("the commit is shown and links to it", (await page.locator(`a[href*="/commit/${head}"]`).count()) > 0 || text.includes(sha), sha);
    await four("deployments");
  });

  await part("an environment's history", async () => {
    await page.getByRole("link", { name: /History of production/ }).first().click();
    await page.waitForLoadState("load");
    check("History opens production's activity log", /activity_log\?environments_filter=production/.test(page.url()), page.url());
    const text = await says();
    // The first one's newest status is the inactive one its successor's success made, whose words may be none.
    const rows = await page.locator("tbody tr").count();
    check("it lists both production deployments, the newest first", rows === 2 && text.indexOf("Serving build 2") >= 0, [rows, text.slice(0, 400)]);
    console.log("  .. the first one's words still shown:", text.includes("Serving build 1"));
    check("and nothing of staging's", !/Health check failed|Rolling out next/.test(text));
    console.log("  .. production's log:", text.slice(0, 500));
    await four("activity-production");
    const r = await page.goto(`${B}/${own}/deployments/activity_log`);
    check("everyone's activity log opens", r?.status() === 200, r?.status());
    const all = await says();
    check("it lists all four deployments, with each newest status's words", ["Serving build 2", "Rolling out next", "Health check failed"].every((s) => all.includes(s)) && (await page.locator("tbody tr").count()) === 4, all.slice(0, 600));
    await four("activity-all");
  });

  await part("signed out", async () => {
    for (const p of ["/deployments", "/deployments/activity_log", "/deployments/activity_log?environments_filter=staging"]) {
      const r = await fetch(`${B}/${own}${p}`);
      const html = await r.text();
      check(`signed out, ${p} opens with what was reported`, r.status === 200 && (/Health check failed/.test(html) || /Serving build/.test(html)), r.status);
    }
    const priv = await api("POST", "/api/v3/user/repos", { name: `deployments-${t}-private`, private: true });
    await api("POST", `/api/v3/repos/${priv.json?.full_name}/deployments`, { ref: "main", environment: "production", auto_merge: false, required_contexts: [] });
    const hidden = await fetch(`${B}/${priv.json?.full_name}/deployments`);
    check("signed out, a private repository's Deployments page is 404", hidden.status === 404, hidden.status);
  });
}
