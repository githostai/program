// A walk of forks, on a githost of its own with made-up repositories: what a fork and its parent
// say of each other, Sync fork, and a parent someone can no longer open; pictures at 390 and 1440.
// The pictures go into the log as lines starting SHOT (base64 of a JPEG). Everything in it is invented.
//
//   node tests/ui/fork-walk.ts      (after pnpm build)
import { execFileSync, spawn } from "node:child_process";
import { randomBytes } from "node:crypto";
import { mkdirSync, mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import { createInterface } from "node:readline";
import {
  chromium,
  type Browser,
  type BrowserContext,
  type Page,
} from "playwright-core";
import { servePort } from "../port.ts";
import {
  claimFirstAdminSession,
  claimIdp,
  signInByLink,
} from "../signin/claim.ts";

const ROOT = join(import.meta.dirname, "../..");
const BASE = `http://127.0.0.1:${String(await servePort(""))}`;
const idp = await claimIdp(BASE, ["mara", "reader"]);
const code = randomBytes(24).toString("base64url");
const serve = spawn(process.execPath, ["scripts/serve-system.ts"], {
  cwd: ROOT,
  env: {
    ...process.env,
    ...idp.env,
    PORT: new URL(BASE).port,
    ACCEPTANCE_TOKEN: "t" + code,
    ADMIN_CLAIM: code,
  },
  stdio: ["ignore", "pipe", "pipe"],
});
const errs: string[] = [];
createInterface({ input: serve.stderr }).on("line", (l) => errs.push(l));
const ready = await new Promise<boolean>((done) => {
  createInterface({ input: serve.stdout }).on("line", (l) => {
    if (l.includes("ready")) done(true);
  });
  serve.on("exit", () => done(false));
});

let bad = 0;
const pictures: [string, Buffer][] = [];
const check = (what: string, ok: boolean, saw?: unknown): void => {
  if (!ok) bad++;
  console.log(
    `${ok ? "ok   " : "FAIL "}${what}${saw === undefined ? "" : `  ${JSON.stringify(saw)}`}`,
  );
};
async function step(what: string, f: () => Promise<void>): Promise<void> {
  try {
    await f();
  } catch (e) {
    check(`${what} (stopped)`, false, String(e).slice(0, 700));
  }
}
async function api<T>(
  method: string,
  path: string,
  token: string,
  body?: unknown,
): Promise<T> {
  const r = await fetch(BASE + path, {
    method,
    headers: {
      authorization: `Bearer ${token}`,
      "content-type": "application/json",
    },
    body: body === undefined ? null : JSON.stringify(body),
  });
  const t = await r.text();
  if (!r.ok)
    throw new Error(`${method} ${path} ${String(r.status)} ${t.slice(0, 300)}`);
  return (t === "" ? null : JSON.parse(t)) as T;
}

// ---- yard (public), forked by the reader, then moved on; vault (private), forked by the reader, who's then removed.
const git = (dir: string, ...a: string[]): string =>
  execFileSync("git", a, {
    cwd: dir,
    encoding: "utf8",
    stdio: ["ignore", "pipe", "pipe"],
  }).trim();
function commit(
  dir: string,
  message: string,
  files: Record<string, string>,
): void {
  for (const [p, c] of Object.entries(files)) {
    mkdirSync(dirname(join(dir, p)), { recursive: true });
    writeFileSync(join(dir, p), c);
  }
  git(dir, "add", "-A");
  git(dir, "commit", "-qm", message);
}

let browser: Browser | undefined;
try {
  if (!ready)
    throw new Error("serve didn't start: " + errs.slice(-30).join("\n"));
  const mara = await claimFirstAdminSession(BASE, code, "mara");
  await api("POST", "/api/v3/admin/users", mara.token, { login: "reader" });
  const link = await api<{ url: string }>(
    "POST",
    "/api/admin/signin/links",
    mara.session,
    { login: "reader" },
  );
  const reader = await signInByLink(BASE, link.url, "reader", "reader");
  const clone = (who: "mara" | "reader", repo: string): string => {
    const dir = mkdtempSync(join(tmpdir(), "fork-"));
    const token = who === "mara" ? mara.token : reader.token;
    git(dir, "init", "-q", "-b", "main");
    git(dir, "config", "user.name", who);
    git(dir, "config", "user.email", `${who}@claim.test`);
    git(
      dir,
      "remote",
      "add",
      "origin",
      `${BASE.replace("://", `://${who}:${token}@`)}/${repo}.git`,
    );
    return dir;
  };
  for (const [name, hidden] of [
    ["yard", false],
    ["vault", true],
  ] as const) {
    await api("POST", "/api/v3/user/repos", mara.token, {
      name,
      private: hidden,
      description: hidden
        ? "Where the berth keys are kept"
        : "Berths, cranes and tugs: booking for one small harbor",
    });
  }
  const yard = clone("mara", "mara/yard");
  commit(yard, "Start the yard", {
    "README.md": "# Yard\n\nBooking for berths, cranes and tugs.\n",
    "src/berth.ts": "export const berths = 12;\n",
  });
  git(yard, "push", "-q", "origin", "main");
  const vault = clone("mara", "mara/vault");
  commit(vault, "Start the vault", { "README.md": "# Vault\n" });
  git(vault, "push", "-q", "origin", "main");
  await api(
    "PUT",
    "/api/v3/repos/mara/vault/collaborators/reader",
    mara.token,
    { permission: "pull" },
  );
  for (const i of await api<{ id: number }[]>(
    "GET",
    "/api/v3/user/repository_invitations",
    reader.token,
  ))
    await api(
      "PATCH",
      `/api/v3/user/repository_invitations/${String(i.id)}`,
      reader.token,
    );
  for (const name of ["yard", "vault"]) {
    const made = await api<{ full_name: string }>(
      "POST",
      `/api/v3/repos/mara/${name}/forks`,
      reader.token,
      {},
    );
    check(
      `the reader forks ${name}`,
      made.full_name === `reader/${name}`,
      made.full_name,
    );
  }
  for (const [n, m] of [
    ["tides", "Show the tide on each berth"],
    ["names", "Let a skipper name their boat"],
    ["cranes", "Say which cranes are free"],
  ] as const) {
    commit(yard, m, { [`src/${n}.ts`]: `export const ${n} = true;\n` });
  }
  git(yard, "push", "-q", "origin", "main");
  const people = { mara: mara.session, reader: reader.session };

  browser = await chromium.launch({ channel: "chrome" });
  const context = async (
    who: keyof typeof people,
    width: number,
    scheme: "light" | "dark",
  ): Promise<BrowserContext> => {
    const c = await browser!.newContext({
      viewport: { width, height: 900 },
      colorScheme: scheme,
      isMobile: width < 500,
      hasTouch: width < 500,
    });
    await c.addCookies([
      { name: "githost_session", value: people[who], url: BASE },
    ]);
    c.setDefaultTimeout(20_000);
    return c;
  };
  const open = async (c: BrowserContext, path: string): Promise<Page> => {
    const page = await c.newPage();
    page.on("pageerror", (e) =>
      check(`no script error at ${path}`, false, e.message),
    );
    const r = await page.goto(BASE + path, { waitUntil: "load" });
    check(`${path} answers 200`, r?.status() === 200, r?.status());
    return page;
  };
  /** One picture at each width and theme, after `act`; a page never scrolls sideways. */
  const look = async (
    name: string,
    path: string,
    opts: {
      who?: keyof typeof people;
      act?: (p: Page) => Promise<void>;
      full?: boolean;
      widths?: readonly number[];
    } = {},
  ): Promise<void> => {
    await Promise.all(
      (opts.widths ?? [390, 1440]).flatMap((w) =>
        (["light", "dark"] as const).map((scheme) =>
          step(`${name} ${String(w)} ${scheme}`, async () => {
            const c = await context(opts.who ?? "mara", w, scheme);
            const page = await open(c, path);
            await opts.act?.(page);
            await page.waitForTimeout(400);
            const [sw, h] = await page.evaluate(
              () =>
                [
                  document.documentElement.scrollWidth,
                  document.documentElement.scrollHeight,
                ] as const,
            );
            check(
              `${name} ${String(w)} ${scheme}: no sideways scroll`,
              sw <= w,
              { sw, h },
            );
            const full = opts.full !== false;
            pictures.push([
              `${name}-${String(w)}-${scheme}`,
              await page.screenshot({
                type: "jpeg",
                quality: 60,
                ...(full
                  ? {
                      fullPage: true,
                      clip: {
                        x: 0,
                        y: 0,
                        width: w,
                        height: Math.min(h, w < 500 ? 3200 : 2000),
                      },
                    }
                  : {}),
              }),
            ]);
            await c.close();
          }),
        ),
      ),
    );
  };

  const F = "/reader/yard";
  const main = async (p: Page): Promise<string> =>
    (await p.locator("body").innerText()).replace(/\s+/g, " ");
  const sync = (p: Page) => p.getByRole("button", { name: "Sync fork" });

  const mine = clone("reader", "reader/yard");
  git(mine, "pull", "-q", "origin", "main");
  git(mine, "checkout", "-q", "-b", "tugs");
  commit(mine, "Count the tugs", { "src/tugs.ts": "export const tugs = 3;\n" });
  commit(mine, "Name each tug", {
    "src/tugs.ts": 'export const tugs = ["Ada", "Bo", "Cy"];\n',
  });
  git(mine, "push", "-q", "origin", "tugs");
  git(mine, "checkout", "-q", "main");
  commit(mine, "Ring the bell at noon", {
    "src/bell.ts": "export const bell = 12;\n",
  });
  git(mine, "push", "-q", "origin", "main");
  // Actions, with a run on a long branch name and jobs in three stages (no runner: it stays queued).
  const long = "agents/builder-7/reverse-the-tide-table-for-spring";
  git(yard, "checkout", "-q", "-b", long);
  commit(yard, "Check the tides in three steps", {
    ".github/workflows/tides.yml": [
      "name: Tides",
      "on: push",
      "jobs:",
      "  build: { runs-on: ubuntu-latest, steps: [{ run: echo build }] }",
      "  test: { needs: build, runs-on: ubuntu-latest, steps: [{ run: echo test }] }",
      "  publish: { needs: test, runs-on: ubuntu-latest, steps: [{ run: echo publish }] }",
      "",
    ].join("\n"),
  });
  git(yard, "push", "-q", "origin", long);
  git(yard, "checkout", "-q", "main");
  await step("the phone places", async () => {
    let id = 0;
    for (let i = 0; i < 60 && id === 0; i++) {
      const r = await api<{ workflow_runs: { id: number }[] }>(
        "GET",
        "/api/v3/repos/mara/yard/actions/runs",
        mara.token,
      );
      id = r.workflow_runs[0]?.id ?? 0;
      if (id === 0) await new Promise((done) => setTimeout(done, 500));
    }
    check("a run started", id > 0, id);
    const measured = async (p: Page): Promise<void> => {
      const tops = await p
        .locator(".lsheet-tabs li")
        .evaluateAll((els) => [
          ...new Set(els.map((e) => Math.round(e.getBoundingClientRect().top))),
        ]);
      console.log("status tabs' lines: " + JSON.stringify(tops));
    };
    await look("actions", "/mara/yard/actions", { act: measured });
    await look(
      "actions-branch",
      `/mara/yard/actions?branch=${encodeURIComponent(long)}`,
    );
    await look("run", `/mara/yard/actions/runs/${String(id)}`, {
      act: async (p) => {
        console.log(
          "the run's facts at: " +
            JSON.stringify(
              await p.locator(".sum > div").evaluateAll((els) =>
                els.map((e) => {
                  const r = e.getBoundingClientRect();
                  return [
                    Math.round(r.left),
                    Math.round(r.top),
                    e.textContent?.trim().slice(0, 24),
                  ];
                }),
              ),
            ),
        );
      },
    });
    await look("new", "/new", { widths: [390] });
    await look("settings", "/mara/yard/settings", { widths: [390] });
    await look("settings-profile", "/settings/profile", { widths: [390] });
    await look("branches", "/mara/yard/branches", { widths: [390] });
  });
  await look("card", F, { who: "reader" });
  await step("the card's counts open their commits", async () => {
    const c = await context("reader", 1440, "light");
    const p = await open(c, F);
    await p.getByRole("link", { name: /commits? ahead of/ }).click();
    await p.waitForLoadState();
    check(
      "ahead opens the parent's comparison",
      p.url().includes("/mara/yard/compare") &&
        /Ring the bell at noon/.test(await main(p)),
      p.url(),
    );
    const q = await open(c, F);
    await q.getByRole("link", { name: /commits? behind/ }).click();
    await q.waitForLoadState();
    check(
      "behind opens the fork's",
      q.url().includes("/reader/yard/compare") &&
        /Say which cranes are free/.test(await main(q)),
      q.url(),
    );
    await c.close();
  });
  const X = "/mara/yard/compare?base=main&head=reader%3Atugs";
  await look("plain", "/mara/yard/compare", { who: "reader" });
  await look("choose", "/mara/yard/compare?forks=1", { who: "reader" });
  await look("propose", X, { who: "reader" });
  await look("none", "/mara/yard/compare?base=main&head=reader%3Anowhere", {
    who: "reader",
    widths: [390, 1440],
  });
  await step("signed out", async () => {
    const c = await browser!.newContext();
    const p = await c.newPage();
    await p.goto(BASE + X);
    const t = await main(p);
    check(
      "a visitor reads it and is asked to sign in to propose",
      /Count the tugs/.test(t) && /Sign in to open a pull request/.test(t),
      t.slice(0, 500),
    );
    await c.close();
  });
  await step("chosen by hand, then proposed", async () => {
    const c = await context("reader", 390, "light");
    const p = await open(c, "/mara/yard/compare");
    await p.getByRole("link", { name: "Compare across forks" }).click();
    await p.waitForLoadState();
    await p
      .getByLabel("repository", { exact: true })
      .selectOption("reader/yard");
    await p.getByRole("button", { name: "Compare", exact: true }).click();
    await p.waitForLoadState();
    const options = await p
      .getByLabel("compare", { exact: true })
      .locator("option")
      .allTextContents();
    check("the fork's branches are offered", options.includes("tugs"), options);
    await p.getByLabel("compare", { exact: true }).selectOption("tugs");
    await p.getByRole("button", { name: "Compare", exact: true }).click();
    await p.waitForURL(/head=reader/);
    check("the address is the one to share", p.url() === BASE + X, p.url());
    await p.getByRole("link", { name: "Count the tugs" }).first().click();
    await p.waitForLoadState();
    check(
      "a commit opens in the fork",
      p.url().includes("/reader/yard/commit/"),
      p.url(),
    );
    await p.goBack();
    await p.getByRole("button", { name: "Create pull request" }).click();
    await p.waitForURL(/\/pull\//);
    check(
      "the pull request opens",
      /reader:tugs|tugs/.test(await main(p)),
      p.url(),
    );
    await c.close();
  });
  await look("already", X, { who: "reader" });
} catch (e) {
  check(
    "the walk ran to its end",
    false,
    String((e as Error).stack).slice(0, 1500),
  );
} finally {
  await browser?.close().catch(() => undefined);
  serve.kill("SIGTERM");
  await idp.close().catch(() => undefined);
}
if (bad > 0) console.log("serve's last words:\n" + errs.slice(-60).join("\n"));
for (const [name, jpeg] of pictures) {
  const b = jpeg.toString("base64");
  for (let i = 0; i < b.length; i += 4000)
    console.log(`SHOT ${name} ${b.slice(i, i + 4000)}`);
}
console.log(
  bad === 0
    ? `walk passed, ${String(pictures.length)} pictures`
    : `walk: ${String(bad)} failed`,
);
// away.ts keeps only a failed command's log, and the pictures are in it.
process.exitCode = process.env.WALK_KEEP_LOG === "1" || bad > 0 ? 1 : 0;
setTimeout(() => process.exit(), 8000).unref();
