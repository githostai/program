// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/merge-box.ts. Used in run 50562208335, at main 2bbd1dd161.
// A parity check by use, not for main: three things on a pull request and its rule, as mara on repositories it makes.
//   1. The merge box's bypass words: main's rule wants an approval and doesn't include administrators, so mara
//      may merge past it. The box should name what she'd skip; merged from the page, the box and the timeline
//      say what was bypassed; merged over REST, the answer's message and `bypass` say it too.
//   2. block_creations: a ruleset's `creation` rule on `release/*`, and a protection rule's `block_creations`,
//      refuse creating a matching branch over REST and by git push, with words that say why; another name is fine.
//   3. The split view on a pull request's files: the Split control, old beside new, at 1440 and 390, light and dark.
// For scripts/look.ts, on githost main 28f7da22618 or later.
import { execFileSync } from "node:child_process";
import { mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import type { Walk } from "../look.ts";

export default async function walk(w: Walk): Promise<void> {
  const { page, base: B, check, shot } = w;
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  page.setDefaultTimeout(30_000);
  // What the server answers is printed as it came, so it stays unknown-shaped here.
  const api = async (method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    if (method !== "GET") await pause(900);
    const r = await fetch(B + path, { method, headers: { authorization: `Bearer ${w.seed.token}`, "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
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
  /** A repository with pull requests from `side-<i>`, each changing its own file. */
  const repo = async (name: string, pulls: number): Promise<{ own: string; R: string; ns: number[] }> => {
    const made = await api("POST", "/api/v3/user/repos", { name, auto_init: true, private: false });
    const own = String(made.json.full_name), R = `/api/v3/repos/${own}`;
    await api("PUT", `${R}/contents/story.md`, { message: "A story", content: b64(["# A story", "", "The first line.", "The second line.", "The third line.", ""].join("\n")) });
    const head = (await api("GET", `${R}/git/ref/heads/main`)).json.object.sha;
    const ns: number[] = [];
    for (let i = 1; i <= pulls; i++) {
      await api("POST", `${R}/git/refs`, { ref: `refs/heads/side-${i}`, sha: head });
      const now = await api("GET", `${R}/contents/story.md?ref=side-${i}`);
      await api("PUT", `${R}/contents/story.md`, { message: `Change ${i}`, sha: now.json?.sha, branch: `side-${i}`, content: b64(["# A story", "", "The first line.", `The second line, changed on side ${i}.`, "The third line.", "A new last line.", ""].join("\n")) });
      const p = await api("POST", `${R}/pulls`, { title: `Side change ${i}`, head: `side-${i}`, base: "main" });
      ns.push(Number(p.json?.number));
    }
    return { own, R, ns };
  };

  await part("the merge box's bypass words", async () => {
    const { own, R, ns } = await repo(`bypass-words-${t}`, 2);
    const [byPage, byRest] = ns;
    const set = await api("PUT", `${R}/branches/main/protection`, { required_status_checks: null, enforce_admins: false, required_pull_request_reviews: { required_approving_review_count: 1 }, restrictions: null });
    check("main's rule wants an approval and leaves administrators out", set.status === 200, set.status);
    await pause(3000);
    const rest = (await api("GET", `${R}/pulls/${byPage}`)).json;
    console.log("REST before:", rest.mergeable_state, JSON.stringify(rest.merge_bypass ?? null).slice(0, 300));
    await page.goto(`${B}/${own}/pull/${byPage}`);
    await page.locator("#merge").waitFor();
    const said = flat(await page.locator("#merge").innerText());
    console.log("merge box:", said.slice(0, 900));
    const offer = flat(await page.locator(".mb-bypass").innerText().catch(() => ""));
    console.log("the bypass offer:", offer);
    check("the box offers to merge without meeting the rule on main", /Merge without meeting the rule on main/.test(offer), offer.slice(0, 200));
    check("it says what it skips, naming the approval", /It skips what isn't met: .*(approv|review)/i.test(offer), offer.match(/It skips[^.]*\./)?.[0] ?? offer);
    check("it says who will be told", /This pull request, Activity and the audit log will say you bypassed it\./.test(offer), offer.slice(-160));
    await page.locator('input[name="bypass"]').check();
    await four("bypass-offer");
    await page.getByRole("button", { name: "Bypass the rule and merge" }).click();
    await page.waitForLoadState("load");
    await pause(2000);
    const done = (await api("GET", `${R}/pulls/${byPage}`)).json;
    check("ticked, it merges", done.merged === true, [done.state, done.merged]);
    await page.goto(`${B}/${own}/pull/${byPage}`);
    const merged = flat(await page.locator(".mb-merged").innerText().catch(() => ""));
    console.log("merged box:", merged);
    check("the merged box says it bypassed the rule on main, and what", /bypassing the rule on main: .*(approv|review)/i.test(merged), merged);
    const tl = flat(await page.locator("main").innerText());
    const line = tl.match(/[^.]{0,80}bypassing the rule[^.]{0,160}/g) ?? [];
    console.log("the page's bypass lines:", JSON.stringify(line));
    await four("bypass-merged");
    const ev = (await api("GET", `${R}/issues/${byPage}/events`)).json;
    const m = Array.isArray(ev) ? ev.find((e: any) => e.event === "merged") : undefined;
    check("the merged event carries what was skipped", Array.isArray(m?.bypass?.skipped) && m.bypass.skipped.length > 0, m?.bypass ?? ev);

    // Over REST: the answer itself says what was bypassed.
    await pause(2000);
    const a = await api("PUT", `${R}/pulls/${byRest}/merge`, { merge_method: "merge" });
    console.log("REST merge answer:", JSON.stringify(a.json).slice(0, 500));
    check("the REST merge is 200", a.status === 200, [a.status, a.json?.message]);
    check("its message says it bypassed the rule on main, and what", /Pull Request successfully merged, bypassing the rule on `main`: .*(approv|review)/i.test(String(a.json?.message)), a.json?.message);
    check("its `bypass` names what was skipped", Array.isArray(a.json?.bypass?.skipped) && a.json.bypass.skipped.length > 0, a.json?.bypass);
    // Met, it says nothing was bypassed.
    const off = await api("DELETE", `${R}/branches/main/protection`);
    check("the rule taken away", off.status === 204, off.status);
    const { R: R2, ns: [plain] } = await repo(`no-rule-${t}`, 1);
    await pause(2000);
    const p = await api("PUT", `${R2}/pulls/${plain}/merge`, { merge_method: "merge" });
    check("with no rule the answer's bypass is null and its message plain", p.status === 200 && p.json?.bypass === null && p.json?.message === "Pull Request successfully merged", [p.status, p.json?.message, p.json?.bypass]);
  });

  await part("block_creations", async () => {
    const { own, R } = await repo(`creations-${t}`, 0);
    const head = (await api("GET", `${R}/git/ref/heads/main`)).json.object.sha;
    const rs = await api("POST", `${R}/rulesets`, { name: "no new releases", target: "branch", enforcement: "active", conditions: { ref_name: { include: ["refs/heads/release/*"], exclude: [] } }, rules: [{ type: "creation" }] });
    check("a ruleset with the creation rule on release/*", rs.status === 201, [rs.status, rs.json?.message]);
    const pr = await api("PUT", `${R}/branches/frozen/protection`, { required_status_checks: null, enforce_admins: true, required_pull_request_reviews: null, restrictions: null, block_creations: true });
    console.log("protection on frozen:", pr.status, JSON.stringify(pr.json?.block_creations ?? pr.json?.message ?? null));
    const read = await api("GET", `${R}/branches/frozen/protection`);
    check("protection on frozen reads back block_creations: true", read.json?.block_creations?.enabled === true, [read.status, read.json?.block_creations]);
    const rules = await api("GET", `${R}/rules/branches/release/1.0`);
    check("rules for release/1.0 list `creation`", Array.isArray(rules.json) && rules.json.some((r: any) => r.type === "creation"), rules.json);

    for (const ref of ["release/1.0", "frozen"]) {
      const r = await api("POST", `${R}/git/refs`, { ref: `refs/heads/${ref}`, sha: head });
      console.log(`POST git/refs ${ref}:`, r.status, JSON.stringify(r.json).slice(0, 300));
      check(`REST: creating ${ref} is refused`, r.status === 403 || r.status === 422, r.status);
      check(`REST: the refusal says creating it isn't allowed`, /creat/i.test(String(r.json?.message)), r.json?.message);
    }
    const ok = await api("POST", `${R}/git/refs`, { ref: "refs/heads/feature", sha: head });
    check("REST: creating feature is fine", ok.status === 201, ok.status);

    const dir = mkdtempSync(join(tmpdir(), "creations-"));
    const git = (...a: string[]): string => execFileSync("git", ["-C", dir, "-c", `http.extraHeader=Authorization: Bearer ${w.seed.token}`, "-c", "gc.auto=0", "-c", "user.name=mara", "-c", "user.email=mara@example.com", ...a], { encoding: "utf8", stdio: ["ignore", "pipe", "pipe"] });
    git("init", "-q", "-b", "main");
    git("fetch", "-q", `${B}/${own}.git`, "main");
    git("checkout", "-q", "FETCH_HEAD");
    writeFileSync(join(dir, "pushed.md"), "Pushed.\n");
    git("add", "pushed.md");
    git("commit", "-qm", "Pushed");
    for (const ref of ["release/2.0", "frozen"]) {
      let said = "", pushed = true;
      try { git("push", `${B}/${own}.git`, `HEAD:refs/heads/${ref}`); } catch (e: any) { pushed = false; said = String(e.stderr ?? e.message); }
      console.log(`git push ${ref}:`, said.replace(/\s+/g, " ").slice(0, 400));
      check(`git push: creating ${ref} is refused`, !pushed);
      check(`git push: it says creating ${ref} isn't allowed`, /creat/i.test(said), said.replace(/\s+/g, " ").slice(0, 300));
    }
    let fine = "";
    try { git("push", `${B}/${own}.git`, "HEAD:refs/heads/pushed-feature"); fine = "ok"; } catch (e: any) { fine = String(e.stderr ?? e.message); }
    check("git push: creating pushed-feature is fine", fine === "ok", fine.slice(0, 200));
    await page.goto(`${B}/${own}/settings/branches`);
    await shot("creations-settings", true);
  });

  await part("the split view on a pull request's files", async () => {
    const { own, ns: [n] } = await repo(`split-${t}`, 1);
    await pause(2000);
    await page.goto(`${B}/${own}/pull/${n}/files`);
    check("unified at first: no split table", (await page.locator("table.code.split").count()) === 0);
    await page.locator('label:has(input[name="diff"][value="split"])').click();
    await page.waitForURL(/diff=split/).catch(() => undefined);
    await page.waitForLoadState("load");
    console.log("after Split:", page.url().replace(B, ""));
    const table = page.locator("table.code.split").first();
    check("Split shows old beside new", (await table.count()) === 1, page.url().replace(B, ""));
    const rows = flat(await table.innerText().catch(() => ""));
    check("the old side has the old line", rows.includes("The second line."), rows.slice(0, 300));
    check("the new side has the new line", rows.includes("The second line, changed on side 1."));
    check("the split caption says old beside new", /old beside new/.test(await table.locator("caption").innerText().catch(() => "")));
    await four("split-view");
    // Remembered: the files tab opened again is still split.
    await page.goto(`${B}/${own}/pull/${n}/files`);
    check("opened again, it's still split", (await page.locator("table.code.split").count()) >= 1);
    await page.locator('label:has(input[name="diff"][value="unified"])').click();
    await page.waitForLoadState("load");
    await pause(1000);
    check("Unified takes it back", (await page.locator("table.code.split").count()) === 0);
    // Signed out, it's a link that says the other one in the address.
    const out = await fetch(`${B}/${own}/pull/${n}/files?diff=split`);
    const html = await out.text();
    check("signed out, ?diff=split draws the split table", out.status === 200 && /class="[^"]*\bcode\b[^"]*\bsplit\b/.test(html), out.status);
  });
}
