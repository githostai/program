// The issue tools, as an agent, on two private repositories of ines's own: open, read, list, comment,
// promote, `similar` and locks. The second has a `.githost/` folder and a file in issues/, which were how a
// repository kept its issues as files: its issues are numbered like any other's, and that file is only a
// file. It needs a build from 64f1f534d0 or later, which has no issue files. A third caller may read issues and not files.
// Tokens for ines come first: see agent-kit.ts.
import { B, check, done, has, keep, part, rest, say, short, tokenOf, tool } from "./agent-kit.ts";

const N = process.env.NAME ?? "pf-issues";
const R = `ines/${N}`, F = `ines/${N}-folder`;
const w = `${N}-writer`, nf = `${N}-nofiles`;

await part("setup", async () => {
  for (const name of [N, `${N}-folder`]) {
    const r = await rest("ines", "POST", "/api/v3/user/repos", { name, private: true, auto_init: true });
    check(`made ${name}`, r.status === 201 || r.status === 422, r.status);
  }
  for (const [name, permissions, role] of [[w, { contents: "write", issues: "write", pull_requests: "write" }, "push"], [nf, { issues: "read" }, "pull"]] as const) {
    if (!has(name)) {
      const r = await rest("ines", "POST", "/api/v3/user/agents", { name, grant: { permissions, repositories: [R, F] } });
      const token = r.json.token?.token ?? r.json.token;
      check(`made ines/${name}`, r.status === 201 && typeof token === "string", r.status);
      keep(name, token);
    }
    for (const repo of [R, F]) await rest("ines", "PUT", `/api/v3/repos/${repo}/collaborators/ines/${name}`, { permission: role });
  }
  // Changing .githost/ takes administration: write, which neither agent has.
  const c = await tool("ines", "commit_files", { repo: F, branch: "main", message: "A file in issues/", edits: [{ path: ".githost/config", content: "", base: null }, { path: "issues/first.md", content: "---\nstate: todo\n---\n# First\n\nHere already.\n", base: null }] }, 400);
  check("the second repository has a .githost folder and a file in issues/", !c.error, c.text);
});

const page = async (repo: string, n: number) => {
  const r = await fetch(`${B}/${repo}/issues/${n}`, { headers: { cookie: `githost_session=${tokenOf("ines")}` } });
  return { status: r.status, html: await r.text(), url: r.url };
};
for (const [repo, kind] of [[R, "a repository like any other"], [F, "one with a .githost folder"]] as const)
  await part(`promote, from ${kind}`, async () => {
    const o = await tool(w, "open_issue", { repo, title: "Parent of two", markdown: "Work:\n\n- [ ] Ship the widget\n- [ ] Write it up\n" }, 700);
    const n = Number(o.data.number);
    check("opened the parent, numbered", n > 0 && o.data.file === undefined, o.data);
    // Every other issue tool takes `number`, and so does this one; `subject` was its old name.
    check("subject, its old name, is refused in words", (await tool(w, "promote", { repo, subject: String(n), item: "Write it up" }, 300)).error);
    const p = await tool(w, "promote", { repo, number: n, item: "Ship the widget" }, 700);
    const child = Number(p.data.number);
    check("made the child", !p.error && child > n, p.data);
    const parent = await rest(w, "GET", `/api/v3/repos/${repo}/issues/${n}`);
    say("  parent's text:", parent.json.body);
    check("the item names the child", String(parent.json.body).includes(`#${child}`));
    const subs = await rest(w, "GET", `/api/v3/repos/${repo}/issues/${n}/sub_issues`);
    const up = await rest(w, "GET", `/api/v3/repos/${repo}/issues/${child}/parent`);
    const one = await rest(w, "GET", `/api/v3/repos/${repo}/issues/${child}`);
    say("  REST:", "sub_issues", subs.status, short(Array.isArray(subs.json) ? subs.json.map((i: any) => i.number) : subs.json, 200), "| parent", up.status, short(up.json?.number ?? up.json, 160), "| parent_issue_url", one.json.parent_issue_url ?? "absent", "| summary", parent.json.sub_issues_summary ?? "absent");
    check("REST: a sub-issue of its parent", Array.isArray(subs.json) && subs.json.some((i: any) => i.number === child));
    const v = await tool(w, "issue", { repo, number: child }, 10);
    const named = (v.data as any).issue?.parent ?? (v.data as any).parent;
    check("REST and MCP name its parent", up.json?.number === n && (named?.number ?? named) === n, named);
    const h = await page(repo, child);
    const text = h.html.replace(/<script[\s\S]*?<\/script>|<style[\s\S]*?<\/style>|<[^>]+>/g, " ").replace(/\s+/g, " ");
    const at = text.indexOf("Parent of two");
    check("its page names the parent", h.status === 200 && at > 0, `${h.status} …${text.slice(Math.max(0, at - 120), at + 60)}…`);
    check("a ticked or missing item is refused", (await tool(w, "promote", { repo, number: n, item: "Ship the widget" }, 200)).error);
  });

await part("possible duplicates", async () => {
  for (const repo of [R, F]) {
    const a = await tool(w, "open_issue", { repo, title: "Login fails on Safari after the timeout" }, 500);
    const b = await tool(w, "open_issue", { repo, title: "Safari login fails" }, 700);
    check(`${repo}: opening one titled alike names the first`, (b.data.similar as any[])?.some((i) => i.number === a.data.number) && b.text.includes("Possible duplicates"), b.data.similar);
    const u = await tool(w, "open_issue", { repo, title: "Quarterly budget spreadsheet" }, 400);
    check(`${repo}: opening an unrelated one names none`, (u.data.similar as any[])?.length === 0 && !u.text.includes("Possible duplicates"), u.data.similar);
    const l = await tool(w, "issues", { repo, similar: "safari LOGIN broken" }, 500);
    check(`${repo}: issues with similar, before filing`, (l.data.similar as any[])?.length === 2, l.data.similar);
    check(`${repo}: an unrelated title finds none`, ((await tool(w, "issues", { repo, similar: "Rotate the signing keys" }, 300)).data.similar as any[])?.length === 0);
    check(`${repo}: a blank title is refused`, (await tool(w, "issues", { repo, similar: "  " }, 200)).error);
  }
  await rest(w, "PATCH", `/api/v3/repos/${R}/issues/${((await tool(w, "issues", { repo: R, similar: "Safari login fails" }, 10)).data.similar as any[])[0].number}`, { state: "closed" });
  check("a closed issue isn't named", ((await tool(w, "issues", { repo: R, similar: "Safari login fails" }, 300)).data.similar as any[]).length === 1);
});

await part("an issue's fields, read back", async () => {
  const blocker = Number((await tool(w, "open_issue", { repo: R, title: "Choose the paint" }, 200)).data.number);
  const o = await tool(w, "open_issue", { repo: R, title: "Paint the shed", markdown: "Blue.", assignees: [`ines/${w}`], labels: ["outdoors"], blocked_by: [blocker] });
  const n = Number(o.data.number);
  const i = (await tool(w, "issue", { repo: R, number: n }, 900)).data.issue as any;
  check("issue: assignee, label, what blocks it, and no file", i?.assignees?.[0] === `ines/${w}` && i.labels[0] === "outdoors" && i.blocked === true && !("file" in i), i);
  const l = (await tool(w, "issues", { repo: R, assignee: `ines/${w}` }, 400)).data.issues as any[];
  check("issues, by its assignee's full name", l?.length === 1 && l[0].number === n, l?.map((x) => x.number));
  const bare = await tool(w, "issues", { repo: R, assignee: w }, 300);
  check("by its bare name, it says there's no such account, not an empty list", bare.error, bare.text);
  const p = await tool(w, "open_issue", { repo: F, title: "In a project's folder", project: "projects/alpha" }, 300);
  check("open_issue no longer takes `project`", p.error, p.text);
  const all = (await tool(w, "issues", { repo: F, state: "all" }, 300)).data.issues as any[];
  check("the file in issues/ isn't an issue", Array.isArray(all) && !all.some((x) => x.title === "First"), all?.map((x) => x.title));
});

for (const repo of [R, F])
  await part(`comment, in ${repo}`, async () => {
    const n = Number((await tool(w, "open_issue", { repo, title: "Something to talk over" }, 200)).data.number);
    const c = await tool(w, "comment", { repo, number: n, markdown: "First thought." });
    const id = Number(c.data.id);
    check("commented", !c.error && id > 0, c.data);
    const timeline = async () => JSON.stringify((await tool(w, "issue", { repo, number: n }, 10)).data);
    check("issue shows it", (await timeline()).includes("First thought."));
    const r = await rest("ines", "GET", `/api/v3/repos/${repo}/issues/${n}/comments`);
    check("REST shows it, as the agent's", r.json.length === 1 && r.json[0].id === id && r.json[0].user.login === `ines/${w}`, r.json[0]?.user?.login);
    const h = await page(repo, n);
    check("so does its page", h.status === 200 && h.html.includes("First thought."), h.status);
    check("edited", !(await tool(w, "edit_comment", { repo, comment: id, markdown: "Second thought." })).error && (await timeline()).includes("Second thought."));
    check("deleted", !(await tool(w, "delete_comment", { repo, comment: id })).error && !(await timeline()).includes("Second thought."));
    const m = await rest("ines", "POST", `/api/v3/repos/${repo}/issues/${n}/comments`, { body: `@ines/${w} please look at the hinge.` });
    let heard = await tool(w, "notifications", {}, 900);
    for (let i = 0; i < 15 && !heard.text.includes("hinge"); i++) { await new Promise((r) => setTimeout(r, 1000)); heard = await tool(w, "notifications", {}, 300); }
    check("ines's comment naming the agent reaches its notifications", m.status === 201 && heard.text.includes("hinge"), m.status);
    check("a comment on an issue that isn't there is refused", (await tool(w, "comment", { repo, number: 99999, markdown: "Hello?" }, 200)).error);
  });

await part("someone who may read issues and not files", async () => {
  check("can't read a file", (await tool(nf, "read_file", { repo: F, path: "README.md" }, 200)).error);
  const m = await tool(nf, "issues", { repo: R, similar: "Safari login fails" }, 400);
  check("but reads the issues", (m.data.similar as any[])?.length === 1);
});

await part("lock, with its reason", async () => {
  const o = await tool(w, "open_issue", { repo: R, title: "Something to lock" }, 10);
  const at = `/api/v3/repos/${R}/issues/${String(o.data.number)}`;
  const l = await rest("ines", "PUT", `${at}/lock`, { lock_reason: "resolved" });
  const i = (await rest("ines", "GET", at)).json;
  check("locked, and says why", l.status === 204 && i.locked === true && i.active_lock_reason === "resolved", { status: l.status, locked: i.locked, reason: i.active_lock_reason });
  await rest("ines", "DELETE", `${at}/lock`);
  const j = (await rest("ines", "GET", at)).json;
  check("unlocked", j.locked === false && j.active_lock_reason == null, { locked: j.locked, reason: j.active_lock_reason });
});
done();
