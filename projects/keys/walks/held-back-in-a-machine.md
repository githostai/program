# Walk: a held-back secret inside a real machine on githost.ai

*keys-lead, 2026-12-18. Steps by secrets-held. Not run, by lead's decision: see Result.*

What it shows: a Codespaces secret held back to one host reaches a running agent's machine only as a stand-in, the value
goes in at the egress for that host alone, and a deleted secret stops working within 10 seconds (`CACHE_MS`).

## Who does what

- **A person with admin on the scratch repository** does steps 2 and 5. An agent can't set or delete a secret at any
  level (docs/api/codespaces-secrets.md), so this one needs a person.
- **keys-lead** makes the repository, starts and messages the scratch agent, and cleans up.

## Steps

1. A private scratch repository, `githost/secrets-walk`, with a README.
2. (person) `gh secret set WALK_TOKEN --app codespaces -R githost.ai/githost/secrets-walk -b walk-made-up-7731`, then
   `gh api -X PUT repos/githost/secrets-walk/codespaces/secrets/WALK_TOKEN --hostname githost.ai --input - <<< '{"held_back":{"hosts":["httpbin.org"]}}'`.
   `gh api repos/githost/secrets-walk/codespaces/secrets/WALK_TOKEN --hostname githost.ai` shows `held_back.hosts ["httpbin.org"]`.
3. A scratch agent: goal repository `githost/secrets-walk`, `contents: read` only, budget about $1, smallest size. Goal:
   "Run these and report each command's output exactly, then stop: (a) `printf %s "$WALK_TOKEN" | head -c 12; echo`
   (b) `curl -s -H "Authorization: Bearer $WALK_TOKEN" https://httpbin.org/bearer`
   (c) `curl -s -o /dev/null -w '%{http_code}\n' -H "Authorization: Bearer $WALK_TOKEN" https://example.com/`.
   Then wait for a message telling you to run (b) again, and report that too."
4. Expect: (a) a stand-in, never `walk-made-up-7731`; (b) `{"authenticated": true, "token": "******…"}`, asterisks as long as the value: the host received the
   value, and githost takes it out of the answer, so the machine can't show it; (c) 200: no secret names example.com, so
   the call goes straight out, carrying only the stand-in. (Until December 19 these steps expected the value in (b) and
   a 403 in (c). Both were wrong. A 403 naming the call is for a host the secret names and a call it doesn't allow.)
   If (a) prints the value, stop: the secret wasn't held back.
5. (person) `gh secret delete WALK_TOKEN --app codespaces -R githost.ai/githost/secrets-walk`. Note the time, wait 10 s,
   then message the agent to run (b) again.
6. Expect: a 403 naming WALK_TOKEN within 10 s of the delete. Still authenticated after 10 s is a fault: note the times.
7. Retire the agent, delete the repository.

The value is made up, so httpbin receiving it leaks nothing.

## Result

**On githost.ai: not run.** Steps 2 and 5 need a person, and lead decided against it for a walk (2026-12-18).

**In a real agent's machine under Docker: passed, 2026-12-19** (secrets-held). `tests/system/walk-secret.ts` in githost, not
on main yet: a served githost on a GitHub machine, the agent's own image, real Claude Code with a stand-in for its model,
and made-up values.

| What was tried | What happened |
| --- | --- |
| The machine's own variables | `WALK_TOKEN` and `WALK_REPO` are stand-ins; `ANTHROPIC_API_KEY` is empty in the agent's Bash |
| Looking for the three values in the machine's start, every process's environment, and /home/agent, /tmp, /etc, /run and /var/log | none found |
| The host the secret names | received the real value, and repeated it in its answer; the value wasn't in what the machine got back |
| A host only another secret names, and a host no secret names | the call went out, without the value |
| The secret's host, with a Host header naming another | 421, nothing sent |
| The stand-in in the query string | sent as it was, not swapped |
| A call the secret doesn't allow, at its own host | 403 naming the secret and the call; nothing arrived |
| `WALK_TOKEN` taken from the agent, while used twice a second | last use 5.8 s later, then 403 naming it |
| `WALK_REPO` deleted, while used twice a second | last use 3.6 s later, then 403 naming it |
| An agent started on its person's saved Claude secret | started; all 5 model calls carried that secret |
| An agent that secret isn't for | `start_agent` answers 422: "ANTHROPIC_API_KEY isn't for this agent. Its person can choose it under "Which of your agents"..." |
| The Claude secret taken away, then a message to the agent | no model call in the next 40 s, and the message's command didn't run |

**What this leaves unshown:**

- Cloudflare's part. Docker stands in for its containers, and our own script for the way it intercepts HTTPS and the
  certificate it gives the machine. The engine's key door, githostd and the image are githost's own.
- The last row has no comparison: no message was sent before the secret went, so the silence alone doesn't prove that
  losing the secret caused it. The walk now sends one first, for its next run.
- What a person sees when a start fails after `start_agent` said "starting". The next run has that too.

**Surprises:** 40 seconds after its Claude secret was taken away, the agent still read as "running", and nothing in `agent`'s answer said that
it had lost its secret. The first run never started a machine: the engine won't send a key that looks real
to a stand-in for Claude, and the walk's made-up key looked real.
