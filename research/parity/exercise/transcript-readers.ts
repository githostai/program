// Who reads a session's transcript, over MCP's `transcript` (and its `save`) and REST: main 2fe98c8c8e or
// later (docs/api/runners.md, Transcripts). ines owns a public repository, a lead with a report, a second lead,
// and an agent of her own. This script plays the runner and uploads each transcript, a marker in it. The agent,
// its lead and ines read it. A stranger (rhea), someone signed out, ines's fine-grained token and the second
// lead are answered as for a session that isn't there. Then ines hands an agent she made to the second lead, and the
// second lead adopts ines's own agent: it reads the sessions started from then on, and none from before.
// Tokens for ines and rhea come first (agent-kit.ts). `NAME=` names the run.
import { execFileSync } from "node:child_process";
import { mkdtempSync, readFileSync, rmSync } from "node:fs";
import { join } from "node:path";
import { B, check, done, keep, part, rest, say, short, tokenOf, tool } from "./agent-kit.ts";

const N = process.env.NAME ?? `pf-tr-${Math.floor(Date.now() / 1000) % 100000}`;
const R = `ines/${N}`, lead = `${N}-lead`, other = `${N}-other`, rep = `${N}-report`, own = `${N}-own`, moved = `${N}-moved`, narrow = `${N}-narrow`;
let token = "", runner = "", narrowId = "";
const run = async (method: string, path: string, body?: unknown, raw = false) => {
  const r = await fetch(`${B}/api/runner${path}`, { method, headers: { authorization: `Bearer ${token}`, "content-type": raw ? "application/octet-stream" : "application/json" }, ...(body === undefined ? {} : { body: raw ? String(body) : JSON.stringify(body) }) });
  const t = await r.text();
  let json: any = t;
  try { json = JSON.parse(t); } catch { /* text */ }
  return { status: r.status, json };
};
let live: { session: string; agent: string; state: string; native_id: string }[] = [];
const report = () => run("POST", "/report", { sessions: live, folders: [], disk_free: 100_000_000_000, budgets: true });

const lines = (mark: string) => `${JSON.stringify({ type: "user", text: `Begin ${mark}.` })}\n${JSON.stringify({ type: "assistant", text: `Done ${mark}.` })}\n`;
/** A session of `agent`, started by `by`, with a transcript holding `mark`, then ended. */
const session = async (by: string, agent: string, mark: string) => {
  const s = await tool(by, "start_agent", { agent: `ines/${agent}`, runner, goal: { repo: R, number: 1 }, message: "Begin." }, 160);
  if (s.error) throw new Error(s.text);
  const job = (await run("POST", "/jobs/take", { wait: 8 })).json?.job;
  if (job == null) throw new Error("the runner was given no job");
  const entry = { session: String(job.session), agent: `ines/${agent}`, state: "running", native_id: `native-${mark}` };
  await run("POST", `/jobs/${job.id}/ack`, { ok: true, native_id: entry.native_id });
  live.push(entry);
  await report();
  const up = await run("PUT", `/sessions/${entry.session}/transcript?offset=0&final=1`, lines(mark), true);
  check(`${agent}: a ${job.kind} job, and its transcript is taken`, up.status === 200, { status: up.status, said: up.json });
  await tool(by, "cancel_session", { agent: `ines/${agent}` }, 120);
  const stop = (await run("POST", "/jobs/take", { wait: 8 })).json?.job;
  if (stop != null) await run("POST", `/jobs/${stop.id}/ack`, { ok: true, kept: [] });
  entry.state = "ended";
  await report();
  live = live.filter((x) => x !== entry);
  return entry.session;
};

const path = (agent: string, id: string, end = "transcript") => `/api/v3/users/ines/${agent}/sessions/${id}/${end}`;
const reads = async (who: string, agent: string, id: string, mark: string, label = who) => {
  const m = await tool(who, "transcript", { agent: `ines/${agent}`, session: id }, 120);
  const h = await rest(who, "GET", path(agent, id));
  const body = typeof h.json === "string" ? h.json : JSON.stringify(h.json);
  check(`${label} reads it, over MCP and REST`, !m.error && m.text.includes(mark) && h.status === 200 && body === lines(mark), { mcp: !m.error, rest: h.status, same_bytes: body === lines(mark) });
};
/** Refused like a session that isn't there: the same status and words, over the page, the download and MCP. */
const refused = async (who: string | null, agent: string, id: string, mark: string, label = who ?? "signed out") => {
  const none = "0".repeat(id.length);
  for (const end of ["transcript", "transcript.jsonl"]) {
    const h = await rest(who, "GET", path(agent, id, end)), z = await rest(who, "GET", path(agent, none, end));
    const a = JSON.stringify(h.json), b = JSON.stringify(z.json);
    check(`${label} doesn't read it (${end}), and is told what a missing session says`, h.status >= 400 && h.status === z.status && a.replaceAll(id, none) === b && !a.includes(mark), { status: h.status, missing: z.status, said: short(h.json?.message ?? h.json, 120) });
  }
  if (who === null) return;
  for (const save of [false, true]) {
    const m = await tool(who, "transcript", { agent: `ines/${agent}`, session: id, save }, 160);
    check(`${label} gets nothing of it from MCP${save ? "'s save" : ""}`, !`${m.text}${JSON.stringify(m.data)}`.includes(mark) && (m.error || save), short(m.text, 160));
  }
};
/** MCP's save, its command run by bash as `who`, whose token is in the environment only. */
const saved = async (by: string, who: string, agent: string, id: string) => {
  const m = await tool(by, "transcript", { agent: `ines/${agent}`, session: id, save: true }, 160);
  const d = m.data as any, dir = mkdtempSync(join(process.env.TMPDIR!, "save-"));
  try {
    const out = execFileSync("bash", ["-c", String(d.command)], { cwd: dir, encoding: "utf8", timeout: 200_000, env: { PATH: process.env.PATH, GITHOST_TOKEN: tokenOf(who) } });
    let got = "";
    try { got = readFileSync(join(dir, String(d.file)), "utf8"); } catch { /* nothing saved */ }
    const clean = [tokenOf(by), tokenOf(who)].every((t) => !JSON.stringify(m).includes(t)) && !/[?&](key|token)=/.test(String(d.url));
    return { out: out.trim(), got, clean };
  } finally { rmSync(dir, { recursive: true, force: true }); }
};

let first = "", mine = "";
await part("setup", async () => {
  check("made a public repository", (await rest("ines", "POST", "/api/v3/user/repos", { name: N, private: false, auto_init: true })).status === 201);
  await rest("ines", "POST", `/api/v3/repos/${R}/issues`, { title: "Something to do" });
  const W = { contents: "write", issues: "write" };
  for (const [by, name, permissions] of [["ines", lead, { ...W, agents: "write" }], ["ines", other, { ...W, agents: "write" }], ["ines", own, W]] as const) {
    const a = await rest(by, "POST", "/api/v3/user/agents", { name, grant: { permissions, repositories: [R] } });
    check(`${by} made ${name}`, a.status === 201, a.status === 201 ? undefined : a.json);
    keep(name, a.json.token?.token ?? a.json.token);
    await rest("ines", "PUT", `/api/v3/repos/${R}/collaborators/ines/${name}`, { permission: "push" });
    await rest("ines", "POST", `/api/v3/users/ines/${name}/budget`, { amount_usd: 10 });
  }
  const p = await rest(lead, "POST", "/api/v3/user/agents", { name: rep, grant: { permissions: W, repositories: [R] } });
  check(`${lead} made ${rep}`, p.status === 201, p.status === 201 ? undefined : p.json);
  keep(rep, p.json.token?.token ?? p.json.token);
  await rest(lead, "POST", `/api/v3/users/ines/${rep}/budget`, { amount_usd: 1 });
  const t = await rest("ines", "POST", "/api/v3/user/tokens", { name: narrow, permissions: { issues: "read", contents: "read" }, repositories: [R] });
  check("made ines a fine-grained token", t.status === 201, t.status);
  keep(narrow, t.json.token); narrowId = t.json.id;
  const r = await rest("ines", "POST", "/api/v3/user/runners", { name: N, capacity: 4 });
  token = r.json.token?.token ?? r.json.token; runner = String(r.json.runner?.id ?? r.json.id);
  check("the runner reports", (await report()).status < 300);
  // A computer's list says which agents may start something there (main from 2026-12-19): the two leads.
  for (const who of [lead, other]) check(`ines adds ${who} to her computer's list`, (await rest("ines", "PUT", `/api/v3/user/runners/${runner}/allowed/ines%2F${who}`)).status < 300);
});

await part("a report's session", async () => {
  first = await session(lead, rep, "marker-first");
  await reads(rep, rep, first, "marker-first", "the agent itself");
  await reads(lead, rep, first, "marker-first", "its lead");
  await reads("ines", rep, first, "marker-first", "its person");
  await refused("rhea", rep, first, "marker-first");
  await refused(null, rep, first, "marker-first");
  await refused(narrow, rep, first, "marker-first", "ines's fine-grained token");
  await refused(other, rep, first, "marker-first", "a lead outside its chain");
});

await part("save", async () => {
  const a = await saved("ines", "ines", rep, first);
  check("ines runs save's command: the file is the transcript, byte for byte", a.got === lines("marker-first"), { out: a.out, bytes: a.got.length });
  check("what save answers holds no token and no keyed link", a.clean);
  const b = await saved("ines", "rhea", rep, first);
  check("the same command run as rhea saves nothing of it", !b.got.includes("marker-first") && /HTTP 404/.test(b.out), { out: b.out, got: short(b.got, 120) });
});

await part("handed to another lead", async () => {
  // Only one's own direct reports are handed on (since d4756be55a): ines hands an agent she made to her second lead.
  const m = await rest("ines", "POST", "/api/v3/user/agents", { name: moved, grant: { permissions: { contents: "write", issues: "write" }, repositories: [R] } });
  check(`ines made ${moved}`, m.status === 201, m.status);
  keep(moved, m.json.token?.token ?? m.json.token);
  await rest("ines", "POST", `/api/v3/users/ines/${moved}/budget`, { amount_usd: 1 });
  const before = await session("ines", moved, "marker-before");
  await refused(other, moved, before, "marker-before", "the second lead, before it's handed over");
  const h = await tool("ines", "reassign", { agent: `ines/${moved}`, to: `ines/${other}` }, 200);
  check("ines hands it to the second lead", !h.error, h.text);
  await new Promise((r) => setTimeout(r, 8000));
  await refused(other, moved, before, "marker-before", "its new lead, the session from before");
  await reads("ines", moved, before, "marker-before", "its person, still");
  const second = await session(other, moved, "marker-second");
  await reads(other, moved, second, "marker-second", "its new lead, a session since");
  await refused(lead, moved, second, "marker-second", "a lead outside its chain, a session since");
  await reads("ines", moved, second, "marker-second", "its person, the session since");
});

await part("adopted", async () => {
  mine = await session("ines", own, "marker-own");
  await refused(other, own, mine, "marker-own", "a lead, before adopting it");
  const a = await tool(other, "adopt", { agent: `ines/${own}` }, 200);
  check("the second lead adopts ines's own agent", !a.error);
  await new Promise((r) => setTimeout(r, 8000));
  await refused(other, own, mine, "marker-own", "whoever adopted it, the session from before");
  const since = await session(other, own, "marker-since");
  await reads(other, own, since, "marker-since", "whoever adopted it, a session since");
  await reads("ines", own, mine, "marker-own", "its person, still");
});

await part("leave nothing running", async () => {
  for (const a of [rep, own, moved, lead, other]) await tool("ines", "retire_agent", { agent: `ines/${a}` }, 100);
  if (narrowId !== "") await rest("ines", "DELETE", `/api/v3/user/tokens/${narrowId}`);
  say("  runner removed:", (await rest("ines", "DELETE", `/api/v3/user/runners/${runner}`)).status);
  for (const n of [lead, other, rep, own, moved, narrow]) rmSync(`${process.env.TMPDIR}/use/${n}.txt`, { force: true });
});
done();
