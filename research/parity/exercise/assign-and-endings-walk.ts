// What a person and an agent see when an issue is assigned to an agent that isn't running, a goal named by its
// issue's number, and the words for how a session ended. A walk for githost's scripts/look.ts on a fresh githost:
//   node scripts/look.ts --walk <this file>
// mara acts. This script plays the runner on "her computer", so no agent really runs: what an agent does by
// itself (its 👀 is githost's own act, its draft pull request is not) is seen only as far as githost does it.
export default async function walk(w: any): Promise<void> {
  const { base, check, seed, page } = w;
  const short = (x: unknown, n = 400): string => (typeof x === "string" ? x : JSON.stringify(x) ?? "").replace(/\s+/g, " ").slice(0, n);
  const wait = (ms: number) => new Promise((r) => setTimeout(r, ms));
  const call = async (token: string, method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    const r = await fetch(base + path, { method, headers: { authorization: `Bearer ${token}`, accept: "application/json", "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const t = await r.text();
    try { return { status: r.status, json: JSON.parse(t) }; } catch { return { status: r.status, json: t }; }
  };
  const mara = (method: string, path: string, body?: unknown) => call(seed.token, method, path, body);
  const rpc = async (token: string, method: string, params: Record<string, unknown>): Promise<any> => {
    const V = "2026-07-28";
    const r = await fetch(`${base}/mcp`, {
      method: "POST",
      headers: { authorization: `Bearer ${token}`, "content-type": "application/json", accept: "application/json, text/event-stream", "mcp-protocol-version": V, "mcp-method": method, ...(typeof params["name"] === "string" ? { "mcp-name": params["name"] } : {}) },
      body: JSON.stringify({ jsonrpc: "2.0", id: 1, method, params: { ...params, _meta: { "io.modelcontextprotocol/protocolVersion": V, "io.modelcontextprotocol/clientInfo": { name: "walk", version: "0" }, "io.modelcontextprotocol/clientCapabilities": {} } } }),
    });
    const t = await r.text();
    return JSON.parse(t.split("\n").find((l) => l.startsWith("data:"))?.slice(5) ?? t);
  };
  const tool = async (token: string, name: string, args: unknown) => {
    const r = await rpc(token, "tools/call", { name, arguments: args });
    return { error: r.result === undefined || r.result.isError === true, data: r.result?.structuredContent ?? {}, text: r.result?.content?.map((x: any) => x.text).join("\n") ?? short(r) };
  };
  /** The page's own words, and the part of them around `what`. */
  const words = async (): Promise<string> => String(await page.evaluate(() => (document.querySelector("main") ?? document.body).innerText)).replace(/\s+/g, " ");
  const around = (t: string, what: string | RegExp): string => { const i = t.search(what); return i < 0 ? "" : t.slice(Math.max(0, i - 120), i + 200); };

  const made = await mara("POST", "/api/v3/user/repos", { name: "field-notes", private: false, auto_init: true });
  check("made the repository", made.status === 201, made.status);
  const R = "mara/field-notes";
  const comp = (await mara("POST", "/api/v3/user/runners", { name: "maras-laptop", capacity: 3 })).json;
  const run = (method: string, path: string, body?: unknown) => call(comp.token, method, `/api/runner${path}`, body);
  const report = (sessions: unknown[]) => run("POST", "/report", { sessions, folders: [], disk_free: 100_000_000_000, budgets: true });
  await report([]);
  const take = async (): Promise<any> => (await run("POST", "/jobs/take", { wait: 20 })).json?.job ?? null;
  const tokens: Record<string, string> = {};
  for (const name of ["tidier", "resting", "reader"]) {
    const a = await mara("POST", "/api/v3/user/agents", { name });
    tokens[name] = a.json.token?.token ?? a.json.token;
    const c = await mara("PUT", `/api/v3/repos/${R}/collaborators/mara/${name}`, { permission: "push" });
    check(`made mara/${name}, who can write there`, a.status === 201 && c.status < 300, [a.status, c.status]);
  }
  const assign = async (title: string, to: string): Promise<number> => (await mara("POST", `/api/v3/repos/${R}/issues`, { title, body: "Please take this one.", assignees: [`mara/${to}`] })).json.number;

  // 1. An agent that has never started.
  const n = await assign("Tidy the field notes", "tidier");
  const start = await take();
  check("assigning it starts the agent: its computer is given a start", start?.kind === "start", short(start && { kind: start.kind, agent: start.agent }));
  const id = String(start?.session);
  await run("POST", `/jobs/${start?.id}/ack`, { ok: true, native_id: "walk-1" });
  const live = { session: id, agent: "mara/tidier", state: "running", native_id: "walk-1" };
  await report([live]);
  let seen: any[] = [];
  for (let i = 0; i < 20 && seen.length === 0; i++) { await wait(1000); seen = (await mara("GET", `/api/v3/repos/${R}/issues/${n}/reactions`)).json; }
  check("REST: the agent's eyes are on the issue", seen.length === 1 && seen[0].content === "eyes" && seen[0].user.login === "mara/tidier", seen.map((x) => [x.content, x.user.login]));
  await page.goto(`${base}/${R}/issues/${n}`);
  await page.waitForTimeout(1500);
  let t = await words();
  check("the issue's page shows 👀", t.includes("👀"), around(t, "👀"));
  check("and names the agent on it", t.includes("tidier"), around(t, "tidier"));
  await w.shot("issue-taken", true);

  // 2. Its goal, on its page and to itself.
  await page.goto(`${base}/agents/mara/tidier`);
  await page.waitForTimeout(1500);
  t = await words();
  check("the agent's page names its goal by number and title", (t.includes(`${R}#${n}`) || t.includes(`#${n}`)) && t.includes("Tidy the field notes"), around(t, "Tidy the field notes"));
  check("as owner/name#N in full", t.includes(`${R}#${n}`));
  await w.shot("agent-goal", true);
  const me = await tool(tokens["tidier"]!, "whoami", {});
  check("whoami, on the agent's token, names the goal", !me.error && JSON.stringify(me.data).includes("Tidy the field notes"), short(me.data.goal ?? me.data.session ?? me.data, 600));
  const session = (await mara("GET", "/api/v3/users/mara%2Ftidier/sessions")).json.sessions?.[0];
  check("its session says mara started it, by that issue", session?.started_by === "mara" && session?.goal?.number === n, short(session, 500));

  // 3. set_goal by number.
  const listed = (await rpc(seed.token, "tools/list", {})).result?.tools?.find((x: any) => x.name === "set_goal");
  check("set_goal's own words and fields offer no path", listed !== undefined && !/"path"|issue file/.test(JSON.stringify(listed)), short(listed?.inputSchema?.properties?.goal, 700));
  const second = (await mara("POST", `/api/v3/repos/${R}/issues`, { title: "Sort the glossary" })).json.number;
  const set = await tool(seed.token, "set_goal", { agent: "mara/reader", goal: { repo: R, number: second, text: "Sort it by letter." } });
  check("set_goal takes repo, number and text", !set.error, short(set.text, 500));
  const path = await tool(seed.token, "set_goal", { agent: "mara/reader", goal: { repo: R, path: "issues/x.md" } });
  check("and refuses a path", path.error, short(path.text));
  // whoami names a goal in a session a runner started; mara/reader has none, so its page says it.
  await page.goto(`${base}/agents/mara/reader`);
  await page.waitForTimeout(1500);
  t = await words();
  check("closed, the agent's page names the goal's issue", t.includes(`${R}#${second}`), around(t, "Sort it by letter."));
  await page.locator("details summary", { hasText: "Sort it by letter." }).first().click().catch(() => undefined);
  await page.waitForTimeout(500);
  t = await words();
  await w.shot("goal-by-number-open", true);
  check("opened, the agent's page names the goal set by number, in its words", t.includes(`${R}#${second}`) && t.includes("Sort it by letter."), around(t, "Sort it by letter.") || around(t, `${R}#${second}`) || t.slice(0, 400));

  // 4. A suspended one stays so, and the assigner is told why.
  const sus = await mara("PUT", "/api/v3/users/mara%2Fresting/suspended", { reason: "enough for today" });
  const held = await assign("Caption the pictures", "resting");
  let told: any;
  for (let i = 0; i < 30 && told === undefined; i++) { await wait(1000); told = (await mara("GET", "/api/v3/user/notices?all=true")).json.find?.((x: any) => x.subject.title.includes(`#${held}`)); }
  check("suspended: a notice says it wasn't started", sus.status < 300 && /wasn.t started/.test(told?.subject.title ?? ""), told?.subject?.title);
  await page.goto(`${base}/notifications`);
  await page.waitForTimeout(1500);
  t = await words();
  check("the Notifications page says so, and why", /wasn.t started/.test(t) && /suspended|stopped by/.test(t), around(t, /wasn.t started/));
  await w.shot("suspended-notice", true);
  await page.goto(`${base}/${R}/issues/${held}`);
  await page.waitForTimeout(1000);
  t = await words();
  check("its issue shows no 👀", !t.includes("👀"));
  await w.shot("suspended-issue", true);

  // 5. How a session ended, in words.
  const ending = async (what: string, want: RegExp, shot: string) => {
    for (const [where, at] of [["the agent's page", "/agents/mara/tidier"], ["the session's page", `/agents/mara/tidier/sessions/${current}`]] as const) {
      await page.goto(base + at);
      await page.waitForTimeout(1500);
      const x = await words();
      check(`${what}: ${where} says it`, want.test(x), around(x, want) || short(x, 500));
      await w.shot(`${shot}-${where.includes("session") ? "session" : "agent"}`, true);
    }
    const a = await tool(seed.token, "agent", { agent: "mara/tidier" });
    check(`${what}: MCP's agent says it`, want.test(JSON.stringify(a.data)), short(a.data.sessions?.[0], 700));
  };
  let current = id;
  await report([{ ...live, state: "ended", why: "ended on its machine" }]);
  await wait(2000);
  await ending("closed there", /closed on its computer/i, "closed");
  const noticed = (await mara("GET", "/api/v3/user/notices?all=true")).json;
  check("closed there: mara is sent no notice that it stopped unasked", Array.isArray(noticed) && !noticed.some((x: any) => /tidier/.test(x.subject.title) && /without being asked/.test(x.subject.title)), Array.isArray(noticed) ? noticed.map((x: any) => x.subject.title).filter((x: string) => /tidier/.test(x)) : noticed);
  await report([]);

  const third = await assign("Number the pages", "tidier");
  const again = await take();
  check("assigned again after that, it starts again", again?.kind === "start" || again?.kind === "resume", short({ kind: again?.kind, issue: third }));
  current = String(again?.session);
  await run("POST", `/jobs/${again?.id}/ack`, { ok: true, native_id: "walk-2" });
  await report([{ session: current, agent: "mara/tidier", state: "running", native_id: "walk-2" }]);
  await mara("POST", `/api/v3/users/mara%2Ftidier/sessions/${current}/cancel`);
  const stop = await take();
  await run("POST", `/jobs/${stop?.id}/ack`, { ok: false, error: "couldn't confirm the stop" });
  await wait(2000);
  await ending("a stop its computer didn't confirm", /ended by mara; its computer didn.t confirm it/i, "unconfirmed");
}
