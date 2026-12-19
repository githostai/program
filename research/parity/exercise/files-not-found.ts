/**
 * Does a public pull request's files page ever answer "Not found", signed out? (githost/program#485)
 *
 *   NODE_USE_ENV_PROXY=1 node research/parity/exercise/files-not-found.ts [loads, 150 by default]
 *
 * Reads githost.ai only, one page every 1.5 s, which stays under the 60 a minute anyone signed out gets.
 * At 8d25f8a91b, 4 of about 110 loads answered 404, and 200 a moment later: #152's and #144's files, and
 * #144's with ?w=1 twice. At that rate, 150 loads with none would happen by chance about 1 time in 250.
 * At ca9194318a, with the fix for it, 150 of 150 loaded.
 */
const base = "https://githost.ai";
const pulls = [152, 150, 149, 145, 144];
const queries = ["", "?diff=unified", "?diff=split", "?w=1"];
const loads = Number(process.argv[2] ?? 150);

const meta = (await (await fetch(`${base}/api/v3/meta`)).json()) as { githost_version?: string };
console.log(`githost.ai at ${meta.githost_version}, ${loads} loads`);

let bad = 0;
for (let i = 0; i < loads; i++) {
  const path = `/githost/githost/pull/${pulls[i % pulls.length]}/files${queries[Math.floor(i / pulls.length) % queries.length]}`;
  const started = Date.now();
  let seen: string;
  try {
    const response = await fetch(base + path);
    const text = await response.text();
    const whole = text.trimEnd().endsWith("</html>");
    seen = response.status === 200 && whole ? "" : `${response.status}${whole ? "" : ", cut short"} ray ${response.headers.get("cf-ray")}`;
  } catch (error) {
    seen = `no answer: ${error instanceof Error ? error.message : String(error)}`;
  }
  if (seen !== "") {
    bad++;
    console.log(`${new Date(started).toISOString()} ${path}: ${seen}, ${Date.now() - started} ms`);
  }
  await new Promise((done) => setTimeout(done, 1500));
}
console.log(`${bad} of ${loads} didn't load`);
process.exitCode = bad === 0 ? 0 : 1;
