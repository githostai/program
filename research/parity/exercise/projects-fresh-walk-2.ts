// P25 (Undo after Auto-close when someone changed the issue in between), P19 (an item from another owner's private
// repository) and R16/R18 without issue files (a numbered issue from New issue; its page's comment, edit, close,
// reopen and Convert on a checklist line), on a fresh githost with githost's own made-up team:
// `node scripts/look.ts --walk <this file>` in a githost checkout. It makes everything it uses.
interface Walk { page: any; context: any; base: string; seed: { token: string }; shot: (name: string, full?: boolean) => Promise<void>; check: (what: string, ok: boolean, saw?: unknown) => void }

export default async function walk({ page, base, seed, shot, check }: Walk): Promise<void> {
  page.setDefaultTimeout(45_000);
  const ORG = "harbor", REPO = "harbor/host", tag = String(Date.now() % 100000);
  const saw = (what: string, v: unknown) => console.log(`saw: ${what}: ${typeof v === "string" ? v : JSON.stringify(v)}`);
  const text = async (sel = "main") => (await page.locator(sel).first().innerText()).replace(/\s+/g, " ").trim();
  const api = async (method: string, path: string, body?: unknown, token: string | null = seed.token): Promise<{ status: number; json: any }> => {
    const r = await fetch(base + path, { method, headers: { ...(token ? { authorization: `Bearer ${token}` } : {}), "content-type": "application/json", accept: "application/json" }, body: body === undefined ? undefined : JSON.stringify(body) });
    const t = await r.text(); let json: any = t; try { json = JSON.parse(t); } catch { /* words */ } return { status: r.status, json };
  };
  const gql = async (query: string, variables: Record<string, unknown> = {}): Promise<any> => {
    if (query.startsWith("mutation")) await new Promise((r) => setTimeout(r, 1500));
    const { json } = await api("POST", "/api/graphql", { query, variables });
    if (json.data == null || json.errors) saw("GraphQL errors", JSON.stringify(json.errors ?? json).slice(0, 400));
    return json.data;
  };
  // As a person would: open the fold it's in, then click it, with the browser's own checks.
  const choose = async (input: any) => { if (!(await input.isVisible())) await input.locator("xpath=ancestor::details[not(@open)][1]/summary").click(); await input.check({ timeout: 15000 }); };
  const part = async (name: string, f: () => Promise<void>) => { console.log(`\n== ${name}`); try { await f(); } catch (e) { check(`${name} ran to its end`, false, String(e).slice(0, 300)); } };
  const flash = async () => (await page.locator(".flash").allInnerTexts()).map((x: string) => x.replace(/\s+/g, " ").trim()).join(" | ");
  const ids = await gql(`query($o:String!){organization(login:$o){id} viewer{id login}}`, { o: ORG });

  await part("P25: Undo after Auto-close, when someone changed the issue in between", async () => {
    const p = (await gql(`mutation($o:ID!,$t:String!){createProjectV2(input:{ownerId:$o,title:$t}){projectV2{id number}}}`, { o: ids.organization.id, t: `Undo ${tag}` })).createProjectV2.projectV2;
    const url = `${base}/orgs/${ORG}/projects/${p.number}`;
    await page.goto(`${url}/workflows`);
    const sw = page.locator('input[role="switch"]').filter({ has: page.locator("xpath=.") }).and(page.locator(`[aria-labelledby]`));
    const names = await page.$$eval('input[role="switch"]', (a: any[]) => a.map((x) => [x.getAttribute("aria-labelledby"), document.getElementById(x.getAttribute("aria-labelledby"))?.textContent?.trim(), x.checked]));
    saw("workflows", names); void sw;
    const ac = names.find((n: any) => /Auto-close issue/.test(n[1] ?? ""));
    if (ac && !ac[2]) { await page.locator(`input[role="switch"][aria-labelledby="${ac[0]}"]`).check(); await page.waitForTimeout(2000); saw("after turning Auto-close on", await flash()); }
    check("Auto-close issue is on", ac !== undefined && (ac[2] || (await page.locator(`input[role="switch"][aria-labelledby="${ac[0]}"]`).isChecked())), ac);
    // A board, columns by Status.
    await page.goto(url); await page.locator("text=New view").first().click(); await page.locator('button:has-text("Board"), [role="menuitem"]:has-text("Board"), a:has-text("Board")').first().click(); await page.waitForLoadState("load");
    const board = page.url();
    const cases: Array<[string, (n: number) => Promise<void>, RegExp, string]> = [
      ["renamed", async (n) => { await api("PATCH", `/api/v3/repos/${REPO}/issues/${n}`, { title: `Undo me ${tag} renamed, renamed meanwhile` }); }, /back in .*That reopened the issue/, "open"],
      ["reopened and closed again", async (n) => { await api("PATCH", `/api/v3/repos/${REPO}/issues/${n}`, { state: "open" }); await api("PATCH", `/api/v3/repos/${REPO}/issues/${n}`, { state: "closed" }); }, /still closed: someone has reopened or reclosed it since/, "closed"],
    ];
    for (const [what, between, said, state] of cases) {
      const issue = (await api("POST", `/api/v3/repos/${REPO}/issues`, { title: `Undo me ${tag} ${what}` })).json;
      const item = (await gql(`mutation($p:ID!,$c:ID!){addProjectV2ItemById(input:{projectId:$p,contentId:$c}){item{id}}}`, { p: p.id, c: issue.node_id })).addProjectV2ItemById.item.id;
      await page.goto(board);
      const card = page.locator(`[data-pj-item], .pj-card, article`, { hasText: `Undo me ${tag} ${what}` }).first();
      await card.locator('summary[aria-label^="Move, archive or delete"], button[aria-label^="Move, archive or delete"]').first().click();
      await Promise.all([page.waitForLoadState("load"), card.locator('.pj-move-menu button[name="to"]', { hasText: "Done" }).first().click()]);
      await page.waitForTimeout(3000);
      const moved = await flash(); saw(`${what}: after moving to Done`, moved);
      check(`${what}: moving to Done closed the issue`, /closed the issue/.test(moved) && (await api("GET", `/api/v3/repos/${REPO}/issues/${issue.number}`)).json.state === "closed");
      await between(issue.number);
      await page.locator('form button:has-text("Undo")').first().click(); await page.waitForTimeout(3000);
      const undone = await flash(); saw(`${what}: after Undo`, undone);
      check(`${what}: Undo says what became of the issue`, said.test(undone), undone);
      const now = (await api("GET", `/api/v3/repos/${REPO}/issues/${issue.number}`)).json;
      check(`${what}: the issue is ${state}`, now.state === state, now.state);
      const status = (await gql(`query($i:ID!){node(id:$i){... on ProjectV2Item{fieldValueByName(name:"Status"){... on ProjectV2ItemFieldSingleSelectValue{name}}}}}`, { i: item })).node?.fieldValueByName?.name ?? null;
      check(`${what}: the card went back out of Done`, status !== "Done", status);
      await shot(`undo-${what.split(" ")[0]}`, true);
    }
  });

  await part("P19: an item from another owner's private repository", async () => {
    const repo = (await api("POST", `/api/v3/orgs/${ORG}/repos`, { name: `quiet-${tag}`, private: true, auto_init: true })).json;
    check("a private repository of the organization", repo.private === true, repo.full_name ?? repo);
    const issue = (await api("POST", `/api/v3/repos/${ORG}/quiet-${tag}/issues`, { title: `Private work ${tag}` })).json;
    const p = (await gql(`mutation($o:ID!,$t:String!){createProjectV2(input:{ownerId:$o,title:$t}){projectV2{id number}}}`, { o: ids.viewer.id, t: `Mine ${tag}` })).createProjectV2.projectV2;
    await gql(`mutation($p:ID!,$c:ID!){addProjectV2ItemById(input:{projectId:$p,contentId:$c}){item{id}}}`, { p: p.id, c: issue.node_id });
    const url = `${base}/users/${ids.viewer.login}/projects/${p.number}`;
    await page.goto(url); const mine = await text();
    check("its owner reads the item on her own Project", mine.includes(`Private work ${tag}`), mine.slice(0, 300)); await shot("other-owner-mine");
    await gql(`mutation($p:ID!){updateProjectV2(input:{projectId:$p,public:true}){projectV2{public}}}`, { p: p.id });
    const out = await fetch(url).then((r) => r.text()); const words = out.replace(/<script[\s\S]*?<\/script>|<style[\s\S]*?<\/style>/g, "").replace(/<[^>]+>/g, " ").replace(/\s+/g, " ");
    check("signed out, the public Project hides it", !out.includes(`Private work ${tag}`) && !out.includes(`quiet-${tag}`), (/[^.]{0,80}(hidden|can't read|private)[^.]{0,80}/i.exec(words) ?? [""])[0]);
    saw("signed out says", (/[^.]{0,120}(hidden|can't read|private)[^.]{0,120}/i.exec(words) ?? ["(nothing about it)"])[0]);
  });

  await part("R16 and R18: a numbered issue, and its page, with no issue files", async () => {
    await api("POST", `/api/v3/repos/${REPO}/labels`, { name: `walk-${tag}`, color: "ededed" });
    const ms = (await api("POST", `/api/v3/repos/${REPO}/milestones`, { title: `Walk ${tag}` })).json;
    await page.goto(`${base}/${REPO}/issues/new`);
    await page.fill("#title", `Filed from the page ${tag}`);
    await page.fill("#body", `Two steps:\n\n- [ ] Check the first thing ${tag}\n- [x] Done already`);
    const box = page.locator(`input[name="label"][value="walk-${tag}"]`); (await box.count()) ? await choose(box) : await page.fill("#labels", `walk-${tag}`);
    const mi = page.locator(`input[name="milestone"][value="${ms.number}"]`); (await mi.count()) ? await choose(mi) : await page.fill("#milestone", String(ms.number));
    const pick = page.locator('input[name="assignee"][value="mara"]'); if (await pick.count()) await choose(pick); else if (await page.locator("#assignees_text").count()) await page.fill("#assignees_text", "mara");
    await shot("new-issue");
    await Promise.all([page.waitForNavigation(), page.locator('main form button[type="submit"]', { hasText: /Submit|Create|Open/ }).last().click()]);
    const n = Number(/\/issues\/(\d+)/.exec(page.url())?.[1]);
    check("New issue lands on a numbered issue", Number.isFinite(n), page.url().replace(base, ""));
    const got = (await api("GET", `/api/v3/repos/${REPO}/issues/${n}`)).json;
    check("with its label, milestone and assignee", got.labels?.some((l: any) => l.name === `walk-${tag}`) && got.milestone?.number === ms.number && got.assignees?.some((a: any) => a.login === "mara"), { labels: got.labels?.map((l: any) => l.name), milestone: got.milestone?.title, assignees: got.assignees?.map((a: any) => a.login) });
    const tree = (await api("GET", `/api/v3/repos/${REPO}/git/trees/HEAD?recursive=1`)).json;
    check("no file was committed for it", !(tree.tree ?? []).some((t: any) => /issues\/.*\.md$/.test(t.path) && t.path.includes(String(tag))), (tree.tree ?? []).filter((t: any) => /\/issues\//.test(t.path)).length);
    await page.fill("#comment-body", `A comment ${tag}`); await Promise.all([page.waitForNavigation(), page.locator('button[name="action"][value="comment"]').click()]);
    check("a comment shows", (await text()).includes(`A comment ${tag}`));
    await page.goto(`${base}/${REPO}/issues/${n}?edit=1`); await page.fill("#edit-body", `Two steps, edited:\n\n- [ ] Check the first thing ${tag}\n- [x] Done already`);
    await Promise.all([page.waitForNavigation(), page.locator('main form:has(#edit-body) button[type="submit"]').first().click()]);
    check("the description was edited", (await text()).includes("Two steps, edited"));
    await Promise.all([page.waitForNavigation(), page.locator('button[name="action"][value="close"]').click()]);
    check("Close as completed closes it", (await api("GET", `/api/v3/repos/${REPO}/issues/${n}`)).json.state === "closed");
    await Promise.all([page.waitForNavigation(), page.locator('button[name="action"][value="reopen"]').click()]);
    check("Reopen issue opens it", (await api("GET", `/api/v3/repos/${REPO}/issues/${n}`)).json.state === "open");
    const conv = page.locator('form.convert button').first(); saw("the checklist line offers", await conv.innerText().catch(() => "(nothing)"));
    await conv.focus(); await Promise.all([page.waitForNavigation(), conv.press("Enter")]);
    saw("after converting", await flash());
    const subs = (await api("GET", `/api/v3/repos/${REPO}/issues/${n}/sub_issues`)).json;
    check("the checklist line became an issue of its own", Array.isArray(subs) && subs.some((s: any) => s.title.includes(`Check the first thing ${tag}`)), Array.isArray(subs) ? subs.map((s: any) => s.title) : subs);
    await shot("issue-page", true);
    const old = await fetch(`${base}/${REPO}/issues/issues/anything-${tag}.md`); check("an issue file's old address is not found", old.status === 404, old.status);
  });
}
