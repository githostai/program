// A register.ts for a scratch repository on githost.ai, to use each kind of mod there once after a deploy:
// copy it to .githost/register.ts on the default branch. It starts no agent. What to do, and what each
// should show, is in projects/hooks/notebooks/mods.md, "To use on githost.ai".

/** Every family of event the mods guide lists, heard and only logged. */
const FAMILIES = [
  "push", "create", "delete", "issues", "issue_comment", "sub_issues", "issue_dependencies",
  "pull_request", "pull_request_review", "pull_request_review_comment", "pull_request_review_thread",
  "release", "workflow_run", "workflow_job", "check_suite", "check_run", "status", "repository",
  "fork", "label", "milestone", "branch_protection_rule", "provenance", "budget",
];

/** Who the notices go to: someone who can read the repository. Whoever sets a hook off gets none from it. */
const TELL = "githost/hooks-lead";

export function register(on) {
  // Without `from`, since githost refuses it on a `push` hook. So only what the repository's own writers do is heard.
  for (const f of FAMILIES) on(f, { name: `heard_${f}` }, ($, e) => $.log(e.event));

  on("schedule", { every: "hour", at: ":50" }, function hourly($, e) {
    $.notify(TELL, `The hourly schedule ran, due ${e.due_at}`);
  });
  on("issues.labeled", function labeled($, e) {
    if (e.label.name !== "try") return;
    $.comment({ issue: e.issue.number }, `Heard ${e.event} by ${e.sender.login}`);
    $.notify(TELL, `Labeled: #${e.issue.number}`);
  });
  on("push", { ref: "refs/heads/main", paths: ["notes/**"], content: true, work: true }, function read($, e) {
    const n = Number(/issue (\d+)/.exec(e.changes[0]?.new ?? "")?.[1] ?? 0);
    if (n === 0) return;
    const changed = e.changes.map((c) => [c.status, c.path, c.new]);
    const work = e.work.map((w) => [w.branch, w.by, w.paths]);
    $.comment({ issue: n }, `Read ${JSON.stringify(changed)} work ${JSON.stringify(work)}`);
  });
  on("pre-receive", { paths: ["**/forbidden.txt"] }, function noForbidden($, e, next) {
    if (e.changes.some((c) => c.status !== "D")) return { refuse: "forbidden.txt isn't allowed here: rename it." };
    return next(e);
  });
}
