// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/closing.ts. Used in run 50569125512, at main fa24a5626.
// A parity check by use, not for main: the three rows run 50562208335 left unchecked, each on a repository of
// its own, so no pull request conflicts with another.
//   1. A REST merge past a rule: main wants an approval and leaves administrators out; mara merges over REST.
//      The answer should be 200, say "bypassing the rule on `main`: …", and carry `bypass.skipped`.
//   2. A line comment in split view: from /pull/n/files?diff=split, the "+" on a new line and on an old line,
//      Add single comment. Each is stored on its side and line, and shows under its pair, still split.
//   3. A rule without block_creations: protection (administrators included) on a branch that doesn't exist yet,
//      and a ruleset on hotfix/* with only `deletion`. Creating each, over REST and by git push, goes through.
// Only on repositories it makes. For scripts/look.ts, on githost main fa24a5626 or later.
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
  /** A repository with one pull request from `side`, changing story.md's second line and adding a last one. */
  const repo = async (name: string): Promise<{ own: string; R: string; n: number }> => {
    const made = await api("POST", "/api/v3/user/repos", { name, auto_init: true, private: false });
    const own = String(made.json.full_name), R = `/api/v3/repos/${own}`;
    await api("PUT", `${R}/contents/story.md`, { message: "A story", content: b64(["# A story", "", "The first line.", "The second line.", "The third line.", ""].join("\n")) });
    const head = (await api("GET", `${R}/git/ref/heads/main`)).json.object.sha;
    await api("POST", `${R}/git/refs`, { ref: "refs/heads/side", sha: head });
    const now = await api("GET", `${R}/contents/story.md?ref=side`);
    await api("PUT", `${R}/contents/story.md`, { message: "A change", sha: now.json?.sha, branch: "side", content: b64(["# A story", "", "The first line.", "The second line, changed.", "The third line.", "A new last line.", ""].join("\n")) });
    const p = await api("POST", `${R}/pulls`, { title: "A change", head: "side", base: "main" });
    return { own, R, n: Number(p.json?.number) };
  };

  await part("a REST merge past a rule", async () => {
    const { R, n } = await repo(`rest-bypass-${t}`);
    const set = await api("PUT", `${R}/branches/main/protection`, { required_status_checks: null, enforce_admins: false, required_pull_request_reviews: { required_approving_review_count: 1 }, restrictions: null });
    check("main's rule wants an approval and leaves administrators out", set.status === 200, set.status);
    await pause(3000);
    const a = await api("PUT", `${R}/pulls/${n}/merge`, { merge_method: "merge" });
    console.log("REST merge answer:", JSON.stringify(a.json).slice(0, 600));
    check("the REST merge is 200", a.status === 200, [a.status, a.json?.message]);
    check("its message says it bypassed the rule on main, and what", /Pull Request successfully merged, bypassing the rule on `main`: .*(approv|review)/i.test(String(a.json?.message)), a.json?.message);
    check("its `bypass` names what was skipped", Array.isArray(a.json?.bypass?.skipped) && a.json.bypass.skipped.length > 0, a.json?.bypass);
    const pr = (await api("GET", `${R}/pulls/${n}`)).json;
    check("the pull request reads merged", pr?.merged === true, [pr?.state, pr?.merged]);
  });

  await part("a line comment in split view", async () => {
    const { own, R, n } = await repo(`split-comment-${t}`);
    const files = `${B}/${own}/pull/${n}/files?diff=split`;
    const comment = async (side: "new" | "old", line: number, words: string): Promise<void> => {
      await page.goto(files);
      await page.getByRole("link", { name: `Comment on ${side} line ${line} of story.md` }).first().click();
      const box = page.locator("form.line-form textarea[name=body]");
      await box.waitFor();
      check(`the ${side} line's form opens, still split`, page.url().includes("diff=split") || (await page.locator("table.code.split").count()) > 0, page.url());
      await box.fill(words);
      if (side === "new") await shot(`split-comment-form`, true);
      await Promise.all([page.waitForLoadState("load"), page.getByRole("button", { name: "Add single comment" }).click()]);
      await pause(1500);
    };
    await comment("new", 4, `On the new line, in split ${t}.`);
    await comment("old", 4, `On the old line, in split ${t}.`);
    const c = (await api("GET", `${R}/pulls/${n}/comments`)).json;
    const list = Array.isArray(c) ? c.map((x: any) => [x.side, x.line ?? x.original_line, x.body]) : c;
    console.log("review comments:", JSON.stringify(list));
    check("the new line's comment is stored RIGHT, line 4", Array.isArray(c) && c.some((x: any) => x.side === "RIGHT" && x.line === 4 && String(x.body).includes("new line, in split")), list);
    check("the old line's comment is stored LEFT, line 4", Array.isArray(c) && c.some((x: any) => x.side === "LEFT" && x.line === 4 && String(x.body).includes("old line, in split")), list);
    await page.goto(files);
    const text = flat(await page.locator("main").innerText());
    check("both show on the split page", (await page.locator("table.code.split").count()) > 0 && text.includes(`On the new line, in split ${t}.`) && text.includes(`On the old line, in split ${t}.`), text.slice(0, 400));
    await four("split-comments");
  });

  await part("a rule without block_creations", async () => {
    const { own, R } = await repo(`creations-open-${t}`);
    const head = (await api("GET", `${R}/git/ref/heads/main`)).json.object.sha;
    for (const b of ["held", "held-pushed"]) {
      const p = await api("PUT", `${R}/branches/${b}/protection`, { required_status_checks: null, enforce_admins: true, required_pull_request_reviews: { required_approving_review_count: 1 }, restrictions: null });
      console.log(`protection on ${b}:`, p.status, JSON.stringify(p.json?.block_creations ?? p.json?.message ?? null));
    }
    const read = await api("GET", `${R}/branches/held/protection`);
    check("protection on held reads back block_creations off", read.status === 200 && read.json?.block_creations?.enabled !== true, [read.status, read.json?.block_creations]);
    const rs = await api("POST", `${R}/rulesets`, { name: "keep hotfixes", target: "branch", enforcement: "active", conditions: { ref_name: { include: ["refs/heads/hotfix/*"], exclude: [] } }, rules: [{ type: "deletion" }] });
    check("a ruleset on hotfix/* with only deletion", rs.status === 201, [rs.status, rs.json?.message]);
    for (const b of ["held", "hotfix/1"]) {
      const r = await api("POST", `${R}/git/refs`, { ref: `refs/heads/${b}`, sha: head });
      check(`REST: creating ${b} goes through`, r.status === 201, [r.status, r.json?.message]);
    }
    const dir = mkdtempSync(join(tmpdir(), "open-"));
    const git = (...a: string[]): string => execFileSync("git", ["-C", dir, "-c", `http.extraHeader=Authorization: Bearer ${w.seed.token}`, "-c", "gc.auto=0", "-c", "user.name=mara", "-c", "user.email=mara@example.com", ...a], { encoding: "utf8", stdio: ["ignore", "pipe", "pipe"] });
    git("init", "-q", "-b", "main");
    git("fetch", "-q", `${B}/${own}.git`, "main");
    git("checkout", "-q", "FETCH_HEAD");
    writeFileSync(join(dir, "pushed.md"), "Pushed.\n");
    git("add", "pushed.md");
    git("commit", "-qm", "Pushed");
    for (const b of ["held-pushed", "hotfix/2"]) {
      let said = "ok";
      try { git("push", `${B}/${own}.git`, `HEAD:refs/heads/${b}`); } catch (e: any) { said = String(e.stderr ?? e.message).replace(/\s+/g, " ").slice(0, 300); }
      check(`git push: creating ${b} goes through`, said === "ok", said);
    }
    const del = await api("DELETE", `${R}/git/refs/heads/hotfix/1`);
    check("the ruleset still holds what it has: deleting hotfix/1 is refused", del.status >= 400, [del.status, del.json?.message]);
    await page.goto(`${B}/${own}/settings/branches`);
    await four("rule-without-block-creations");
  });
}
