// Two things on a fresh githost, as a walk for its scripts/look.ts (`node scripts/look.ts --walk <this file>`):
// - githost/githost#285: what was typed into New issue, Open a pull request and their edit forms, and not sent,
//   is there after leaving by a link and coming back; once sent, or canceled, the form starts empty or as stored.
// - A pull request whose base branch was deleted: its Files and Commits tabs, and its merge box.
export default async function walk(w: any): Promise<void> {
  const { base, check, seed, page } = w;
  const wait = (ms: number) => new Promise((r) => setTimeout(r, ms));
  const mara = async (method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    const r = await fetch(base + path, { method, headers: { authorization: `Bearer ${seed.token}`, accept: "application/json", "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const t = await r.text();
    try { return { status: r.status, json: JSON.parse(t) }; } catch { return { status: r.status, json: t }; }
  };
  const R = "mara/kept-words", at = `${base}/${R}`;
  check("made the repository", (await mara("POST", "/api/v3/user/repos", { name: "kept-words", private: false, auto_init: true })).status === 201);
  const put = async (path: string, text: string, branch: string) => (await mara("PUT", `/api/v3/repos/${R}/contents/${path}`, { message: `Add ${path}`, content: Buffer.from(text).toString("base64"), branch })).status;
  const tip = async (b: string) => (await mara("GET", `/api/v3/repos/${R}/git/ref/heads/${b}`)).json?.object?.sha;
  const branch = async (name: string, from: string) => (await mara("POST", `/api/v3/repos/${R}/git/refs`, { ref: `refs/heads/${name}`, sha: await tip(from) })).status;
  check("made the branches", (await branch("topic", "main")) === 201 && (await put("a.md", "One line.\n", "topic")) === 201 && (await branch("release", "main")) === 201 && (await branch("fix", "main")) === 201 && (await put("b.md", "A fix.\n", "fix")) === 201);

  const field = (id: string) => page.locator(`#${id}`);
  const read = async (ids: readonly string[]): Promise<string[]> => { await wait(700); const out: string[] = []; for (const i of ids) out.push(await field(i).inputValue()); return out; };
  /** Left by a link on the page, not by an address typed. */
  const leave = async () => { await Promise.all([page.waitForURL((u: URL) => !/new|compare|edit=/.test(u.pathname + u.search)), page.locator(`a[href="/${R}"]`).first().click()]); };
  /** Types in a form, leaves by a link, and comes back. */
  const stays = async (what: string, url: string, values: Record<string, string>) => {
    const ids = Object.keys(values), want = Object.values(values);
    await page.goto(url);
    for (const [id, v] of Object.entries(values)) await field(id).fill(v);
    await leave();
    const away = page.url().replace(base, "");
    await page.goto(url);
    const got = await read(ids);
    check(`${what}: left for ${away} and back, the words are still there`, JSON.stringify(got) === JSON.stringify(want), got);
    await page.reload();
    check(`${what}: and after a reload`, JSON.stringify(await read(ids)) === JSON.stringify(want));
  };
  const send = async (id: string, want: RegExp) => { await Promise.all([page.waitForURL(want), page.locator("form", { has: field(id) }).locator('button[type="submit"]').first().click()]); await wait(800); };

  // New issue.
  await stays("New issue", `${at}/issues/new`, { title: "A hinge squeaks", body: "Second door\nfrom the left." });
  await w.shot("new-issue-kept", true);
  // The same tab, with another account's session in it and no signing out.
  const agent = Object.keys(seed.agents ?? {})[0];
  if (agent !== undefined) {
    const r = await fetch(`${base}/signin`, { method: "POST", headers: { origin: base }, body: new URLSearchParams({ name: agent, token: seed.agents[agent] }), redirect: "manual" });
    const cookie = /githost_session=([^;]+)/.exec(r.headers.get("set-cookie") ?? "")?.[1];
    if (cookie !== undefined) {
      await w.context.addCookies([{ name: "githost_session", value: cookie, url: base }]);
      await page.goto(`${at}/issues/new`);
      const v = (await field("title").count()) === 1 ? await read(["title", "body"]) : null;
      check("New issue, the next step", v !== null && v.join("") === "", v === null ? "no form" : v.map((x) => x.length));
      await w.context.addCookies([{ name: "githost_session", value: seed.session, url: base }]);
    } else check("New issue, the next step", false, r.status);
  } else check("New issue, the next step", false, "nobody to take it");
  await stays("New issue, typed again", `${at}/issues/new`, { title: "A hinge squeaks", body: "Second door\nfrom the left." });
  await send("title", /\/issues\/\d+/);
  const n = Number(/issues\/(\d+)/.exec(page.url())?.[1]);
  const issue = (await mara("GET", `/api/v3/repos/${R}/issues/${n}`)).json;
  check("New issue: sent, with what was typed", issue.title === "A hinge squeaks" && String(issue.body).replace(/\r/g, "") === "Second door\nfrom the left.", [issue.title, issue.body]);
  await page.goto(`${at}/issues/new`);
  check("New issue: the next form is empty", (await read(["title", "body"])).join("") === "");
  await field("title").fill("Never mind");
  await page.getByRole("link", { name: "Cancel" }).first().click();
  await wait(800);
  await page.goto(`${at}/issues/new`);
  check("New issue: canceled, the next form is empty", (await read(["title", "body"])).join("") === "");

  // An issue's edit form.
  await stays("Edit an issue", `${at}/issues/${n}?edit=1`, { "edit-title": "A hinge squeaks loudly", "edit-body": "Second door from the right." });
  await send("edit-title", /^(?!.*edit=1).*issues\/\d+/);
  const edited = (await mara("GET", `/api/v3/repos/${R}/issues/${n}`)).json;
  check("Edit an issue: saved", edited.title === "A hinge squeaks loudly" && edited.body === "Second door from the right.", [edited.title, edited.body]);
  await page.goto(`${at}/issues/${n}?edit=1`);
  check("Edit an issue: the next edit starts from what's stored", (await read(["edit-title", "edit-body"])).join("|") === "A hinge squeaks loudly|Second door from the right.");

  // Open a pull request, and its edit form.
  const compare = `${at}/compare/main...topic?expand=1`;
  await stays("Open a pull request", compare, { "pr-title": "Add one line", "pr-body": "It was missing." });
  await w.shot("new-pull-kept", true);
  await send("pr-title", /\/pull\/\d+/);
  const p = Number(/pull\/(\d+)/.exec(page.url())?.[1]);
  const pull = (await mara("GET", `/api/v3/repos/${R}/pulls/${p}`)).json;
  check("Open a pull request: sent, with what was typed", pull.title === "Add one line" && pull.body === "It was missing.", [pull.title, pull.body]);
  await stays("Edit a pull request", `${at}/pull/${p}?edit=1`, { "edit-title": "Add the one line", "edit-body": "It was missing, and now isn't." });
  await send("edit-title", /^(?!.*edit=1).*pull\/\d+/);
  const again = (await mara("GET", `/api/v3/repos/${R}/pulls/${p}`)).json;
  check("Edit a pull request: saved", again.title === "Add the one line" && again.body === "It was missing, and now isn't.", [again.title, again.body]);

  // An issue's Development box names who opened the pull request; the Issues tab counts the open issues.
  await mara("PATCH", `/api/v3/repos/${R}/pulls/${p}`, { body: `Fixes #${n}` });
  await wait(2500);
  await page.goto(`${at}/issues/${n}`);
  await wait(1200);
  const dev = String(await page.locator("#side-dev").locator("xpath=..").innerText().catch(() => "")).replace(/\s+/g, " ");
  check("the issue's Development box names the pull request and who opened it", dev.includes("Add the one line") && dev.includes("mara"), dev.slice(0, 300));
  const open = (await mara("GET", `/api/v3/repos/${R}`)).json.open_issues_count;
  const tab = String(await page.locator("nav").getByRole("link", { name: /Issues/ }).first().innerText().catch(() => "")).replace(/\s+/g, " ");
  const issues = (await mara("GET", `/api/v3/repos/${R}/issues?state=open&per_page=100`)).json.filter((x: any) => x.pull_request === undefined).length;
  check("the Issues tab says how many issues are open", tab.includes(String(issues)), { tab, issues, open_issues_count: open });
  await w.shot("development-and-issues-tab", true);
  for (const [width, theme] of [[390, "light"], [1440, "dark"]] as const) {
    await page.setViewportSize({ width, height: width < 600 ? 844 : 900 });
    await page.emulateMedia({ colorScheme: theme });
    await page.reload();
    await wait(1000);
    await w.shot(`development-${width}-${theme}`, true);
  }
  await page.setViewportSize({ width: 1440, height: 900 });
  await page.emulateMedia({ colorScheme: "light" });

  // A pull request whose base branch was deleted.
  const q = (await mara("POST", `/api/v3/repos/${R}/pulls`, { title: "Fix the release", head: "fix", base: "release" })).json.number;
  const gone = await mara("DELETE", `/api/v3/repos/${R}/git/refs/heads/release`);
  check("deleted the base branch", gone.status === 204, gone.status);
  await wait(3000);
  const rest = (await mara("GET", `/api/v3/repos/${R}/pulls/${q}`)).json;
  check("REST: the pull request is still there", rest.number === q, { state: rest.state, mergeable: rest.mergeable, mergeable_state: rest.mergeable_state });
  const words = async (url: string): Promise<string> => { await page.goto(url); await wait(1200); return String(await page.evaluate(() => (document.querySelector("main") ?? document.body).innerText)).replace(/\s+/g, " "); };
  let t = await words(`${at}/pull/${q}/files`);
  check("Files: says the branch was deleted, and shows the change", /release was deleted/.test(t) && t.includes("b.md") && t.includes("A fix."), t.slice(0, 500));
  await w.shot("deleted-base-files", true);
  t = await words(`${at}/pull/${q}/commits`);
  check("Commits: says so, and lists the commit", /release was deleted/.test(t) && t.includes("Add b.md"), t.slice(0, 500));
  await w.shot("deleted-base-commits", true);
  t = await words(`${at}/pull/${q}`);
  check("the merge box offers no merge, and says why", /base branch|release/.test(t), t.slice(-700));
  const merge = page.getByRole("button", { name: /^(Squash and merge|Merge pull request|Merge|Rebase and merge)$/ });
  check("no merge button can be pressed", (await merge.count()) === 0 || !(await merge.first().isEnabled()), await merge.count());
  await w.shot("deleted-base-merge-box", true);
  const no = await mara("PUT", `/api/v3/repos/${R}/pulls/${q}/merge`, {});
  check("REST refuses the merge", no.status === 405, [no.status, no.json?.message]);

  // githost/githost#248, in the same run (readers-review-walk.ts beside this one).
  await (await import(new URL("./readers-review-walk.ts", import.meta.url).href)).default(w);
}
