// A repository's Deployments pages, used as people use them, by its owner and by a visitor.
// It starts its own githost and browser; pictures print as base64 lines starting `SHOT`.
//   node tests/ui/projects-lists-walk.ts
import { spawn } from "node:child_process";
import { randomBytes } from "node:crypto";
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
import { capture } from "./capture.ts";

const BASE = `http://127.0.0.1:${String(await servePort(""))}`;
const idp = await claimIdp(BASE, ["rhea", "tomas", "kit"]);
const code = randomBytes(24).toString("base64url");
const serve = spawn(process.execPath, ["scripts/serve-system.ts"], {
  cwd: new URL("../..", import.meta.url).pathname,
  env: {
    ...process.env,
    ...idp.env,
    PORT: new URL(BASE).port,
    ACCEPTANCE_TOKEN: `t${code}`,
    ADMIN_CLAIM: code,
  },
  stdio: ["ignore", "pipe", "pipe"],
});
const errs: string[] = [];
createInterface({ input: serve.stderr }).on("line", (l) => {
  errs.push(l);
});
const ready = await new Promise<boolean>((r) => {
  createInterface({ input: serve.stdout }).on("line", (l) => {
    if (l.includes("ready")) r(true);
  });
  serve.on("exit", () => {
    r(false);
  });
});
if (!ready) {
  console.log(errs.slice(-30).join("\n"));
  process.exit(1);
}

let bad = 0;
const check = (what: string, ok: boolean, saw?: unknown): void => {
  if (!ok) bad++;
  console.log(
    `${ok ? "ok   " : "FAIL "}${what}${saw === undefined ? "" : `  ${JSON.stringify(saw)}`}`,
  );
};
const shots: string[] = [];
let chrome: Browser | undefined;
const open: Page[] = [];

interface Person {
  readonly token: string;
  readonly session: string;
}

async function call<T>(
  who: Person,
  method: string,
  path: string,
  body?: unknown,
  tries = 8,
): Promise<T> {
  const r = await fetch(BASE + path, {
    method,
    headers: {
      authorization: `Bearer ${who.token}`,
      "content-type": "application/json",
    },
    ...(body === undefined ? {} : { body: JSON.stringify(body) }),
  });
  const t = await r.text();
  // Too much made in a minute: wait for the next one, as a person's script would be told to.
  if (r.status === 429 && tries > 0) {
    console.log(`note  429 at ${path}: waiting`);
    await new Promise((done) => setTimeout(done, 30_000));
    return call(who, method, path, body, tries - 1);
  }
  if (!r.ok)
    throw new Error(`${method} ${path} ${String(r.status)} ${t.slice(0, 300)}`);
  return (t === "" ? null : JSON.parse(t)) as T;
}

async function gql<T>(who: Person, query: string, i?: unknown): Promise<T> {
  const r = await call<{ data?: T; errors?: unknown }>(
    who,
    "POST",
    "/api/graphql",
    { query, variables: { i } },
  );
  if (r.errors !== undefined || r.data === undefined)
    throw new Error(`graphql ${JSON.stringify(r.errors)}`);
  return r.data;
}

try {
  const rhea = await claimFirstAdminSession(BASE, code, "rhea");
  const asAdmin: Person = { token: rhea.session, session: rhea.session };
  const person = async (login: string): Promise<Person> => {
    await call(asAdmin, "POST", "/api/v3/admin/users", { login });
    const { url } = await call<{ url: string }>(
      asAdmin,
      "POST",
      "/api/admin/signin/links",
      { login },
    );
    return signInByLink(BASE, url, login, login);
  };
  const tomas = await person("tomas");
  const kit = await person("kit");
  await call(rhea, "POST", "/api/orgs", { login: "tide" });
  for (const name of ["harbor", "charts"])
    await call(rhea, "POST", "/api/v3/orgs/tide/repos", {
      name,
      private: false,
      auto_init: true,
    });
  await call(rhea, "PATCH", "/api/v3/orgs/tide", {
    default_repository_permission: "read",
  }).catch((e: unknown) => {
    console.log(`note  base role: ${String(e).slice(0, 200)}`);
  });
  await call(rhea, "PUT", "/api/v3/orgs/tide/memberships/tomas", {
    role: "member",
  });
  for (let i = 0; i < 40; i++) {
    const joined = await call(
      tomas,
      "PATCH",
      "/api/v3/user/memberships/orgs/tide",
      { state: "active" },
    ).then(
      () => true,
      () => false,
    );
    if (joined) break;
    await new Promise((r) => setTimeout(r, 500));
  }

  const b = (chrome = await chromium.launch({ channel: "chrome" }));
  const signedIn = async (who?: Person): Promise<Page> => {
    const ctx: BrowserContext = await b.newContext({
      viewport: { width: 1440, height: 900 },
    });
    if (who !== undefined)
      await ctx.addCookies([
        { name: "githost_session", value: who.session, url: BASE },
      ]);
    const page = await ctx.newPage();
    page.setDefaultTimeout(20_000);
    page.on("pageerror", (e) => {
      check("no script error", false, e.message);
    });
    open.push(page);
    return page;
  };
  const shot = async (page: Page, name: string, full = true): Promise<void> => {
    shots.push(`${name} ${(await capture(page, { full })).toString("base64")}`);
  };
  /** The page at `path` at both widths, light and dark; nothing wider than the window. */
  const look = async (page: Page, path: string, name: string) => {
    for (const width of [390, 1440])
      for (const colorScheme of ["light", "dark"] as const) {
        await page.setViewportSize({
          width,
          height: width === 390 ? 844 : 900,
        });
        await page.emulateMedia({ colorScheme });
        await page.goto(BASE + path);
        if (colorScheme === "light") {
          const wide = await page.evaluate(
            () => document.documentElement.scrollWidth - window.innerWidth,
          );
          check(`${name} fits at ${String(width)}`, wide <= 0, wide);
        }
        await shot(page, `${name}-${String(width)}-${colorScheme}`);
      }
    await page.setViewportSize({ width: 1440, height: 900 });
    await page.emulateMedia({ colorScheme: "light" });
  };
  /** One picture of something open on the page, at one width and scheme. */
  const peek = async (
    page: Page,
    path: string,
    name: string,
    width: number,
    colorScheme: "light" | "dark",
    press: (p: Page) => Promise<void>,
  ) => {
    await page.setViewportSize({ width, height: width === 390 ? 844 : 900 });
    await page.emulateMedia({ colorScheme });
    await page.goto(BASE + path);
    await press(page);
    await page.waitForTimeout(400);
    await shot(page, name, false);
    await page.setViewportSize({ width: 1440, height: 900 });
    await page.emulateMedia({ colorScheme: "light" });
  };
  const own = await signedIn(rhea);
  // A new Project, with nothing in it yet; then its first item, and a filter that matches nothing.
  const LIST = "/orgs/tide/projects";
  await own.goto(BASE + LIST);
  await own
    .getByRole("button", { name: "New project", exact: true })
    .first()
    .click();
  await own.getByLabel("Project name").fill("Ferry season");
  await own
    .getByRole("button", { name: "Create project", exact: true })
    .click();
  await own.waitForURL(/projects\/\d+/);
  const first = new URL(own.url()).pathname;
  const words = await own.locator("main").innerText();
  check(
    "an empty Project says neither 0 items nor None",
    !/\b0 items\b|\bNone\b/.test(words) && words.includes("Add item"),
    words.slice(0, 300),
  );
  await look(own, first, "empty-project");
  await own.goto(BASE + first);
  const add = own.locator(".pj-add-tr").first();
  await add.getByText("Add item").first().click();
  await own.keyboard.type("Paint the pontoon");
  await own.keyboard.press("Enter");
  await own.getByText("Paint the pontoon").first().waitFor();
  await own.waitForTimeout(1000);
  check(
    "its first item brings the count back",
    (await own.locator(".pj-shown").innerText()).trim() === "1 item" &&
      (await own.locator(".pj-shown").isVisible()),
  );
  await shot(own, "first-item-1440-light");
  // Again from the keyboard alone, by each key that opens it.
  for (const [key, title] of [
    ["Enter", "Oil the winch"],
    ["Space", "Check the fenders"],
  ] as const) {
    await own.goto(BASE + first);
    await own.locator("[data-pj-add] > summary").first().focus();
    await own.keyboard.press(key);
    await own.keyboard.type(title);
    await own.keyboard.press("Enter");
    const there = await own
      .getByRole("link", { name: title, exact: true })
      .waitFor()
      .then(
        () => true,
        () => false,
      );
    check(`Add item opened with ${key} takes the whole title`, there);
  }
  await own.goto(`${BASE}${first}?filter=nothing-like-it`);
  check(
    "a filter that matches nothing says so",
    await own.getByText("No items match this filter").first().isVisible(),
  );
  await shot(own, "filter-none-1440-light");

  const PAGE = "/tide/harbor/deployments";
  const LOG = PAGE + "/activity_log";
  await own.goto(BASE + PAGE);
  check(
    "with none, it says so",
    (await own.getByText("No deployments yet").count()) === 1,
  );
  await look(own, PAGE, "none");

  const deploy = async (
    environment: string,
    states: readonly (readonly [string, string])[],
    more: Record<string, unknown> = {},
  ): Promise<void> => {
    const d = await call<{ id: number }>(
      rhea,
      "POST",
      "/api/v3/repos/tide/harbor/deployments",
      {
        ref: "main",
        environment,
        required_contexts: [],
        ...more,
      },
    );
    for (const [state, description] of states)
      await call(
        rhea,
        "POST",
        `/api/v3/repos/tide/harbor/deployments/${String(d.id)}/statuses`,
        {
          state,
          description,
          ...(environment === "docs"
            ? {}
            : {
                environment_url: "https://harbor.example/" + environment,
                log_url: "https://ci.example/runs/" + String(d.id),
              }),
        },
      );
  };
  for (let i = 0; i < 22; i++)
    await deploy("production", [["success", ""]], {
      description: `Nightly ${String(i + 1)}`,
    });
  await deploy(
    "staging",
    [
      ["in_progress", ""],
      [
        "failure",
        "The health check timed out after five minutes, and the last good version is still being served",
      ],
    ],
    { description: "Tide alerts by text" },
  );
  await deploy("canary", [
    ["in_progress", "Copying the charts to each region"],
  ]);
  await deploy("docs", []);
  await deploy(
    "preview/a-branch-with-a-very-long-name-that-someone-typed-while-thinking",
    [
      ["success", ""],
      ["inactive", ""],
    ],
    { transient_environment: true },
  );
  await deploy("production", [["success", "Serving every berth"]], {
    description: "Berth booking from a phone",
    task: "deploy:migrations",
  });

  await own.goto(`${BASE}/tide/harbor`);
  const way = own.getByRole("link", { name: "Deployments" });
  console.log(
    `note  links to Deployments on the repository's first page: ${String(await way.count())}, seen ${String(
      await way
        .first()
        .isVisible()
        .catch(() => false),
    )}`,
  );
  await shot(own, "repo-1440-light", false);

  await own.goto(BASE + PAGE);
  console.log(
    `note  ${(await own.locator("main").innerText()).replace(/\s*\n\s*/g, " | ").slice(0, 1200)}`,
  );
  check(
    "a preview taken down has no link to where it was, and production has",
    (await own
      .locator('main a[href^="https://harbor.example/preview"]')
      .count()) === 0 &&
      (await own
        .locator('main a[href="https://harbor.example/production"]')
        .count()) === 1,
  );
  await own
    .locator("main")
    .getByRole("link", { name: "staging failed", exact: true })
    .click();
  await own.waitForURL(/environments_filter=staging/);
  check(
    "the first line leads to what failed",
    (await own.locator("main tbody tr").first().innerText())
      .trimStart()
      .startsWith("Tide alerts by text"),
    await own.locator("main tbody tr").first().innerText(),
  );
  await look(own, PAGE, "environments");
  await look(own, LOG, "log");
  await own.goto(BASE + PAGE);
  await own
    .locator("main")
    .getByRole("link", { name: "production", exact: true })
    .first()
    .click();
  await own.waitForURL(/environments_filter=production/);
  await shot(own, "production-1440-light");
  check(
    "an environment lists its own alone",
    (await own.locator("main tbody tr").count()) === 20,
    await own.locator("main tbody tr").count(),
  );
  await own.getByRole("link", { name: /older/i }).first().click();
  await own.waitForURL(/before=/);
  check(
    "and the older ones after them",
    (await own.locator("main tbody tr").count()) === 3 &&
      own.url().includes("environments_filter=production"),
    own.url(),
  );
  const visitor = await signedIn();
  await visitor.setViewportSize({ width: 390, height: 844 });
  const r = await visitor.goto(BASE + PAGE);
  check(
    "a visitor reads a public repository's",
    r?.status() === 200 && (await visitor.getByText("canary").count()) >= 1,
    r?.status(),
  );
  await shot(visitor, "visitor-390-light");
} catch (e) {
  bad++;
  console.log(`STOPPED ${String((e as Error).stack).slice(0, 900)}`);
  for (const p of open)
    console.log(
      `STOPPED at ${p.url()} ${(
        await p
          .locator("main")
          .innerText({ timeout: 2000 })
          .catch(() => "")
      )
        .slice(0, 500)
        .replace(/\n+/g, " | ")}`,
    );
} finally {
  await chrome?.close().catch(() => undefined);
  serve.kill("SIGTERM");
  await idp.close().catch(() => undefined);
}
for (const s of shots) {
  const [name = "", data = ""] = s.split(" ");
  for (let i = 0; i < data.length; i += 4000)
    console.log(`SHOT ${name} ${data.slice(i, i + 4000)}`);
}
console.log(bad === 0 ? "walk passed" : `walk: ${String(bad)} failed`);
process.exitCode = bad === 0 ? 0 : 1;
setTimeout(() => process.exit(), 8000).unref();
