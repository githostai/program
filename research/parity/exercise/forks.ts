// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/forks.ts. Used in run 50562208335, at main 2bbd1dd161.
// A parity check by use, not for main: comparing across forks, a pull request from a fork, and the fork count.
// mara makes a public repository; ines (made here, as scripts/walk-revoke.ts makes her) forks it and commits on a
// branch of her fork. Then:
//   1. the parent's compare page with `ines:<branch>` shows the fork's commit and file, to ines and to mara;
//   2. ines opens a pull request from the compare page's form, and another over REST with `head: "ines:<branch>"`:
//      head.repo is her fork, the files and commits are hers, and mara's page shows it;
//   3. the parent's count: forks_count over REST, "Fork 1" in the header and About, a second fork, then one deleted;
//      between, mara pushes a branch to the parent and one to harbor's fork, and each one's recent-pushes box offers its own only.
// Only made-up people, on repositories it makes. For scripts/look.ts, on githost main 28f7da22618 or later.
import { execFileSync } from "node:child_process";
import { mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { signInByLink } from "../../tests/signin/claim.ts";
import type { Walk } from "../look.ts";

export default async function walk(w: Walk): Promise<void> {
  const { page, context, base: B, check, shot, seed } = w;
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  page.setDefaultTimeout(30_000);
  // What the server answers is printed as it came, so it stays unknown-shaped here.
  const api = async (token: string, method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    if (method !== "GET") await pause(900);
    const r = await fetch(B + path, { method, headers: { authorization: `Bearer ${token}`, "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const text = await r.text();
    try { return { status: r.status, json: JSON.parse(text) }; } catch { return { status: r.status, json: text.slice(0, 200) }; }
  };
  const part = async (name: string, f: () => Promise<void>): Promise<void> => {
    console.log(`\n## ${name}`);
    try { await f(); } catch (e) { check(`${name}: ran to its end`, false, String(e).slice(0, 300)); await shot(`stopped-${name.replace(/\W+/g, "-")}`).catch(() => undefined); }
  };
  const b64 = (s: string): string => Buffer.from(s).toString("base64");
  const text = async (p = page): Promise<string> => (await p.locator("main").innerText()).replace(/\s+/g, " ");
  const four = async (p: typeof page, name: string): Promise<void> => {
    for (const width of [1440, 390])
      for (const colorScheme of ["light", "dark"] as const) {
        await p.setViewportSize({ width, height: 900 });
        await p.emulateMedia({ colorScheme });
        await shot(`${name}-${String(width)}-${colorScheme}`, true);
      }
    await p.setViewportSize({ width: 1440, height: 900 });
    await p.emulateMedia({ colorScheme: "light" });
  };
  const mara = seed.token;

  // ines, signed in, with a browser of her own.
  await api(seed.token, "POST", "/api/principals", { name: "ines", kind: "user", token: false });
  const link = await api(seed.session, "POST", "/api/admin/signin/links", { login: "ines" });
  const ines = await signInByLink(B, String(link.json?.url), "ines", "ines");
  const browser = context.browser();
  if (browser === null) throw new Error("no browser to open ines's page in");
  const theirs = await browser.newContext({ viewport: { width: 1440, height: 900 } });
  await theirs.addCookies([{ name: "githost_session", value: ines.session, url: B }]);
  const inesPage = await theirs.newPage();
  inesPage.setDefaultTimeout(30_000);
  // shot() pictures mara's page, so ines's pages are pictured by showing them there: same address, as mara.

  const name = `forks-${t}`, parent = `mara/${name}`, P = `/api/v3/repos/${parent}`;
  const made = await api(mara, "POST", "/api/v3/user/repos", { name, auto_init: true, private: false });
  check("mara made a public repository", made.status === 201, made.status);
  await api(mara, "PUT", `${P}/contents/notes.md`, { message: "Notes", content: b64("# Notes\n\nThe first line.\n") });
  const f = await api(ines.token, "POST", `${P}/forks`, {});
  check("ines forked it", f.status === 202 || f.status === 201, [f.status, f.json?.full_name]);
  const fork = String(f.json?.full_name ?? `ines/${name}`), F = `/api/v3/repos/${fork}`;
  for (let i = 0; i < 20 && (await api(ines.token, "GET", F)).status !== 200; i++) await pause(500);
  const tip = (await api(ines.token, "GET", `${F}/git/ref/heads/main`)).json?.object?.sha;
  await api(ines.token, "POST", `${F}/git/refs`, { ref: "refs/heads/topic", sha: tip });
  const c = await api(ines.token, "PUT", `${F}/contents/from-the-fork.md`, { message: "A file from the fork", content: b64("Written in ines's fork.\n"), branch: "topic" });
  check("ines committed on topic in her fork", c.status === 201, c.status);
  await api(ines.token, "POST", `${F}/git/refs`, { ref: "refs/heads/second", sha: c.json?.commit?.sha });
  await api(ines.token, "PUT", `${F}/contents/second.md`, { message: "A second branch", content: b64("Second.\n"), branch: "second" });

  await part("comparing across forks", async () => {
    const at = `${B}/${parent}/compare/main...ines:topic`;
    for (const [who, p] of [["ines", inesPage], ["mara", page]] as const) {
      const r = await p.goto(at);
      check(`${who}: the compare page opens`, r?.status() === 200, [r?.status(), p.url()]);
      const said = await text(p);
      console.log(`${who} reads:`, said.slice(0, 600));
      check(`${who}: it says topic is a commit ahead`, /topic is 1 commit ahead of main/.test(said), said.match(/[^.]{0,60}ahead[^.]{0,60}/)?.[0] ?? said.slice(0, 200));
      check(`${who}: it shows the fork's commit`, said.includes("A file from the fork"));
      check(`${who}: it shows the fork's file`, said.includes("from-the-fork.md"));
      check(`${who}: the head repository is the fork`, (await p.locator("#head_repo").inputValue().catch(() => "")) === fork, await p.locator("#head_repo").inputValue().catch(() => "no picker"));
    }
    await page.goto(at);
    await four(page, "compare-across-forks");
    // The picker: from the parent's own compare page, "Compare across forks" offers the fork.
    await page.goto(`${B}/${parent}/compare`);
    const across = page.getByRole("link", { name: "Compare across forks" });
    check("the parent's compare page offers Compare across forks", (await across.count()) === 1);
    if ((await across.count()) === 1) {
      await across.click();
      const opts = await page.locator("#head_repo option").allInnerTexts();
      check("the head repository picker offers ines's fork", opts.some((o) => o.includes(fork)), opts);
    }
    // A branch the fork doesn't have says so.
    await page.goto(`${B}/${parent}/compare/main...ines:nowhere`);
    const none = await text();
    check("a branch the fork doesn't have says so", /There's no branch “nowhere”/.test(none), none.slice(0, 300));
  });

  await part("a pull request from the fork, from the page", async () => {
    await inesPage.goto(`${B}/${parent}/compare/main...ines:topic`);
    check("ines is offered the form", (await inesPage.locator("#pr-title").count()) === 1, (await text(inesPage)).slice(0, 300));
    await inesPage.locator("#pr-title").fill("From ines's fork");
    await inesPage.locator("#pr-body").fill("Opened from the compare page, across forks.");
    await inesPage.getByRole("button", { name: "Create pull request" }).click();
    await inesPage.waitForLoadState("load");
    const m = inesPage.url().match(/\/pull\/(\d+)/);
    check("it opened a pull request", m !== null, [inesPage.url(), (await text(inesPage)).slice(0, 300)]);
    const n = Number(m?.[1]);
    const p = (await api(mara, "GET", `${P}/pulls/${n}`)).json;
    check("head.repo is the fork", p?.head?.repo?.full_name === fork, p?.head?.repo?.full_name);
    check("head.label is ines:topic", p?.head?.label === "ines:topic", p?.head?.label);
    check("base is mara's main", p?.base?.repo?.full_name === parent && p?.base?.ref === "main", [p?.base?.repo?.full_name, p?.base?.ref]);
    const files = (await api(mara, "GET", `${P}/pulls/${n}/files`)).json;
    check("its files are the fork's", Array.isArray(files) && files.length === 1 && files[0].filename === "from-the-fork.md", Array.isArray(files) ? files.map((x: any) => x.filename) : files);
    const commits = (await api(mara, "GET", `${P}/pulls/${n}/commits`)).json;
    check("its commits are the fork's", Array.isArray(commits) && commits.length === 1 && commits[0].sha === c.json?.commit?.sha, Array.isArray(commits) ? commits.map((x: any) => x.commit?.message) : commits);
    const r = await page.goto(`${B}/${parent}/pull/${n}`);
    const said = await text();
    check("mara's pull request page shows it", r?.status() === 200 && said.includes("From ines's fork"), r?.status());
    check("mara's page names the fork's branch", /ines:topic/.test(said), said.match(/[^.]{0,60}ines:topic[^.]{0,60}/)?.[0] ?? said.slice(0, 200));
    await four(page, "pull-from-fork");
    await page.goto(`${B}/${parent}/pull/${n}/files`);
    check("mara's files tab shows the fork's file", (await text()).includes("from-the-fork.md"));
  });

  await part("a pull request from the fork, over REST", async () => {
    const o = await api(ines.token, "POST", `${P}/pulls`, { title: "Second, over REST", head: "ines:second", base: "main" });
    check("POST pulls with head ines:second is 201", o.status === 201, [o.status, o.json?.message]);
    check("head.repo is the fork", o.json?.head?.repo?.full_name === fork, o.json?.head?.repo?.full_name);
    const files = (await api(mara, "GET", `${P}/pulls/${o.json?.number}/files`)).json;
    const names = Array.isArray(files) ? files.map((x: any) => x.filename).sort() : files;
    check("its files are both of second's", JSON.stringify(names) === JSON.stringify(["from-the-fork.md", "second.md"]), names);
    const listed = (await api(mara, "GET", `${P}/pulls?head=ines:second`)).json;
    check("pulls?head=ines:second finds it", Array.isArray(listed) && listed.length === 1, Array.isArray(listed) ? listed.length : listed);
  });

  await part("the fork count", async () => {
    const count = async (): Promise<{ rest: unknown; header: string | null; about: string | null }> => {
      const r = (await api(mara, "GET", P)).json;
      await page.goto(`${B}/${parent}`);
      const n = page.locator(".repo-fork-n");
      const header = (await n.count()) === 0 ? null : (await n.innerText()).trim();
      const dt = page.locator("dt", { hasText: /^Forks$/ });
      const about = (await dt.count()) === 0 ? null : (await dt.locator("xpath=following-sibling::dd[1]").innerText()).trim();
      return { rest: [r?.forks_count, r?.forks], header, about };
    };
    const one = await count();
    check("one fork: REST, the header and About say 1", JSON.stringify(one) === JSON.stringify({ rest: [1, 1], header: "1", about: "1" }), one);
    await four(page, "fork-count-1");
    const f2 = await api(mara, "POST", `${P}/forks`, { organization: "harbor" });
    check("a second fork, into harbor", f2.status === 202 || f2.status === 201, [f2.status, f2.json?.full_name ?? f2.json?.message]);
    await pause(3000);
    const two = await count();
    check("two forks: all say 2", JSON.stringify(two) === JSON.stringify({ rest: [2, 2], header: "2", about: "2" }), two);
    await page.goto(`${B}/${parent}/forks`);
    const list = await text();
    check("the forks list names both", list.includes(fork) && list.includes(`harbor/${name}`), list.slice(0, 400));

    // The recent-pushes box: mara pushes one branch to the parent and one to harbor's fork, with git; each
    // repository's box offers only its own.
    const dir = mkdtempSync(join(tmpdir(), "pushes-"));
    const git = (...a: string[]): string => execFileSync("git", ["-C", dir, "-c", `http.extraHeader=Authorization: Bearer ${mara}`, "-c", "gc.auto=0", "-c", "user.name=mara", "-c", "user.email=mara@example.com", ...a], { encoding: "utf8", stdio: ["ignore", "pipe", "pipe"] });
    git("init", "-q", "-b", "main");
    git("fetch", "-q", `${B}/${parent}.git`, "main");
    git("checkout", "-q", "FETCH_HEAD");
    writeFileSync(join(dir, "pushed.md"), "Pushed.\n");
    git("add", "pushed.md");
    git("commit", "-qm", "Pushed");
    const toParent = `to-parent-${t}`, toFork = `to-fork-${t}`;
    for (const [repo, branch] of [[parent, toParent], [`harbor/${name}`, toFork]] as const) {
      let said = "ok";
      try { git("push", `${B}/${repo}.git`, `HEAD:refs/heads/${branch}`); } catch (e: any) { said = String(e.stderr ?? e.message).slice(0, 300); }
      check(`git push of ${branch} to ${repo}`, said === "ok", said);
    }
    await pause(2000);
    for (const [repo, own, other] of [[parent, toParent, toFork], [`harbor/${name}`, toFork, toParent]] as const) {
      await page.goto(`${B}/${repo}`);
      const box = page.locator(".recent-pushes");
      const said = (await box.count()) === 0 ? "" : (await box.innerText()).replace(/\s+/g, " ");
      check(`${repo}'s recent-pushes box offers ${own} and not ${other}`, said.includes(own) && !said.includes(other), said || "no box");
      await four(page, `recent-pushes-${repo === parent ? "parent" : "fork"}`);
    }

    const d = await api(mara, "DELETE", `/api/v3/repos/harbor/${name}`);
    check("deleting harbor's fork is 204", d.status === 204, d.status);
    await pause(3000);
    const after = await count();
    check("one deleted: all say 1 again", JSON.stringify(after) === JSON.stringify({ rest: [1, 1], header: "1", about: "1" }), after);
  });

  await theirs.close();
}
