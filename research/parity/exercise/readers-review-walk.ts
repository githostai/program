// githost/githost#248 on a fresh githost, as a walk for its scripts/look.ts: someone who can only read approves
// and asks for changes, from the page and with `gh pr review`; the merge box says those don't count, and why;
// a writer's approval makes it ready; a locked pull request takes no review from a reader; and a reader can't
// dismiss a review. mara owns the repository; ines, who signs in through the demo's mock sign-in, only reads it.
import { spawnSync } from "node:child_process";
import { mkdtempSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { pathToFileURL } from "node:url";
export default async function walk(w: any): Promise<void> {
  const { base, check, seed, page } = w;
  const wait = (ms: number) => new Promise((r) => setTimeout(r, ms));
  const short = (x: unknown, n = 400): string => (typeof x === "string" ? x : JSON.stringify(x) ?? "").replace(/\s+/g, " ").slice(0, n);
  const as = (token: string) => async (method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    await wait(300);
    const r = await fetch(base + path, { method, headers: { authorization: `Bearer ${token}`, accept: "application/json", "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const t = await r.text();
    try { return { status: r.status, json: JSON.parse(t) }; } catch { return { status: r.status, json: t }; }
  };
  const mara = as(seed.token);
  const { signInByLink } = await import(pathToFileURL(join(process.cwd(), "tests/signin/claim.ts")).href);
  // ines as an operator lets a person in (scripts/walk-revoke.ts does the same): an account, then a sign-in link.
  await mara("POST", "/api/principals", { name: "ines", kind: "user", token: false });
  const link = await fetch(`${base}/api/admin/signin/links`, { method: "POST", headers: { authorization: `Bearer ${seed.session}`, "content-type": "application/json" }, body: JSON.stringify({ login: "ines" }) }).then((r) => r.json() as Promise<any>);
  const ines: string = (await signInByLink(base, String(link.url), "ines", "ines")).session;
  const reader = as(ines);
  const R = "mara/review-rule", at = `${base}/${R}`;
  check("made the repository", (await mara("POST", "/api/v3/user/repos", { name: "review-rule", private: false, auto_init: true })).status === 201);
  const rule = await mara("PUT", `/api/v3/repos/${R}/branches/main/protection`, { required_status_checks: null, enforce_admins: true, restrictions: null, required_pull_request_reviews: { required_approving_review_count: 1 } });
  check("main asks for one approving review", rule.status === 200, [rule.status, short(rule.json, 200)]);
  const tip = (await mara("GET", `/api/v3/repos/${R}/git/ref/heads/main`)).json.object.sha;
  const pulls: number[] = [];
  for (const b of ["one", "two"]) {
    await mara("POST", `/api/v3/repos/${R}/git/refs`, { ref: `refs/heads/${b}`, sha: tip });
    await mara("PUT", `/api/v3/repos/${R}/contents/${b}.md`, { message: `Add ${b}`, content: Buffer.from(`${b}\n`).toString("base64"), branch: b });
    pulls.push((await mara("POST", `/api/v3/repos/${R}/pulls`, { title: `Add ${b}`, head: b, base: "main" })).json.number);
  }
  const [n, m] = pulls as [number, number];
  check("opened two pull requests", n > 0 && m > 0, pulls);
  const inesPage = await w.context.browser().newContext({ viewport: { width: 1440, height: 900 } });
  await inesPage.addCookies([{ name: "githost_session", value: ines, url: base }]);
  const ip = await inesPage.newPage();
  const words = async (p: any, url: string) => { await p.goto(url); await wait(1500); return String(await p.evaluate(() => (document.querySelector("main") ?? document.body).innerText)).replace(/\s+/g, " "); };
  const box = async (p: any) => String(await p.locator("#merge").innerText().catch(() => "")).replace(/\s+/g, " ");

  // 1. ines approves from the page.
  let t = await words(ip, `${at}/pull/${n}`);
  const approve = ip.locator('input[type="radio"][name="event"][value="APPROVE"]');
  check("ines, who only reads, is offered Approve on the page", (await approve.count()) > 0, t.match(/Only people with write access[^.]*\./)?.[0] ?? "");
  if ((await approve.count()) > 0) {
    await approve.first().check();
    const form = ip.locator("form", { has: approve.first() });
    await form.locator("textarea").first().fill("Looks right to me.").catch(() => undefined);
    await Promise.all([ip.waitForLoadState("load"), form.locator('button[type="submit"]').first().click()]);
    await wait(1500);
  }
  let reviews = (await mara("GET", `/api/v3/repos/${R}/pulls/${n}/reviews`)).json;
  check("REST has ines's approval", reviews.some?.((r: any) => r.user.login === "ines" && r.state === "APPROVED"), reviews.map?.((r: any) => [r.user.login, r.state]));
  // ines asks for changes with gh.
  const work = mkdtempSync(join(tmpdir(), "gh-"));
  const env = { PATH: process.env["PATH"] ?? "", HOME: work, GH_HOST: "github.localhost", GH_TOKEN: ines, GH_ENTERPRISE_TOKEN: ines, HTTP_PROXY: base, GH_CONFIG_DIR: join(work, "gh"), GH_PROMPT_DISABLED: "1", GH_NO_UPDATE_NOTIFIER: "1" };
  const gh = (...args: string[]) => { const x = spawnSync("gh", args, { env, encoding: "utf8", timeout: 60_000 }); return { ok: x.status === 0, out: short(`${x.stdout} ${x.stderr}`, 300) }; };
  const g1 = gh("pr", "review", String(m), "-R", R, "--approve", "-b", "Fine by me.");
  const g2 = gh("pr", "review", String(n), "-R", R, "--request-changes", "-b", "One more thing.");
  check("gh pr review --approve, as ines", g1.ok, g1.out);
  check("gh pr review --request-changes, as ines", g2.ok, g2.out);
  reviews = (await mara("GET", `/api/v3/repos/${R}/pulls/${n}/reviews`)).json;
  check("REST has ines's change request", reviews.some?.((r: any) => r.user.login === "ines" && r.state === "CHANGES_REQUESTED"), reviews.map?.((r: any) => [r.user.login, r.state]));
  await wait(2000);
  for (const [p, who] of [[page, "mara"], [ip, "ines"]] as const) {
    await words(p, `${at}/pull/${m}`);
    const b = await box(p);
    check(`${who}'s merge box: ines's approval doesn't count, and says why, and a review is still needed`, /ines/.test(b) && /write/.test(b) && !/All requirements are met/.test(b), b.slice(0, 500));
    await w.shot(`reader-approval-${who}`, true);
  }
  await words(page, `${at}/pull/${n}`);
  const bn = await box(page);
  check("mara's merge box: ines's change request blocks nothing, and says why", /ines/.test(bn) && /write/.test(bn), bn.slice(0, 500));
  await w.shot("reader-changes-requested", true);
  const early = await mara("PUT", `/api/v3/repos/${R}/pulls/${m}/merge`, {});
  check("merging with only ines's approval is refused", early.status === 405, [early.status, short(early.json?.message, 200)]);

  // 2. ines, who only reads, dismisses her own approval: refused.
  const hers = (await mara("GET", `/api/v3/repos/${R}/pulls/${n}/reviews`)).json.find((r: any) => r.user.login === "ines" && r.state === "APPROVED");
  const dis = await reader("PUT", `/api/v3/repos/${R}/pulls/${n}/reviews/${hers?.id}/dismissals`, { message: "Not so fast." });
  check("ines, who only reads, can't dismiss a review", dis.status === 403 || dis.status === 404, [dis.status, short(dis.json?.message, 200)]);
  const still = (await mara("GET", `/api/v3/repos/${R}/pulls/${n}/reviews`)).json.find((r: any) => r.id === hers?.id);
  check("and it still stands", still?.state === "APPROVED", still?.state);

  // 3. A locked pull request.
  check("mara locks #" + String(n), (await mara("PUT", `/api/v3/repos/${R}/issues/${n}/lock`, { lock_reason: "too heated" })).status === 204);
  const locked = await reader("POST", `/api/v3/repos/${R}/pulls/${n}/reviews`, { event: "APPROVE", body: "Again." });
  check("locked: ines's review is refused", locked.status === 403 || locked.status === 422, [locked.status, short(locked.json?.message, 200)]);
  t = await words(ip, `${at}/pull/${n}`);
  check("locked: ines's page says so, and offers no review", /locked/i.test(t) && (await ip.locator('input[name="event"][value="APPROVE"]').count()) === 0, (t.match(/[^.]*locked[^.]*\./i) ?? [""])[0]);
  await w.shot("locked-reader", true);
  // 4. A writer approves. demo-team's sign-in knows only mara and ines, and an agent of mara's acts for the
  // author, so ines becomes a writer and approves again.
  const invited = await mara("PUT", `/api/v3/repos/${R}/collaborators/ines`, { permission: "push" });
  check("mara invites ines to write", invited.status < 300, [invited.status, short(invited.json, 200)]);
  const asked = (await reader("GET", "/api/v3/user/repository_invitations")).json;
  const mine = asked.find?.((x: any) => x.repository?.full_name === R);
  const took = mine === undefined ? { status: 0 } : await reader("PATCH", `/api/v3/user/repository_invitations/${mine.id}`);
  check("ines accepts", invited.status === 204 || took.status === 204, [invited.status, took.status, short(asked, 200)]);
  const perm = (await mara("GET", `/api/v3/repos/${R}/collaborators/ines/permission`)).json;
  check("ines can write now", perm?.permission === "write" || perm?.role_name === "write", short(perm, 200));
  const ok = await reader("POST", `/api/v3/repos/${R}/pulls/${m}/reviews`, { event: "APPROVE", body: "Approved, as a writer." });
  check("ines, now a writer, approves", ok.status === 200, [ok.status, short(ok.json?.message, 200)]);
  await wait(2500);
  await words(page, `${at}/pull/${m}`);
  const bm = await box(page);
  check("the merge box says it's ready", /All requirements are met|Ready to merge|can be merged/i.test(bm) && !/Review required/.test(bm), bm.slice(0, 400));
  await w.shot("writer-approved", true);
  const merged = await mara("PUT", `/api/v3/repos/${R}/pulls/${m}/merge`, {});
  check("with a writer's approval, it merges", merged.status === 200, [merged.status, short(merged.json?.message, 200)]);
  await inesPage.close();
}
