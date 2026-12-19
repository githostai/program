// The repository pages as someone on a phone uses them: read a long file, find its history, then read,
// comment on and review a pull request, on a githost of its own with made-up content. It measures what
// gets in the way (what's above the content, what scrolls sideways, what's too small to press, what's
// cut short) and takes a picture of each screen at 390. The pictures go into the log as SHOT lines.
//
//   node tests/ui/phone-walk.ts      (after pnpm build)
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
  await api("POST", "/api/v3/user/repos", mara.token, {
    name: "yard",
    private: false,
    description: "Berths, cranes and tugs: booking for one small harbor",
  });
  const yard = clone("mara", "mara/yard");
  // A long file with long lines, as real code has.
  const booking = (tide: string): string =>
    [
      "// Bookings for the yard: who lies where, and when the tide lets them in.",
      'import { tideAt, type Tide } from "./tides";',
      "",
      ...Array.from({ length: 45 }, (_, i) =>
        [
          `/** Whether berth ${String(i + 1)} can take a boat of this length and draft at the hour it asks for. */`,
          `export function berth${String(i + 1)}Takes(boat: { length: number; draft: number; name: string }, hour: number): boolean {`,
          `  const tide: Tide = tideAt(${i === 20 ? tide : "hour"}, { harbor: "yard", berth: ${String(i + 1)}, datum: "lowest-astronomical" });`,
          `  if (boat.length > ${String(8 + (i % 9))}) return false;`,
          "  return tide.depth - boat.draft > 0.5;",
          "}",
          "",
        ].join("\n"),
      ),
    ].join("\n");
  commit(yard, "Start the yard", {
    "README.md": "# Yard\n\nBooking for berths, cranes and tugs.\n",
    "src/bookings/availability/berths-by-length-and-draft.ts": booking("hour"),
    "src/tides.ts":
      "export interface Tide { depth: number }\nexport const tideAt = (hour: number, at: object): Tide => ({ depth: 3 + Math.sin(hour) });\n",
    "docs/berths.md": "# Berths\n\nTwelve of them, by length.\n",
  });
  commit(yard, "Say which cranes are free, and when the next one will be", {
    "src/cranes.ts": "export const cranes = 4;\n",
  });
  git(yard, "push", "-q", "origin", "main");
  git(yard, "checkout", "-q", "-b", "reader/count-the-tide-an-hour-ahead");
  commit(
    yard,
    "Ask for the tide an hour ahead, when the boat will really arrive",
    {
      "src/bookings/availability/berths-by-length-and-draft.ts":
        booking("hour + 1"),
      "src/tides.ts":
        "export interface Tide {\n  depth: number;\n}\n/** The tide at `hour`, at one berth of one harbor. */\nexport const tideAt = (hour: number, at: { harbor: string; berth: number; datum: string }): Tide => ({ depth: 3 + Math.sin(hour) + at.berth / 100 });\n",
      "docs/berths.md":
        "# Berths\n\nTwelve of them, by length and draft. A boat asks for an hour, and is told whether the water will be deep enough when it gets there.\n",
    },
  );
  git(yard, "push", "-q", "origin", "reader/count-the-tide-an-hour-ahead");
  const pr = await api<{ number: number }>(
    "POST",
    "/api/v3/repos/mara/yard/pulls",
    mara.token,
    {
      title: "Ask for the tide an hour ahead, when the boat will really arrive",
      head: "reader/count-the-tide-an-hour-ahead",
      base: "main",
      body: "A boat that books for noon arrives at one. Berth 21 was checked against the wrong water.\n\nOnly that berth changes for now.",
    },
  );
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
      act?: (p: Page, width: number) => Promise<void>;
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
            await opts.act?.(page, w);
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

  /** What gets in a phone's way on the page as it stands. */
  const measure = async (name: string, p: Page): Promise<void> => {
    const m = await p.evaluate(() => {
      const seen = (e: Element): boolean => {
        const r = e.getBoundingClientRect();
        return (
          r.width > 0 &&
          r.height > 0 &&
          getComputedStyle(e).visibility !== "hidden"
        );
      };
      const named = (e: Element): string =>
        (e.getAttribute("aria-label") ?? e.textContent ?? "")
          .replace(/\s+/g, " ")
          .trim()
          .slice(0, 40);
      const small = [
        ...document.querySelectorAll(
          "main a, main button, main summary, main select, main input:not([type=hidden])",
        ),
      ]
        .filter(seen)
        .filter((e) => getComputedStyle(e).display !== "inline")
        .map((e) => ({ e, r: e.getBoundingClientRect() }))
        .filter(({ r }) => r.width < 24 || r.height < 24)
        .map(
          ({ e, r }) =>
            `${e.tagName.toLowerCase()} ${named(e)} ${String(Math.round(r.width))}x${String(Math.round(r.height))}`,
        );
      const cut = [...document.querySelectorAll("main *")]
        .filter(seen)
        .filter(
          (e) =>
            getComputedStyle(e).textOverflow === "ellipsis" &&
            e.scrollWidth > e.clientWidth + 1,
        )
        .map(named);
      const sideways = [...document.querySelectorAll("main *")]
        .filter(seen)
        .filter(
          (e) =>
            /auto|scroll/.test(getComputedStyle(e).overflowX) &&
            e.scrollWidth > e.clientWidth + 1,
        )
        .map(
          (e) =>
            `${e.tagName.toLowerCase()}.${String(e.className).split(" ")[0] ?? ""} ${String(e.scrollWidth)}/${String(e.clientWidth)}`,
        );
      const code = document.querySelector(
        ".diff-tree, table.code, .code, [id^=L1], .files table, pre",
      );
      return {
        height: document.documentElement.scrollHeight,
        firstCode:
          code === null
            ? null
            : Math.round(code.getBoundingClientRect().top + scrollY),
        stuck: [...document.querySelectorAll("body *")]
          .filter(seen)
          .filter((e) => /sticky|fixed/.test(getComputedStyle(e).position))
          .map(
            (e) =>
              `${String(e.className).slice(0, 30)} ${String(Math.round(e.getBoundingClientRect().height))}`,
          )
          .slice(0, 8),
        small: [...new Set(small)].slice(0, 15),
        cut: [...new Set(cut)].slice(0, 10),
        sideways: [...new Set(sideways)].slice(0, 8),
      };
    });
    console.log(`MEASURE ${name} ${JSON.stringify(m)}`);
  };
  /** The screen as it is: what's in view, not the whole page. */
  const snap = async (name: string, p: Page): Promise<void> => {
    await p.waitForTimeout(400);
    await measure(name, p);
    pictures.push([name, await p.screenshot({ type: "jpeg", quality: 60 })]);
  };
  const R = "/mara/yard";
  const LONG = "src/bookings/availability/berths-by-length-and-draft.ts";
  const at = (page: string, path: string): string =>
    `${R}/${page}?${String(new URLSearchParams({ ref: "main", path }))}`;
  const P = `${R}/pull/${String(pr.number)}`;

  // ---- Every page whole, as it's scrolled through.
  for (const [name, path] of [
    ["overview", R],
    ["code", `${R}/tree?ref=main`],
    ["folder", at("tree", "src/bookings/availability")],
    ["file", at("blob", LONG)],
    ["blame", at("blame", LONG)],
    ["commits", `${R}/commits`],
    ["branches", `${R}/branches`],
    ["pulls", `${R}/pulls`],
    ["pull", P],
    ["pull-commits", `${P}/commits`],
    ["pull-files", `${P}/files`],
  ] as const)
    await look(name, path, {
      who: "reader",
      // The pages changed for a phone are looked at on a desktop too, which shouldn't change.
      widths: ["file", "blame", "branches", "pull-files"].includes(name)
        ? [390, 1440]
        : [390],
      act: (p, w) => measure(`${name}-${String(w)}`, p),
    });

  // ---- Reading: from the front page to a line in a deep file, its blame and its history, by pressing.
  await step("read a file", async () => {
    const c = await context("reader", 390, "light");
    const p = await open(c, `${R}/tree?ref=main`);
    for (const folder of ["src", "bookings", "availability"]) {
      const l = p
        .locator("main")
        .getByRole("link", { name: new RegExp(`^${folder}`) })
        .first();
      if ((await l.count()) === 0) break;
      // Pressed, and the next page loaded: the old one's load state answered at once before.
      const was = p.url();
      await Promise.all([p.waitForURL((u) => u.href !== was), l.tap()]);
      await p.waitForLoadState();
      console.log(`AT ${p.url().replace(BASE, "")}`);
    }
    await p
      .locator("main")
      .getByRole("link", { name: /berths-by-length/ })
      .first()
      .tap();
    await p.waitForURL(/blob/);
    await p.waitForLoadState();
    await snap("read-1-top", p);
    await p.evaluate(() => {
      scrollTo(0, 2400);
    });
    await snap("read-2-scrolled", p);
    await p.goto(`${BASE}${at("blob", LONG)}#L150`);
    await snap("read-3-line", p);
    await c.close();
  });

  // ---- Reviewing: the files, a comment on a line, and the review sent.
  await step("review a pull request", async () => {
    const c = await context("reader", 390, "light");
    const p = await open(c, `${P}/files`);
    await snap("review-1-top", p);
    await p.evaluate(() => {
      document.querySelector("section.files")?.scrollIntoView();
    });
    await snap("review-2-files", p);
    const target = p
      .locator("section.files")
      .getByRole("link", { name: /^Comment on new line/ })
      .first();
    await target.scrollIntoViewIfNeeded();
    const box = await target.boundingBox();
    console.log(`COMMENT CONTROL BOX ${JSON.stringify(box)}`);
    await target.tap();
    await snap("review-3-comment-open", p);
    const words = p.locator("section.files textarea:visible").first();
    await words.fill(
      "Does berth 21 need the same at low water? It floods last.",
    );
    await snap("review-4-comment-written", p);
    await p.getByRole("button", { name: "Start a review" }).tap();
    await p.waitForLoadState();
    await snap("review-5-comment-kept", p);
    const finish = p
      .getByRole("heading", { name: /Finish your review|Review/ })
      .last();
    await finish.scrollIntoViewIfNeeded();
    await snap("review-6-finish", p);
    await c.close();
  });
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
