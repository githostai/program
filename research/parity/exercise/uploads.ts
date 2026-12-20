// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/uploads.ts. Used in run 50562208335, at main 2bbd1dd161.
// A parity check by use, not for main: the two refusals of uploading files from a repository's page, as
// worded since e55a24926e. A file over 25 MB is marked and Commit says why it waits; a file holding a githost
// token (mara's own, from the seed; the walk never prints it) is refused "(in the uploaded file)", and nothing
// is committed. Only on a repository it makes. For scripts/look.ts, on githost main 28f7da22618 or later.
import type { Walk } from "../look.ts";

export default async function walk(w: Walk): Promise<void> {
  const { page, base: B, check, shot } = w;
  page.setDefaultTimeout(60_000);
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  const api = async (method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    const r = await fetch(B + path, { method, headers: { authorization: `Bearer ${w.seed.token}`, "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const text = await r.text();
    try { return { status: r.status, json: JSON.parse(text) }; } catch { return { status: r.status, json: text.slice(0, 200) }; }
  };
  const says = async (): Promise<string> => (await page.locator("main").innerText()).replace(/\s+/g, " ").replaceAll(w.seed.token, "<token>");
  const me = String((await api("GET", "/api/v3/user")).json.login);
  const name = `uploads-${t}`, own = `${me}/${name}`;
  const made = await api("POST", "/api/v3/user/repos", { name, auto_init: true });
  check("made a repository", made.status === 201, made.status);
  const there = async (path: string): Promise<boolean> => (await api("GET", `/api/v3/repos/${own}/contents/${path}`)).status === 200;
  const commit = page.getByRole("button", { name: /^Commit/ });

  await page.goto(`${B}/${own}/upload?ref=main&path=`);
  await page.locator("#up-files").setInputFiles([
    { name: "big26.bin", mimeType: "application/octet-stream", buffer: Buffer.alloc(26 * 1024 * 1024, 1) },
    { name: "small.txt", mimeType: "text/plain", buffer: Buffer.from("small\n") },
  ]);
  await pause(1000);
  const big = await says();
  console.log("  over 25 MB it says:", big.slice(0, 600));
  check("over 25 MB: the page says so in e55a24926e's words", /big26\.bin is over the 25 MB the page takes per file\. Remove it, or push it with git\./.test(big), big.slice(0, 400));
  check("over 25 MB: Commit waits", await commit.isDisabled());
  await shot("upload-over-25", true);

  await page.goto(`${B}/${own}/upload?ref=main&path=`);
  await page.locator("#up-files").setInputFiles([{ name: "config.txt", mimeType: "text/plain", buffer: Buffer.from(`token = ${w.seed.token}\n`) }]);
  await pause(800);
  await commit.click();
  await page.getByText(/Secret scanning refused/).waitFor({ timeout: 60_000 }).catch(() => undefined);
  const refused = await says();
  console.log("  with a token it says:", refused.slice(0, 600));
  check("a token: refused, with the fragment reading \"(in the uploaded file)\"", /Secret scanning refused an upload: it holds a githost credential, and none of it was kept \(in the uploaded file\)/.test(refused), refused.slice(0, 400));
  check("a token: the garbled fragment is gone", !/object an uploaded/.test(refused));
  check("a token: nothing was committed", !(await there("config.txt")));
  await shot("upload-token-refused", true);
}
