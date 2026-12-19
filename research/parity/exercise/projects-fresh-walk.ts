// P15 (Reviewers and Linked pull requests through GraphQL and MCP), P26 (the burn-up) and P27 (a Project from a
// template) on a fresh githost with githost's own made-up team: `node scripts/look.ts --walk <this file>` in a githost
// checkout. It makes everything it uses. A check says what should hold; a line starting "saw:" is what was there.
interface Walk { page: any; context: any; base: string; seed: { token: string; pulls: Record<string, number> }; shot: (name: string, full?: boolean) => Promise<void>; check: (what: string, ok: boolean, saw?: unknown) => void }

export default async function walk({ page, base, seed, shot, check }: Walk): Promise<void> {
  page.setDefaultTimeout(45_000);
  const OWNER = "harbor", REPO = "harbor/host", tag = String(Date.now() % 100000);
  const saw = (what: string, v: unknown) => console.log(`saw: ${what}: ${typeof v === "string" ? v : JSON.stringify(v)}`);
  const text = async (sel = "main") => (await page.locator(sel).first().innerText()).replace(/\s+/g, " ").trim();
  const api = async (method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    const r = await fetch(base + path, { method, headers: { authorization: `Bearer ${seed.token}`, "content-type": "application/json", accept: "application/json" }, body: body === undefined ? undefined : JSON.stringify(body) });
    const t = await r.text(); let json: any = t; try { json = JSON.parse(t); } catch { /* words */ } return { status: r.status, json };
  };
  const gql = async (query: string, variables: Record<string, unknown> = {}): Promise<any> => {
    if (query.startsWith("mutation")) await new Promise((r) => setTimeout(r, 1500)); // The secondary limit on changes.
    const { json } = await api("POST", "/api/graphql", { query, variables });
    if (json.data == null || json.errors) saw("GraphQL errors", JSON.stringify(json.errors ?? json).slice(0, 400));
    return json.data;
  };
  let sid: string | null = null, id = 0;
  const rpc = async (method: string, params: unknown, notice = false): Promise<any> => {
    const r = await fetch(`${base}/mcp`, { method: "POST", headers: { authorization: `Bearer ${seed.token}`, "content-type": "application/json", accept: "application/json, text/event-stream", ...(sid ? { "mcp-session-id": sid } : {}) }, body: JSON.stringify({ jsonrpc: "2.0", method, params, ...(notice ? {} : { id: ++id }) }) });
    sid = r.headers.get("mcp-session-id") ?? sid; const t = await r.text(); const line = t.split("\n").find((l) => l.startsWith("data:"));
    try { return JSON.parse(line ? line.slice(5) : t); } catch { return undefined; }
  };
  const part = async (name: string, f: () => Promise<void>) => { console.log(`\n== ${name}`); try { await f(); } catch (e) { check(`${name} ran to its end`, false, String(e).slice(0, 300)); } };

  const org = (await gql(`query($o:String!){organization(login:$o){id}}`, { o: OWNER })).organization.id as string;
  const issue = async (title: string) => (await api("POST", `/api/v3/repos/${REPO}/issues`, { title })).json as { number: number; node_id: string };
  const project = async (title: string) => (await gql(`mutation($o:ID!,$t:String!){createProjectV2(input:{ownerId:$o,title:$t}){projectV2{id number}}}`, { o: org, t: title })).createProjectV2.projectV2 as { id: string; number: number };
  const add = async (p: string, c: string) => (await gql(`mutation($p:ID!,$c:ID!){addProjectV2ItemById(input:{projectId:$p,contentId:$c}){item{id}}}`, { p, c }))?.addProjectV2ItemById.item.id as string;
  const work = await project(`Harbor work ${tag}`), linked = await issue(`Fixed by a pull request ${tag}`), done = await issue(`Finished ${tag}`), dropped = await issue(`Dropped ${tag}`), open = await issue(`Open ${tag}`);
  const pr = (await api("GET", `/api/v3/repos/${REPO}/pulls/${seed.pulls.listing}`)).json;
  const url = `${base}/orgs/${OWNER}/projects/${work.number}`;

  await part("P15: Reviewers and Linked pull requests through GraphQL and MCP", async () => {
    const told = await api("PATCH", `/api/v3/repos/${REPO}/pulls/${pr.number}`, { body: `${pr.body ?? ""}\n\nCloses #${linked.number}` });
    check("a pull request says it closes the issue", told.status === 200, told.status);
    const asked = ((await api("GET", `/api/v3/repos/${REPO}/pulls/${pr.number}/requested_reviewers`)).json.users as any[])?.map((u) => u.login);
    saw("people asked to review", asked);
    for (const c of [pr.node_id, linked.node_id, done.node_id, dropped.node_id, open.node_id]) await add(work.id, c);
    await page.waitForTimeout(3000);
    const g = await gql(`query($p:ID!){node(id:$p){... on ProjectV2{items(first:20){nodes{content{... on PullRequest{number} ... on Issue{number}} fieldValues(first:30){nodes{__typename
      ... on ProjectV2ItemFieldReviewerValue{field{... on ProjectV2FieldCommon{name}} reviewers(first:10){nodes{__typename ... on User{login}}}}
      ... on ProjectV2ItemFieldPullRequestValue{field{... on ProjectV2FieldCommon{name}} pullRequests(first:10){nodes{number state}}}}}}}}}}`, { p: work.id });
    const of = (n: number, type: string) => g?.node.items.nodes.find((x: any) => x.content?.number === n)?.fieldValues.nodes.find((v: any) => v.__typename === type);
    const r = of(pr.number, "ProjectV2ItemFieldReviewerValue"), l = of(linked.number, "ProjectV2ItemFieldPullRequestValue");
    check("GraphQL gives the pull request's Reviewers", asked?.length > 0 && asked.every((a) => r?.reviewers.nodes.some((x: any) => x.login === a)), r);
    check("GraphQL gives the issue's Linked pull requests", l?.pullRequests.nodes.some((x: any) => x.number === pr.number) === true, l);
    await rpc("initialize", { protocolVersion: "2025-06-18", capabilities: {}, clientInfo: { name: "walk", version: "0" } }); await rpc("notifications/initialized", {}, true);
    const m = (await rpc("tools/call", { name: "project_view", arguments: { owner: OWNER, number: work.number } }))?.result, said = JSON.parse(m?.content?.find((c: any) => c.type === "text")?.text ?? "{}"), items = (m?.structuredContent ?? said).items as any[];
    const mine = (n: number) => items?.find((x) => x.number === n || JSON.stringify(x).includes(`#${n}"`) || x.content?.number === n)?.values;
    check("MCP gives the pull request's Reviewers", asked?.every((a) => JSON.stringify(mine(pr.number)?.Reviewers ?? "").includes(`"${a}"`)) === true, mine(pr.number));
    check("MCP gives the issue's Linked pull requests", (mine(linked.number)?.["Linked pull requests"] as any[])?.some((x) => x.number === pr.number) === true, mine(linked.number));
  });

  await part("P26: the burn-up", async () => {
    await api("PATCH", `/api/v3/repos/${REPO}/issues/${done.number}`, { state: "closed", state_reason: "completed" });
    await api("PATCH", `/api/v3/repos/${REPO}/issues/${dropped.number}`, { state: "closed", state_reason: "not_planned" });
    await page.goto(url); await page.locator('button[aria-label="Project options"]').first().click();
    await Promise.all([page.waitForNavigation(), page.locator('a:visible', { hasText: "Insights" }).first().click()]);
    check("Insights opens on the burn-up", (await text("#bu-title")) === "Burn up", page.url().replace(base, ""));
    for (let i = 0; i < 12 && (await page.locator("[data-pjb-reading]").count()) > 0; i++) await page.waitForTimeout(10_000);
    check("the Project's history was read within two minutes", (await page.locator("[data-pjb-reading]").count()) === 0);
    // A close reaches the Project a moment later, so the counts are given a minute.
    const row = async () => { const d = page.locator("details.pjb-table"); if ((await d.count()) === 0) return []; await d.evaluate((e: any) => { e.open = true; }); return (await page.locator("details.pjb-table tbody tr").first().locator("td").allInnerTexts()).map((x: string) => Number(x.replace(/\D/g, ""))); };
    let now: number[] = []; for (let i = 0; i < 7; i++) { now = await row(); if (now[1] === 1 && now[2] === 1) break; await page.waitForTimeout(10_000); await page.reload(); }
    check("today counts 3 open, 1 completed, 1 not planned, 5 in all", JSON.stringify(now) === "[3,1,1,0,5]", now);
    saw("the page", (await text(".pjb-main")).slice(0, 900));
    await shot("burnup", true);
    await page.selectOption("#pjb-range", { index: 1 }); await page.fill("#pjb-filter", "is:pr"); await Promise.all([page.waitForNavigation(), page.locator(".pjb-apply button").click()]);
    now = await row(); check("with is:pr it counts only the pull request", now.at(-1) === 1, now); saw("the address keeps both", page.url().replace(base, ""));
    await page.setViewportSize({ width: 390, height: 844 }); await page.goto(`${url}/insights`); await shot("burnup-390", true);
    check("the burn-up fits a phone", (await page.evaluate("document.documentElement.scrollWidth - innerWidth")) <= 0); await page.setViewportSize({ width: 1440, height: 900 });
  });

  await part("P27: a Project from a template", async () => {
    const t = await project(`Release plan ${tag}`), title = `From the plan ${tag}`;
    await gql(`mutation($p:ID!){createProjectV2Field(input:{projectId:$p,name:"Effort",dataType:NUMBER}){clientMutationId}}`, { p: t.id });
    for (const d of ["Write the notes", "Tell everyone"]) await gql(`mutation($p:ID!,$t:String!){addProjectV2DraftIssue(input:{projectId:$p,title:$t}){projectItem{id}}}`, { p: t.id, t: d });
    await page.goto(`${base}/orgs/${OWNER}/projects/${t.number}/settings`);
    await Promise.all([page.waitForNavigation(), page.locator("button", { hasText: "Make a template" }).click()]);
    saw("settings after Make a template", (await text()).match(/Done\..{0,160}/)?.[0] ?? "(no message)");
    check("settings say it's a template, with a way to stop", (await page.locator("text=This Project is a template").count()) === 1 && (await page.locator("button", { hasText: "Stop using as a template" }).count()) === 1);
    await shot("template-settings", true);
    const isT = async (p: string) => (await gql(`query($p:ID!){node(id:$p){... on ProjectV2{template}}}`, { p })).node.template;
    check("GraphQL says it's a template", (await isT(t.id)) === true);
    const list = `${base}/orgs/${OWNER}/projects`; let words = "";
    for (let i = 0; i < 6; i++) { await page.goto(`${list}?query=is%3Atemplate`); words = await text(); if (words.includes(`Release plan ${tag}`)) break; await page.waitForTimeout(5000); }
    check("is:template lists it and not the others", words.includes(`Release plan ${tag}`) && !words.includes(`Harbor work ${tag}`)); check("it's labeled Template", /Template/.test(words)); await shot("template-list");
    await page.goto(list); await page.locator("button", { hasText: "New project" }).first().click();
    saw("Start from offers", await page.locator("#np-template option").allInnerTexts()); await page.selectOption("#np-template", { label: `Release plan ${tag}` }); await page.fill("#np-title", title); await shot("new-from-template");
    await Promise.all([page.waitForNavigation(), page.locator(".np-form button[type=submit]").click()]);
    const at = Number(/projects\/(\d+)/.exec(page.url())?.[1]); check("Create project lands on the new one", Number.isFinite(at) && at !== t.number, page.url().replace(base, ""));
    const n = (await gql(`query($o:String!,$n:Int!){organization(login:$o){projectV2(number:$n){id title template fields(first:30){nodes{... on ProjectV2FieldCommon{name}}} items(first:10){nodes{type content{... on DraftIssue{title}}}}}}}`, { o: OWNER, n: at })).organization.projectV2;
    check("it has its own name, the template's field and both drafts, and isn't a template", n.title === title && n.template === false && n.fields.nodes.some((f: any) => f.name === "Effort") && n.items.nodes.length === 2, { title: n.title, template: n.template, items: n.items.nodes.map((i: any) => i.content?.title) });
    await shot("made-from-template");
    await page.goto(`${base}/orgs/${OWNER}/projects/${t.number}/settings`); await Promise.all([page.waitForNavigation(), page.locator("button", { hasText: "Stop using as a template" }).click()]);
    check("Stop using as a template takes", (await isT(t.id)) === false);
    let offered: string[] = []; for (let i = 0; i < 6; i++) { await page.goto(list); offered = await page.locator("#np-template option").allTextContents(); if (!offered.some((o) => o.includes(`Release plan ${tag}`))) break; await page.waitForTimeout(5000); }
    check("New project no longer offers it", !offered.some((o) => o.includes(`Release plan ${tag}`)), offered);
  });
}
