// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/release-files.ts. Used in run 50562208335, at main 2bbd1dd161.
// A parity check by use, not for main: a release's files from its pages (#313, and replacing that keeps the old
// file until the new one is whole). Attach one and download it, replace it by name, remove it; 100 at once; a
// replacement cut off partway, both while its bytes go and as it ends, leaving the old file whole; and removing one
// with JavaScript off. REST's `GET releases/:id/assets` is read after each. Only on a repository it makes, as mara.
// For scripts/look.ts, on githost main 28f7da22618 or later.
import type { Walk } from "../look.ts";

export default async function walk(w: Walk): Promise<void> {
  const { page, base: B, check, shot } = w;
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  // What the server answers is printed as it came, so it stays unknown-shaped here.
  const api = async (method: string, path: string, body?: unknown, token: string | null = w.seed.token): Promise<{ status: number; json: any }> => {
    if (method !== "GET") await pause(900);
    const r = await fetch(B + path, { method, headers: { "content-type": "application/json", ...(token === null ? {} : { authorization: `Bearer ${token}` }) }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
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

  const made = await api("POST", "/api/v3/user/repos", { name: `release-files-${t}`, auto_init: true, private: false });
  const own = String(made.json.full_name), R = `/api/v3/repos/${own}`;
  check("made a public repository", made.status === 201, made.status);
  const release = async (tag: string): Promise<number> => {
    const r = await api("POST", `${R}/releases`, { tag_name: tag, name: `Release ${tag}`, body: "Files from the page." });
    check(`made release ${tag}`, r.status === 201, [r.status, r.json?.message]);
    return Number(r.json?.id);
  };
  const assets = async (id: number): Promise<any[]> => {
    const r = await api("GET", `${R}/releases/${id}/assets?per_page=100`);
    return Array.isArray(r.json) ? r.json : [];
  };
  const bytesOf = async (a: any): Promise<Buffer> => {
    const r = await fetch(`${B}${R}/releases/assets/${a.id}`, { headers: { accept: "application/octet-stream", authorization: `Bearer ${w.seed.token}` } });
    return Buffer.from(await r.arrayBuffer());
  };
  const edit = async (tag: string): Promise<void> => {
    await page.goto(`${B}/${own}/releases/edit/${tag}`);
    await page.locator("#rel-add").waitFor({ state: "attached" });
  };
  const update = async (timeout = 120_000): Promise<void> => {
    await Promise.all([
      page.waitForURL(/\/releases\/tag\//, { timeout }),
      page.locator('button[name="do"][value="update"]:not([aria-hidden="true"])').click(),
    ]);
    await page.waitForLoadState("load");
  };
  const row = (name: string) => page.locator(`[data-rel-files] li[data-name="${name}"]`);

  const A = `v1-${t}`;
  const a = await release(A);
  const first = Buffer.from("The first notes file.\n".repeat(40));
  const second = Buffer.from("The second notes file, longer than the first.\n".repeat(90));

  await part("attach a file from the page", async () => {
    await edit(A);
    await shot("edit-empty");
    await page.locator("#rel-add").setInputFiles({ name: "notes.txt", mimeType: "text/plain", buffer: first });
    await shot("edit-chosen");
    await update();
    const listed = await assets(a);
    check("REST lists notes.txt, uploaded, at its size", listed.length === 1 && listed[0].name === "notes.txt" && listed[0].size === first.length && listed[0].state === "uploaded", listed.map((x) => [x.name, x.size, x.state]));
    const text = await says();
    check("the release's page lists it with a size", /notes\.txt/.test(text), text.match(/Assets[^]{0,160}/)?.[0]);
    console.log("  .. the page's line:", text.match(/notes\.txt[^]{0,40}/)?.[0]);
    check("downloading gives the same bytes", listed.length === 1 && (await bytesOf(listed[0])).equals(first));
    const link = page.locator(`a[download]`).filter({ hasText: "notes.txt" }).first();
    const href = await link.getAttribute("href").catch(() => null);
    const viaPage = href === null ? null : Buffer.from(await (await fetch(new URL(href, B), { headers: { cookie: `githost_session=${w.seed.session}` } })).arrayBuffer());
    check("the page's download link gives the same bytes", viaPage !== null && viaPage.equals(first), href);
    await four("release-one-file");
  });

  await part("replace it by name from the page", async () => {
    const before = (await assets(a))[0];
    await edit(A);
    await page.locator("#rel-add").setInputFiles({ name: "notes.txt", mimeType: "text/plain", buffer: second });
    const box = row("notes.txt").locator('input[name="remove"]');
    check("the old one's Remove box is ticked and held while its replacement is chosen", (await box.isChecked()) && (await box.isDisabled()), [await box.isChecked(), await box.isDisabled()]);
    const told = (await page.locator(".up-replaces").first().isVisible().catch(() => false));
    console.log("  .. the chosen file says it replaces one:", told, (await page.locator(".up-replaces").first().innerText().catch(() => "")).trim());
    await shot("edit-replacing", true);
    await update();
    const listed = await assets(a);
    check("REST lists one notes.txt, at the new size", listed.length === 1 && listed[0].name === "notes.txt" && listed[0].size === second.length, listed.map((x) => [x.name, x.size, x.state]));
    check("downloading gives the new bytes", listed.length === 1 && (await bytesOf(listed[0])).equals(second));
    console.log("  .. its id before and after:", before?.id, listed[0]?.id);
  });

  await part("remove it from the page", async () => {
    await edit(A);
    await row("notes.txt").locator('input[name="remove"]').check();
    await shot("edit-removing", true);
    await update();
    const listed = await assets(a);
    check("REST lists no files", listed.length === 0, listed.map((x) => x.name));
    check("the page says No assets", /No assets/.test(await says()), (await says()).match(/Assets[^]{0,120}/)?.[0]);
  });

  await part("100 files at once", async () => {
    const B2 = `v2-${t}`;
    const b = await release(B2);
    await edit(B2);
    const hint = (await page.locator("#rel-add-hint").innerText().catch(() => "")).trim();
    console.log("  .. the chooser's words:", hint);
    const many = Array.from({ length: 100 }, (_, i) => ({ name: `part-${String(i + 1).padStart(3, "0")}.txt`, mimeType: "text/plain", buffer: Buffer.from(`File ${i + 1} of 100.\n`) }));
    await page.locator("#rel-add").setInputFiles(many);
    await shot("edit-100-chosen");
    const started = performance.now();
    await update(300_000);
    const took = Math.round((performance.now() - started) / 1000);
    const listed = await assets(b);
    check("REST lists all 100", listed.length === 100 && listed.every((x) => x.state === "uploaded"), [listed.length, took]);
    console.log(`  .. 100 files went up in ${took} s`);
    const text = await says();
    console.log("  .. the page's count:", text.match(/Assets \d+/)?.[0]);
    check("the release's page lists the last of them", /part-100\.txt/.test(text));
    await shot("release-100", true);
    await page.setViewportSize({ width: 390, height: 900 });
    await shot("release-100-390");
    await page.setViewportSize({ width: 1440, height: 900 });
  });

  const kept = Buffer.alloc(200 * 1024, 7);
  const lost = Buffer.alloc(300 * 1024, 9);
  const keptWhole = async (what: string): Promise<void> => {
    const listed = await assets(a);
    check(`${what}: REST lists only the old keep.bin, at its size`, listed.length === 1 && listed[0].name === "keep.bin" && listed[0].size === kept.length, listed.map((x) => [x.name, x.size, x.state]));
    check(`${what}: and its bytes are the old ones, whole`, listed.length === 1 && (await bytesOf(listed[0])).equals(kept));
    await edit(A);
    const names = await page.locator("[data-rel-files] li").evaluateAll((ls) => ls.map((l) => `${(l as HTMLElement).dataset["name"]} ${l.textContent?.replace(/\s+/g, " ").trim()}`));
    console.log(`  .. ${what}, the form lists:`, names);
  };

  await part("a replacement cut off while its bytes go", async () => {
    await edit(A);
    await page.locator("#rel-add").setInputFiles({ name: "keep.bin", mimeType: "application/octet-stream", buffer: kept });
    await update();
    await edit(A);
    await page.route(/\/releases\/assets\/\d+\?part=/, (r) => r.abort("connectionreset"));
    await page.locator("#rel-add").setInputFiles({ name: "keep.bin", mimeType: "application/octet-stream", buffer: lost });
    await page.locator('button[name="do"][value="update"]:not([aria-hidden="true"])').click();
    const told = page.locator("[data-rel-lost]");
    await told.waitFor({ state: "visible", timeout: 60_000 });
    const words = (await told.innerText()).replace(/\s+/g, " ");
    check("the page says the file didn't go up, and that the rest is saved", /keep\.bin/.test(words) && /saved/.test(words), words);
    await shot("cut-off-parts", true);
    await page.unroute(/\/releases\/assets\/\d+\?part=/);
    await keptWhole("cut off while its bytes went");
  });

  await part("a replacement cut off as it ends", async () => {
    await edit(A);
    // Its parts go; the ending that would swap it in never arrives.
    await page.route(/\/releases\/assets\/\d+$/, (r) => (r.request().method() === "POST" ? r.abort("connectionreset") : r.continue()));
    await page.locator("#rel-add").setInputFiles({ name: "keep.bin", mimeType: "application/octet-stream", buffer: lost });
    await page.locator('button[name="do"][value="update"]:not([aria-hidden="true"])').click();
    const told = page.locator("[data-rel-lost]");
    await told.waitFor({ state: "visible", timeout: 60_000 });
    console.log("  .. the page says:", (await told.innerText()).replace(/\s+/g, " "));
    await shot("cut-off-ending", true);
    await page.unroute(/\/releases\/assets\/\d+$/);
    await keptWhole("cut off as it ended");
    const signedOut = await api("GET", `${R}/releases/${a}/assets`, undefined, null);
    check("signed out, only the old file is listed", Array.isArray(signedOut.json) && signedOut.json.length === 1, Array.isArray(signedOut.json) ? signedOut.json.map((x: any) => x.name) : signedOut.json);
  });

  await part("remove a file with JavaScript off", async () => {
    const browser = w.context.browser();
    if (browser === null) { check("a browser for a second context", false); return; }
    const off = await browser.newContext({ javaScriptEnabled: false, viewport: { width: 1440, height: 900 } });
    await off.addCookies([{ name: "githost_session", value: w.seed.session, url: B }]);
    const p = await off.newPage();
    p.setDefaultTimeout(30_000);
    await p.goto(`${B}/${own}/releases/edit/${A}`);
    const hint = await p.locator(".rel-noscript").isVisible();
    check("without JavaScript the form says attaching takes it, and names gh release upload", hint && /gh release upload/.test(await p.locator(".rel-noscript").innerText()), hint);
    check("and the chooser isn't offered", !(await p.locator(".rel-choose").isVisible()));
    await p.locator('[data-rel-files] li[data-name="keep.bin"] input[name="remove"]').check();
    // look.ts's `shot` pictures its own page, so this one prints its pictures itself, in look.ts's line form.
    const png = async (name: string): Promise<void> => {
      for (const [width, colorScheme] of [[1440, "light"], [390, "dark"]] as const) {
        await p.setViewportSize({ width, height: 900 });
        await p.emulateMedia({ colorScheme });
        const b64 = (await p.screenshot({ fullPage: true, type: "jpeg", quality: 70 })).toString("base64");
        for (let i = 0; i < b64.length; i += 8000) console.log(`LOOK release-files-${name}-${String(width)}-${colorScheme}.jpg ${b64.slice(i, i + 8000)}`);
      }
      await p.setViewportSize({ width: 1440, height: 900 });
      await p.emulateMedia({ colorScheme: "light" });
    };
    await png("noscript-removing");
    await Promise.all([p.waitForURL(/\/releases\/tag\//), p.locator('button[name="do"][value="update"]:not([aria-hidden="true"])').click()]);
    const listed = await assets(a);
    check("with JavaScript off, Update release took the file off", listed.length === 0, listed.map((x) => x.name));
    await off.close();
  });
}
