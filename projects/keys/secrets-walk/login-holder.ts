// Walk: a person sees on an agent's page that it holds their Claude login, and takes it back. For an agent of theirs and
// an organization's: the line, Revoke, what it asks, and that no start of the agent's after it is given the login. Then
// the same before a container has it: the line for its next start, and Turn off.
// Every value is made up. No container runs: this asks for the login as the engine does for one, on the engine's claim.
//
//   PORT=8799 node login-holder.ts <githost clone> <output folder>
//
// It starts a githost from the clone, signs in through the mock provider, and drives Chrome (or $PROGRAM_BROWSER).
import { type ChildProcess, spawn } from "node:child_process";
import { randomBytes } from "node:crypto";
import { createWriteStream, mkdirSync, readFileSync, rmSync } from "node:fs";
import { createRequire } from "node:module";
import { join, resolve } from "node:path";
import { createInterface } from "node:readline";
import { pathToFileURL } from "node:url";
import type { Page } from "playwright-core";

interface Sign {
  importSigningKey(ring: string, of: { iss: string; ring: string }): Promise<unknown>;
  signClaims(key: unknown, claims: object, now: number): Promise<string>;
}
interface Claim {
  claimIdp(base: string, logins: readonly string[]): Promise<{ env: Record<string, string>; close: () => Promise<unknown> }>;
  claimFirstAdminSession(base: string, code: string, login: string): Promise<{ token: string; session: string }>;
}

const clone = resolve(process.argv[2] ?? ".");
const out = resolve(process.argv[3] ?? "walk-out");
const port = Number(process.env["PORT"] ?? 8799);
const base = `http://127.0.0.1:${String(port)}`;
const code = randomBytes(16).toString("hex");
const LOGIN = "REMOTE_CONTROL_CREDENTIALS_JSON";
const VALUE = JSON.stringify({ claudeAiOauth: { accessToken: "sk-ant-oat01-made-up-a", refreshToken: "sk-ant-ort01-made-up-r", expiresAt: Date.now() + 3_600_000 } });
const state = join(out, "state");
rmSync(state, { recursive: true, force: true });
mkdirSync(state, { recursive: true });

const { claimIdp, claimFirstAdminSession } = (await import(pathToFileURL(join(clone, "tests/signin/claim.ts")).href)) as Claim;
const { importSigningKey, signClaims } = (await import(pathToFileURL(join(clone, "packages/lib/src/claims-sign.ts")).href)) as Sign;
const { sealValue } = (await import(pathToFileURL(join(clone, "apps/repo/src/ci/secret-seal.ts")).href)) as { sealValue(value: string, key: string): string | undefined };
const { chromium } = createRequire(join(clone, "package.json"))("playwright-core") as typeof import("playwright-core");

let failed = 0;
function check(what: string, ok: boolean, detail = ""): void {
  if (!ok) failed++;
  console.log(`${ok ? "ok  " : "FAIL"} ${what}${detail === "" ? "" : `: ${detail.replaceAll(/\s+/g, " ").slice(0, 300)}`}`);
}

const idp = await claimIdp(base, ["ines"]);
let serve: ChildProcess | undefined;
const stop = (): void => {
  try {
    if (serve?.pid !== undefined) process.kill(-serve.pid, "SIGTERM");
  } catch {
    // Gone already.
  }
};
process.on("exit", stop);
for (const s of ["SIGINT", "SIGTERM", "SIGHUP"] as const) process.on(s, () => process.exit(1));

try {
  const child = spawn("pnpm", ["-s", "serve:system"], {
    cwd: clone,
    env: { ...process.env, PORT: String(port), ADMIN_CLAIM: code, GITHOST_STATE_DIR: state, ...idp.env },
    stdio: ["ignore", "pipe", "pipe"],
    detached: true,
  });
  serve = child;
  const log = createWriteStream(join(out, "serve.log"), { flags: "a" });
  child.stderr.pipe(log);
  await new Promise<void>((ready, gone) => {
    child.once("exit", (c) => gone(new Error(`githost stopped (${String(c)}) before it was ready`)));
    createInterface({ input: child.stdout }).on("line", (l) => {
      log.write(l + "\n");
      if (l.includes("githost ready on")) ready();
    });
  });
  const { token, session } = await claimFirstAdminSession(base, code, "ines");
  const call = async (method: string, path: string, body?: unknown, headers: Record<string, string> = {}): Promise<{ status: number; text: string }> => {
    const r = await fetch(base + path, {
      method,
      headers: { authorization: `Bearer ${token}`, "content-type": "application/json", ...headers },
      body: body === undefined ? null : JSON.stringify(body),
    });
    return { status: r.status, text: await r.text() };
  };
  const idOf = async (path: string): Promise<number> => Number((JSON.parse((await call("GET", path)).text) as { id: number }).id);
  /** Set a secret, its value sealed to its level's key as gh seals it. */
  const put = async (path: string, value: string, more: object = {}): Promise<void> => {
    const key = JSON.parse((await call("GET", `${path.slice(0, path.lastIndexOf("/"))}/public-key`)).text) as { key: string; key_id: string };
    const r = await call("PUT", path, { encrypted_value: sealValue(value, key.key), key_id: key.key_id, ...more });
    check(`a secret is set: ${path}`, r.status === 201, `${String(r.status)} ${r.text}`);
  };
  const org = await call("POST", "/api/orgs", { login: "lumen", fullName: "Lumen" });
  check("an organization of hers", org.status < 300, `${String(org.status)} ${org.text}`);
  // Made as their owner makes them, so each answers to her: the organization's too.
  for (const [at, name] of [["user", "helper"], ["orgs/lumen", "keeper"]]) {
    const made = await call("POST", `/api/v3/${String(at)}/agents`, { name });
    check(`an agent, ${String(name)}`, made.status === 201, String(made.status));
  }
  await put(`/api/v3/user/codespaces/secrets/${LOGIN}`, VALUE);
  await put("/api/v3/user/codespaces/secrets/ANTHROPIC_API_KEY", "sk-ant-stand-in-walk");
  await put("/api/v3/orgs/lumen/codespaces/secrets/ANTHROPIC_API_KEY", "sk-ant-stand-in-walk", { visibility: "all" });

  const rings = JSON.parse(readFileSync(join(state, "keys.json"), "utf8")) as { service: Record<string, string> };
  const engine = await importSigningKey(rings.service["engine"] ?? "", { iss: "engine", ring: "service" });
  /** What the engine is answered when a container start of the agent's, `boot`, asks for the login. */
  const ask = async (agent: number, owner: number, boot: string): Promise<string> => {
    const now = Date.now();
    const claim = await signClaims(engine, { sub: { kind: "service", purpose: "container", for: agent }, aud: ["auth"], exp: now + 60_000, rid: crypto.randomUUID() }, now);
    const r = await call("POST", "/api/runner/claude-login", { boot }, { authorization: `Bearer ${claim}`, "x-githost-owner": String(owner) });
    return r.status === 200 ? String((JSON.parse(r.text) as { kind?: string }).kind) : `${String(r.status)} ${r.text}`;
  };

  const endpoint = process.env["PROGRAM_BROWSER"];
  const browser = endpoint === undefined ? await chromium.launch({ channel: "chrome" }) : await chromium.connectOverCDP(endpoint);
  const context = await browser.newContext({ viewport: { width: 1280, height: 900 } });
  await context.addCookies([{ name: "githost_session", value: session, url: base, httpOnly: true }]);
  const page = await context.newPage();
  page.setDefaultTimeout(30_000);
  let shot = 0;
  const look = async (p: Page, what: string): Promise<void> => {
    shot++;
    await p.screenshot({ path: join(out, `${String(shot).padStart(2, "0")}-${what}.png`) });
  };
  const HOLDS = /holds your Claude login for Remote Control/i;
  const NEXT = /runs on your Claude login when it next starts/i;
  const text = async (): Promise<string> => await page.locator("body").innerText();

  for (const [name, owner] of [["ines/helper", await idOf("/api/v3/user")], ["lumen/keeper", await idOf("/api/v3/orgs/lumen")]] as const) {
    const short = name.slice(name.indexOf("/") + 1);
    const here = `${base}/agents/${name}`;
    const agent = await idOf(`/api/v3/users/${name}`);
    const start = async (more: object): Promise<void> => {
      const r = await call("POST", `/api/v3/users/${name}/sessions`, { runner: "githost", message: "hello", ...more });
      check(`${name} starts`, r.status === 201 || r.status === 202, `${String(r.status)} ${r.text}`);
    };
    await start({ remote_control: true });
    await page.goto(here);
    check(`${name}: no line before its container has the login`, !HOLDS.test(await text()));
    check(`${name}: its page says it runs on your login when it next starts`, NEXT.test(await text()));
    const given = await ask(agent, owner, crypto.randomUUID());
    check(`${name}: its container is given the login`, given === "given", given);
    await page.goto(here);
    check(`${name}: its page says it holds your login`, HOLDS.test(await text()) && !NEXT.test(await text()));
    await page.locator(".ah-more summary, .ah-more button").first().click();
    await look(page, `${short}-more`);
    await page.getByRole("link", { name: "Revoke", exact: true }).click();
    await page.waitForURL(/confirm=release/);
    await look(page, `${short}-asks`);
    check(`${name}: Revoke asks first, and says what it does`, /Take your Claude login back from/.test(await text()) && /turns Remote Control off for it/.test(await text()));
    await page.getByRole("button", { name: "Take it back" }).click();
    await page.waitForURL(/done=/);
    await look(page, `${short}-taken`);
    check(`${name}: it says the login won't be given again`, /Remote Control is off/.test(await text()));
    check(`${name}: and that it's giving it back, not that it holds it`, /is giving back your Claude login/i.test(await text()) && !HOLDS.test(await text()));
    const late = await ask(agent, owner, crypto.randomUUID());
    check(`${name}: its container is refused the login now`, late === "refused", late);
    await page.goto(here);
    check(`${name}: the line is gone`, !HOLDS.test(await text()));
    // Its next start, which says nothing of Remote Control, as a message's or the page's doesn't.
    await start({ fresh: true });
    const next = await ask(agent, owner, crypto.randomUUID());
    check(`${name}: its next start isn't given the login`, next === "refused", next);
    await page.goto(here);
    check(`${name}: and no line says it runs on it`, !NEXT.test(await text()));
    // On again, and turned off before any container has the login.
    await start({ fresh: true, remote_control: true });
    await page.goto(here);
    check(`${name}: on again, the line is back`, NEXT.test(await text()));
    await page.locator(".ah-more summary, .ah-more button").first().click();
    await look(page, `${short}-next-more`);
    await page.getByRole("link", { name: "Turn off", exact: true }).click();
    await page.waitForURL(/confirm=release/);
    await look(page, `${short}-next-asks`);
    check(`${name}: Turn off asks first`, /Turn Remote Control off for/.test(await text()));
    await page.getByRole("button", { name: "Turn it off" }).click();
    await page.waitForURL(/done=/);
    await look(page, `${short}-next-off`);
    await page.goto(here);
    check(`${name}: turned off, the line is gone`, !NEXT.test(await text()));
    const off = await ask(agent, owner, crypto.randomUUID());
    check(`${name}: and its container is refused the login`, off === "refused", off);
    // Suspended with it on: it can be turned off then too.
    await start({ fresh: true, remote_control: true });
    const suspend = await call("PUT", `/api/v3/users/${name}/suspended`, { reason: "a walk" });
    check(`${name} is suspended`, suspend.status === 202, `${String(suspend.status)} ${suspend.text}`);
    await page.goto(here);
    check(`${name}: suspended, its page still says it`, NEXT.test(await text()));
    await page.locator(".ah-more summary, .ah-more button").first().click();
    await page.getByRole("link", { name: "Turn off", exact: true }).click();
    await page.waitForURL(/confirm=release/);
    await look(page, `${short}-suspended-asks`);
    check(`${name}: suspended, Turn off asks, and says it stays stopped`, /Turn Remote Control off for/.test(await text()) && /stays stopped/.test(await text()));
    await page.getByRole("button", { name: "Turn it off" }).click();
    await page.waitForURL(/done=/);
    await look(page, `${short}-suspended-off`);
    check(`${name}: suspended and turned off, the line is gone`, !NEXT.test(await text()));
    const lift = await call("DELETE", `/api/v3/users/${name}/suspended`);
    check(`${name} is unsuspended`, lift.status === 204, `${String(lift.status)} ${lift.text}`);
    await start({ fresh: true });
    const lifted = await ask(agent, owner, crypto.randomUUID());
    check(`${name}: started again, it isn't given the login`, lifted === "refused", lifted);
  }
  // Signed out, nobody is told.
  const anonymous = await (await fetch(`${base}/agents/ines/helper`)).text();
  check("signed out, the page says nothing of a login", !/Claude login/.test(anonymous));
  await browser.close();
} catch (error) {
  check("the walk ran to its end", false, error instanceof Error ? (error.stack ?? error.message) : String(error));
} finally {
  stop();
  await idp.close();
}
console.log(failed === 0 ? "walk: all ok" : `walk: ${String(failed)} failed`);
process.exit(failed === 0 ? 0 : 1);
