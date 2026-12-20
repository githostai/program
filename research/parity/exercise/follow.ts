// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/follow.ts. Used in run 50571711816, at main c49b6f14e.
// A parity check by use, not for main: four fixes on main and not yet read on a running githost.
//   1. A fork's pull request names the fork's owner, `ines:topic`, on its conversation, commits and files
//      tabs, signed in and signed out (repo-pages, c1f54d111).
//   2. In split view an old line's comment sits under the left column, a new line's under the right
//      (reach-review, dbd2e316a15).
//   3. A REST merge past a rule says "bypassing the rule on `main`" (wiki-pages, b311a6d6385).
//   4. A sub-issue in another repository, added then removed: the far end's timeline names who did each
//      (graphql-gh, 39eceabe74f).
// Only on repositories it makes. For scripts/look.ts, on githost main c49b6f14e or later.
import { signInByLink } from "../../tests/signin/claim.ts";
import type { Walk } from "../look.ts";

export default async function walk(w: Walk): Promise<void> {
  const { page, base: B, check, shot, seed } = w;
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  page.setDefaultTimeout(30_000);
  const api = async (method: string, path: string, body?: unknown, token = seed.token): Promise<{ status: number; json: any }> => {
    if (method !== "GET") await pause(800);
    const r = await fetch(B + path, { method, headers: { authorization: `Bearer ${token}`, "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const text = await r.text();
    try { return { status: r.status, json: JSON.parse(text) }; } catch { return { status: r.status, json: text.slice(0, 200) }; }
  };
  const part = async (name: string, f: () => Promise<void>): Promise<void> => {
    console.log(`\n## ${name}`);
    try { await f(); } catch (e) { check(`${name}: ran to its end`, false, String(e).slice(0, 300)); await shot(`stopped-${name.replace(/\W+/g, "-")}`).catch(() => undefined); }
  };
  const b64 = (s: string): string => Buffer.from(s).toString("base64");
  const flat = (s: string): string => s.replace(/\s+/g, " ");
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
  /** A public repository with story.md and a pull request from `side` changing its fourth line. */
  const repo = async (name: string): Promise<{ own: string; R: string; n: number }> => {
    const made = await api("POST", "/api/v3/user/repos", { name, auto_init: true, private: false });
    const own = String(made.json.full_name), R = `/api/v3/repos/${own}`;
    await api("PUT", `${R}/contents/story.md`, { message: "A story", content: b64(["# A story", "", "The first line.", "The second line.", "The third line.", ""].join("\n")) });
    const head = (await api("GET", `${R}/git/ref/heads/main`)).json.object.sha;
    await api("POST", `${R}/git/refs`, { ref: "refs/heads/side", sha: head });
    const now = await api("GET", `${R}/contents/story.md?ref=side`);
    await api("PUT", `${R}/contents/story.md`, { message: "A change", sha: now.json?.sha, branch: "side", content: b64(["# A story", "", "The first line.", "The second line, changed.", "The third line.", ""].join("\n")) });
    const p = await api("POST", `${R}/pulls`, { title: "A change", head: "side", base: "main" });
    return { own, R, n: Number(p.json?.number) };
  };

  await part("a fork's pull request names the fork's owner", async () => {
    await api("POST", "/api/principals", { name: "ines", kind: "user", token: false });
    const link = await api("POST", "/api/admin/signin/links", { login: "ines" }, seed.session);
    const ines = await signInByLink(B, String(link.json?.url), "ines", "ines");
    const name = `fork-head-${t}`, P = `/api/v3/repos/mara/${name}`;
    await api("POST", "/api/v3/user/repos", { name, auto_init: true, private: false });
    const f = await api("POST", `${P}/forks`, {}, ines.token);
    const fork = String(f.json?.full_name ?? `ines/${name}`), F = `/api/v3/repos/${fork}`;
    for (let i = 0; i < 20 && (await api("GET", F, undefined, ines.token)).status !== 200; i++) await pause(500);
    const tip = (await api("GET", `${F}/git/ref/heads/main`, undefined, ines.token)).json?.object?.sha;
    await api("POST", `${F}/git/refs`, { ref: "refs/heads/topic", sha: tip }, ines.token);
    await api("PUT", `${F}/contents/from-the-fork.md`, { message: "From the fork", content: b64("Written in ines's fork.\n"), branch: "topic" }, ines.token);
    const p = await api("POST", `${P}/pulls`, { title: "From ines's fork", head: "ines:topic", base: "main" }, ines.token);
    check("ines opened a pull request from her fork", p.status === 201, [p.status, p.json?.head?.label]);
    const n = p.json?.number;
    for (const tab of ["", "/commits", "/files"]) {
      await page.goto(`${B}/mara/${name}/pull/${n}${tab}`);
      const head = flat(await page.locator("main").innerText()).slice(0, 300);
      check(`signed in, ${tab || "conversation"}: the header names ines:topic`, /ines:topic/.test(head), head);
      const out = await (await fetch(`${B}/mara/${name}/pull/${n}${tab}`)).text();
      check(`signed out, ${tab || "conversation"}: the header names ines:topic`, /ines:<\/?[^>]*>?\s*topic|ines:topic/.test(out.replace(/<!--.*?-->/g, "")), (out.match(/wants to merge[\s\S]{0,300}/)?.[0] ?? "").replace(/<[^>]+>/g, "").replace(/\s+/g, " ").slice(0, 200));
    }
    await page.goto(`${B}/mara/${name}/pull/${n}`);
    await four("fork-head");
  });

  await part("split view: each comment under its own side", async () => {
    const { own, R, n } = await repo(`sides-${t}`);
    const files = `${B}/${own}/pull/${n}/files?diff=split`;
    for (const [side, words] of [["new", `New side ${t}`], ["old", `Old side ${t}`]] as const) {
      await page.goto(files);
      await page.getByRole("link", { name: `Comment on ${side} line 4 of story.md` }).first().click();
      const box = page.locator("form.line-form textarea[name=body]");
      await box.waitFor();
      await box.fill(words);
      await Promise.all([page.waitForLoadState("load"), page.getByRole("button", { name: "Add single comment" }).click()]);
      await pause(1200);
    }
    const c = (await api("GET", `${R}/pulls/${n}/comments`)).json;
    console.log("review comments:", JSON.stringify(Array.isArray(c) ? c.map((x: any) => [x.side, x.line, x.body]) : c));
    await page.goto(files);
    const left = flat(await page.locator("tr.note.sides td.l").allInnerTexts().then((a) => a.join(" ")));
    const right = flat(await page.locator("tr.note.sides td.r").allInnerTexts().then((a) => a.join(" ")));
    check("the old line's comment is under the left column", left.includes(`Old side ${t}`) && !left.includes(`New side ${t}`), left.slice(0, 200));
    check("the new line's comment is under the right column", right.includes(`New side ${t}`) && !right.includes(`Old side ${t}`), right.slice(0, 200));
    const lb = await page.locator("tr.note.sides td.l").first().boundingBox();
    const rb = await page.locator("tr.note.sides td.r").first().boundingBox();
    check("at 1440 they're side by side", lb !== null && rb !== null && lb.x < rb.x && Math.abs(lb.y - rb.y) < 5, [lb, rb]);
    await four("split-sides");
  });

  await part("a REST merge past a rule names the branch", async () => {
    const { R, n } = await repo(`bypass-words-${t}`);
    await api("PUT", `${R}/branches/main/protection`, { required_status_checks: null, enforce_admins: false, required_pull_request_reviews: { required_approving_review_count: 1 }, restrictions: null });
    await pause(2500);
    const a = await api("PUT", `${R}/pulls/${n}/merge`, { merge_method: "merge" });
    console.log("REST merge answer:", JSON.stringify(a.json).slice(0, 400));
    check("200, and the message says bypassing the rule on `main`", a.status === 200 && /bypassing the rule on `main`: approval required/.test(String(a.json?.message)), [a.status, a.json?.message]);
  });

  await part("a sub-issue in another repository: the far end names who", async () => {
    const A = `/api/v3/repos/mara/parent-${t}`, C = `/api/v3/repos/mara/child-${t}`;
    await api("POST", "/api/v3/user/repos", { name: `parent-${t}`, auto_init: true, private: false });
    await api("POST", "/api/v3/user/repos", { name: `child-${t}`, auto_init: true, private: false });
    const parent = await api("POST", `${A}/issues`, { title: "The parent" });
    const child = await api("POST", `${C}/issues`, { title: "The child, elsewhere" });
    const add = await api("POST", `${A}/issues/${parent.json?.number}/sub_issues`, { sub_issue_id: child.json?.id });
    check("added as a sub-issue across repositories", add.status === 201 || add.status === 200, [add.status, add.json?.message]);
    await pause(1500);
    const rm = await api("DELETE", `${A}/issues/${parent.json?.number}/sub_issue`, { sub_issue_id: child.json?.id });
    check("removed again", rm.status === 200 || rm.status === 204, [rm.status, rm.json?.message]);
    await pause(3000);
    const tl = (await api("GET", `${C}/issues/${child.json?.number}/timeline?per_page=100`)).json;
    const evs = Array.isArray(tl) ? tl.filter((e: any) => /parent_issue/.test(String(e.event))).map((e: any) => [e.event, e.actor?.login ?? null]) : tl;
    console.log("the child's parent events:", JSON.stringify(evs));
    check("the child's timeline names mara for parent_issue_added", Array.isArray(evs) && evs.some((e: any) => e[0] === "parent_issue_added" && e[1] === "mara"), evs);
    check("the child's timeline names mara for parent_issue_removed", Array.isArray(evs) && evs.some((e: any) => e[0] === "parent_issue_removed" && e[1] === "mara"), evs);
    const ptl = (await api("GET", `${A}/issues/${parent.json?.number}/timeline?per_page=100`)).json;
    const pev = Array.isArray(ptl) ? ptl.filter((e: any) => /sub_issue/.test(String(e.event))).map((e: any) => [e.event, e.actor?.login ?? null]) : ptl;
    console.log("the parent's sub-issue events:", JSON.stringify(pev));
    check("the parent's timeline names mara for both", Array.isArray(pev) && pev.length >= 2 && pev.every((e: any) => e[1] === "mara"), pev);
  });
}
