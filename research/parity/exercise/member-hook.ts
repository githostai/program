// Runs from githost's scripts/parity-walks/ (its imports are relative to there): node scripts/look.ts --walk scripts/parity-walks/member-hook.ts. Used in run 50562208335, at main 2bbd1dd161.
// A parity check by use, not for main: a mod hearing `member` (events-log, githost main 2bbd1dd161). mara makes
// two public repositories, each with a .githost/register.ts and an issue its hooks comment on:
//   hears   `permissions: { contents: "write", issues: "write" }`, a `member` hook with `from: "anyone"`,
//           and one without it;
//   deaf    `permissions: { issues: "write" }`, a `member` hook with `from: "anyone"`.
// In each, ines is added as a collaborator (and accepts), her role is changed, and she's removed. Only
// the first repository's `from: "anyone"` hook should hear each, as added, edited and removed; the others none.
// What's heard: `push-hooks` runs with event "member", and the hooks' own comments. For scripts/look.ts.
import { signInByLink } from "../../tests/signin/claim.ts";
import type { Walk } from "../look.ts";

export default async function walk(w: Walk): Promise<void> {
  const { base: B, check, seed } = w;
  const t = Date.now().toString(36);
  const pause = (ms: number): Promise<void> => new Promise((r) => setTimeout(r, ms));
  const api = async (token: string, method: string, path: string, body?: unknown): Promise<{ status: number; json: any }> => {
    if (method !== "GET") await pause(600);
    const r = await fetch(B + path, { method, headers: { authorization: `Bearer ${token}`, "content-type": "application/json" }, ...(body === undefined ? {} : { body: JSON.stringify(body) }) });
    const text = await r.text();
    try { return { status: r.status, json: JSON.parse(text) }; } catch { return { status: r.status, json: text.slice(0, 300) }; }
  };
  const b64 = (s: string): string => Buffer.from(s).toString("base64");
  const mara = seed.token;

  await api(mara, "POST", "/api/principals", { name: "ines", kind: "user", token: false });
  const link = await api(seed.session, "POST", "/api/admin/signin/links", { login: "ines" });
  const ines = await signInByLink(B, String(link.json?.url), "ines", "ines");

  const hook = (name: string, from: boolean): string =>
    `  on("member", ${from ? '{ from: "anyone" }, ' : ""}function ${name}($, e) {\n` +
    `    $.comment({ issue: 1 }, \`${name} heard \${e.action} \${e.member?.login} \${JSON.stringify(e.changes ?? null)}\`);\n  });\n`;
  const repos = {
    hears: `export const permissions = { contents: "write", issues: "write" };\n\nexport function register(on) {\n${hook("fromAnyone", true)}${hook("fromWriters", false)}}\n`,
    deaf: `export const permissions = { issues: "write" };\n\nexport function register(on) {\n${hook("noContents", true)}}\n`,
  };
  for (const [kind, file] of Object.entries(repos)) {
    console.log(`\n## ${kind}`);
    const name = `member-${kind}-${t}`, R = `/api/v3/repos/mara/${name}`;
    const made = await api(mara, "POST", "/api/v3/user/repos", { name, auto_init: true, private: false });
    check(`${kind}: made a public repository`, made.status === 201, made.status);
    const issue = await api(mara, "POST", `${R}/issues`, { title: "Hooks comment here", body: "x" });
    check(`${kind}: issue 1 to comment on`, issue.json?.number === 1, [issue.status, issue.json?.number]);
    const put = await api(mara, "PUT", `${R}/contents/.githost/register.ts`, { message: "A member hook", content: b64(file) });
    check(`${kind}: register.ts committed`, put.status === 201, [put.status, put.json?.message]);
    await pause(3000);
    const reg = await api(mara, "GET", `${R}/push-hooks?per_page=30`);
    console.log(`${kind}: registration`, JSON.stringify({ hooks: reg.json?.registration?.hooks?.map((h: any) => [h.name, h.event, h.from]), permissions: reg.json?.registration?.permissions }));

    const add = await api(mara, "PUT", `${R}/collaborators/ines`, { permission: "push" });
    console.log(`${kind}: add ines`, add.status, JSON.stringify(add.json).slice(0, 200));
    if (add.status === 201) {
      const inv = await api(ines.token, "GET", "/api/v3/user/repository_invitations");
      const id = (Array.isArray(inv.json) ? inv.json : []).find((i: any) => i.repository?.name === name)?.id;
      const acc = id === undefined ? { status: 0 } : await api(ines.token, "PATCH", `/api/v3/user/repository_invitations/${id}`);
      check(`${kind}: ines accepts`, acc.status === 204, [acc.status, id]);
    }
    await pause(4000);
    const edit = await api(mara, "PUT", `${R}/collaborators/ines`, { permission: "triage" });
    console.log(`${kind}: change ines's role`, edit.status);
    await pause(4000);
    const del = await api(mara, "DELETE", `${R}/collaborators/ines`);
    check(`${kind}: ines removed`, del.status === 204, del.status);

    let runs: any[] = [], said: string[] = [];
    for (let i = 0; i < 20; i++) {
      await pause(2000);
      runs = ((await api(mara, "GET", `${R}/push-hooks?per_page=100`)).json?.runs ?? []).filter((r: any) => r.event === "member");
      said = ((await api(mara, "GET", `${R}/issues/1/comments`)).json ?? []).map((c: any) => String(c.body));
      if (kind === "hears" ? said.length >= 3 : i >= 8) break;
    }
    console.log(`${kind}: member runs`, JSON.stringify(runs.map((r: any) => [r.hook, r.outcome, r.message])));
    console.log(`${kind}: comments`, JSON.stringify(said));
    const heard = (hookName: string, action: string): boolean => said.some((s) => s.startsWith(`${hookName} heard ${action} ines`));
    if (kind === "hears") {
      for (const action of ["added", "edited", "removed"])
        check(`hears: from "anyone" with contents: write hears ${action}`, heard("fromAnyone", action), said);
      check("hears: the hook without from: \"anyone\" hears none", !said.some((s) => s.startsWith("fromWriters")) && !runs.some((r: any) => r.hook === "fromWriters"), runs.map((r: any) => r.hook));
      check("hears: three member runs, each passed", runs.filter((r: any) => r.hook === "fromAnyone" && r.outcome === "pass").length === 3, runs.map((r: any) => [r.hook, r.outcome]));
    } else {
      check("deaf: without contents: write, from \"anyone\" hears none", said.length === 0 && runs.length === 0, { said, runs: runs.map((r: any) => [r.hook, r.outcome]) });
    }
    // Who may see these runs: signed out, the list leaves member runs out.
    const out = await fetch(`${B}${R}/push-hooks?per_page=100`);
    const outRuns = ((await out.json().catch(() => ({}))) as any)?.runs ?? [];
    check(`${kind}: signed out, no member run is listed`, !outRuns.some((r: any) => r.event === "member"), [out.status, outRuns.length]);
  }
}
