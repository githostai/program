# Removing what MECHANISMS.md §9 replaces (secrets-fold, 2026-12-18)

Goal: ClaudeKey, the old ClaudeLogin store and the CLAUDE_LOGIN and CLAUDE_KEYS Worker secrets leave githost main. An
agent starts on its person's Claude sign-in, kept as their user Codespaces secret, from the API and from the agent page's
Start form. No account on githost.ai loses a login to it.

Saved keys, giving one to a chosen agent, and KeyAsk stay as they are.

## The rule for a removal

A thing goes once what replaces it is on main and has been used for real. The test is what it's for, who uses it, and
what they'd do without it. A migration that drops a table says what the table held and where that is now, in its
commit, because dropped data can't be brought back.

## Where each stands

| What | Replaced by | State |
|---|---|---|
| Old login store: auth's ClaudeLogin and ClaudeLoginBoot, the one-time carry in api, repo and engine | The person's REMOTE_CONTROL_CREDENTIALS_JSON user Codespaces secret, on main | `proposal/secrets-fold/2`, its tests and local walk pass. Lands once nothing uses what's in ClaudeLogin, as below, since a deploy drops the table |
| ClaudeKey: auth's table, `/api/v3/{user,orgs}/claude-key`, the runners page's section, the start form's key, CLAUDE_KEYS and CLAUDE_PUBLIC_KEYS | CLAUDE_CODE_OAUTH_TOKEN or ANTHROPIC_API_KEY as a Codespaces secret, what a model call prefers, and with `proposal/secrets-fold/3` what a start goes by | Built on `proposal/secrets-fold/4`, stacked on /2, to be rebased on main. The start, the form and the pages are on main (784e4355e3). Lands once they've been used on githost.ai, and once no account depends on its old key alone, checked again just before. Its migration `claude/0005-no-key` drops ClaudeKey, and nothing moves a key: only the engine could open one, so an account sets its secret first |
| The lease on REMOTE_CONTROL_CREDENTIALS_JSON | Refresh at the egress (secrets-held) | Stays until then |

Settings › Mirror stays.

**No login lost.** A deploy that has the migrations drops both tables for good, so before it:

- **/2, the old login store.** For each account with a row in ClaudeLogin: everyone who has Remote Control on for one of
  its agents keeps REMOTE_CONTROL_CREDENTIALS_JSON, a Remote Control session has run on it, and the owner says the old
  login can go.
- **/4, the Claude key.** No account's agents run on a ClaudeKey row or on the operator's token without a
  CLAUDE_CODE_OAUTH_TOKEN or ANTHROPIC_API_KEY secret. Counted again just before it lands.

Why /2 doesn't wait for the table to be empty: a row usually stays once its person keeps the secret. A container's ask
goes to the person's secret first (api's `claudeLogin`), and the carry, the one thing that deletes a row, starts only when
there's no secret. The row also stays when the person isn't a site administrator, when the old login can't be opened, when
the carry saves the secret and fails before the delete, and when no agent of the account starts under Remote Control. So a
row says nothing about whether anyone still needs it. Nor does it say whose login it is, which is why its owner is asked.

A carry puts an account's old login in the secret of whoever turned Remote Control on. So a start isn't a way to clear a
row unless that login is theirs.

## A start goes by the secret (/3)

Auth's `pickRunner` judged by the old key alone, so an owner keeping only a Codespaces secret couldn't start an agent
in githost's container. It now asks the owner's keys object.

- **Same order as a model call** (api's `runner-protocol.ts claude()`): the secret for this agent; a secret that isn't
  for it is a no, even beside an old key; then the old key or the operator's token. So the question is asked whenever
  the answer could be the container, old key or not: one call.
- **A resume or renewal is asked too.** It names the agent's container by id, and an agent taken off the secret would
  otherwise start and fail at its first model call.
- **Auth learns yes or no, never the box.** `/codespaces/claude/kept` takes auth's claim for that account only, and the
  routes that answer a box still take api's only.
- **A keys object that doesn't answer is a 503 that says so.** With no runner named that also refuses, rather than
  quietly starting the agent on somebody's computer.
- **Refusals name ANTHROPIC_API_KEY**, since only a site administrator may set CLAUDE_CODE_OAUTH_TOKEN.
- **Deploy order is unchanged:** KeysDomain lives in repo, which auth already binds, so repo goes first.

The start form (`StartForm.astro`, `start.ts`) still judges by the old key and asks for one. `fix/start-form-secret`
changes it.

## ClaudeKey's removal (/4)

- **auth** keeps no key: the claude aspect's routes `/claude-key` go, `claude/0005-no-key` drops the table, and
  CLAUDE_PUBLIC_KEYS, CLAUDE_API and CLAUDE_TOKEN_ACCOUNT go from its settings. `/claude/spend` says only whether the
  agent may call, with `noKey`, the words for when no credential is kept. A start asks only the keys object.
- **The engine** opens only a Codespaces secret, under KEYS_PRIVATE_KEYS. CLAUDE_KEYS and the operator's CLAUDE_TOKEN
  go. Saved keys never used the Claude ring, so nothing else depended on it.
- **api's** `/api/v3/{user,orgs}/claude-key` go. The model call refuses with auth's `noKey` or `notForAgent`.
- **The pages:** `GET /claude` (new, 2 calls) tells a page whether this githost runs containers and, for an agent,
  whether a start there would go. The start form no longer takes a key: with none kept it links to the secret's
  form, prefilled (ANTHROPIC_API_KEY, held back to api.anthropic.com), in a new tab so what's typed stays. One not
  for the agent is named, with a link to choose it. Where agents run links to the same form, and each page makes one
  call fewer.
- **Tests:** auth (claude, runner, session, claude-login, start-secrets, fixtures), the engine's container and egress
  tests, and api's pass on one GitHub machine (2026-12-18).
- **An organization's model login has to start held back first** (secrets-held's `fix/model-login-held-back`): its value
  would otherwise be in its agents' environments, where the old key never was. One set before that stays readable by its
  agents until someone sets `held_back` on it.
- **Saved keys' refusal of api.anthropic.com** points to the Codespaces secret, since the Claude key's page goes.
- **Not yet:** rebasing onto main, squashing its commits into one, and moving the notice that an agent
  can't use its Claude login (auth's `session-ops.ts` CLAUDE_LOGIN_PAGE): it opens `/settings/runners#claude`, the section
  this removes, so it goes to the person's Codespaces
  secrets, or for an organization's agent, to the organization's.
- **What an operator takes off:**
  - The engine's secret CLAUDE_KEYS, only once both /2 and /4 are deployed and have held. It opens what's sealed in both old
    stores: ClaudeKey's keys, and ClaudeLogin's logins (the engine's `agent-login.ts` on main). Deleting it can't be undone,
    and keys-lead says when.
  - CLAUDE_TOKEN_ACCOUNT: blank now, as `""` in the instance's config. With no CLAUDE_TOKEN it only does harm: a start says
    yes on a token that isn't there. The line stays until /4's deploy has held, because `--keep-live` keeps the live value
    of any setting a Worker still declares and the config doesn't name (`scripts/selfhost-system.ts`). /4 stops declaring it
    in both Workers, so after that the line can go.
  - CLAUDE_PUBLIC_KEYS and auth's CLAUDE_API: nothing to do unless the config names them. /4 stops declaring them, so its
    deploy leaves them off. The engine's CLAUDE_API stays.

### What's on main

- The start on a secret, and the API's `"runner": "githost"`: d55a29f973.
- The Settings pages for secrets: 13682269d6.
- The Start form, going by the secret: 784e4355e3. Main had added the model and effort fields to it meanwhile. Both stay.

No real Claude session has run on a saved secret yet. The first one on githost.ai shows it (what to look for is below).

### Walk of the form (`secrets-walk/start-form.ts`)

On a running githost, with the secrets pages, so the form's links are followed for real:

- **Kept:** it starts, with no key asked for.
- **Not for this agent:** it names the secret, and the link opens that secret's "Which of your agents". Choose it
  there, come back, and it starts, with what was typed still there.
- **Neither:** type a message, an issue and an amount; follow the link; set the secret in the other tab; come back. What
  was typed is still there, and Start works without a reload. From the code it should: the start decides afresh and
  doesn't go by what the form was drawn with.

Walked 2026-12-19 on main at 784e4355e3 ([the run](https://github.com/githostai/githost/actions/runs/50521549107)): every
check passes, for a person's agent in all three states and for an organization's agent with no key kept, whose link opens
the organization's new secret, held back to Anthropic. Not walked: an old key, a computer beside githost, and a container
that runs.

To walk it again: copy `start-form.ts` and `walk.ts` into `tests/walk/` on a throwaway branch of githost and push it, then
`node $CARGO_HOME/../away.ts --ref <branch> -- 'PORT=8799 node tests/walk/start-form.ts . .web-logs/walk'`. GitHub keeps
the screenshots only when the run fails.

A model login goes by its chosen agents alone. Repositories chosen for it matter only to tools that read it in a
codespace, so an agent starts on a key with no repository chosen.

### The first real start on githost.ai: what to look for

No test account is used. The first start someone makes in githost's containers on their saved secret is the proof, with
784e4355e3 deployed. From reading the code on main at 9444b42539, not from having seen one:

**In the engine's log,** each call to Claude leaves one line:
`{"event":"door","who":"agent <id>","host":"api.anthropic.com","using":"claude-token","status":200}`.

- `using` is `claude-token` for a subscription's token and `claude-key` for an API key. **It doesn't say where the
  credential was kept:** an old Claude key logs the same words as a saved secret.
- 200 on the agent's message calls is the session working. 401 or 403 is Anthropic refusing the credential. The agent
  sees that as a 400 with Anthropic's words, and githost doesn't try another.
- `agent-egress: may it spend` is githost failing to ask whether the agent may call, so nothing was sent.
- `"event":"claude-used"` is a call that worked and whose cost wasn't recorded.

**Auth logs nothing about the choice.** A start or a call refused for want of a credential is in no log either: its words
are in the answer to the start, or in the agent's session. So quiet logs aren't a pass.

**Which credential it ran on** follows from what the agent's account keeps, by the order in api's `runner-protocol.ts`
`claude()`:

| The account keeps | The agent runs on |
|---|---|
| A secret that's for this agent | That secret, CLAUDE_CODE_OAUTH_TOKEN before ANTHROPIC_API_KEY. The old key isn't reached |
| A secret, not for this agent | Nothing: it's refused, even beside an old key |
| Neither secret | The old key, if there is one: the fallback |

So it ran on the secret, with no fallback, when both hold:

1. Whoever started it sees the secret in their Settings › Codespaces (an organization's, in its settings), for this agent,
   saved before the start. They can look themselves. Nobody reads githost.ai's databases for it.
2. The engine's log has `door` lines for that agent to api.anthropic.com with status 200. `using` matches the secret:
   `claude-token` for CLAUDE_CODE_OAUTH_TOKEN. For ANTHROPIC_API_KEY it's `claude-key`, unless its value is a
   subscription's token.

**Something is wrong if** the secret is there and for this agent, and: the start is refused for want of a credential; the
session says githost can't open the secret; `using` doesn't match the secret; or the calls are 401 or 403 with a credential
that works elsewhere.

## The old login store's removal (/2), walked

`secrets-walk/login-secret.ts` on a GitHub machine, 2026-12-18, against /2 with `fix/start-on-githost` under it
([the run](https://github.com/githostai/githost/actions/runs/50415755580)). Every check passes.

- **The secret does the job with the store gone, as far as a container's door:** set with gh, an agent starts in
  githost's container under Remote Control with `"runner": "githost"`. Its start is given the login and the engine opens
  it as it was set; another start isn't given it meanwhile, and a stopped agent's isn't given it at all.
- **The upgrade:** an account with rows put back in the old login tables migrates and opens. She's still signed in, her
  secrets are still listed, and her agent starts again and is given the login. The old tables are gone, the migration is
  recorded once, and no other table lost a row.
- **The rest:** the removed routes answer as ones that never existed, the agent page has no login line, and the value is
  in no answer.
- **Not shown:** a Claude session running on it. serve:system runs no containers, so the walk asks for the login as
  githostd does, on the engine's claim. A real Remote Control session can only be seen on githost.ai.
- **Before it lands:** nothing uses what's in ClaudeLogin ("No login lost", above).

## Found

- The API refused `"runner": "githost"` on a start and a renewal, though `docs/api/runners.md` documents it and the
  account object takes it. `fix/start-on-githost` accepts it.
- On main the agent page's start form knows only the old Claude key, so it asks someone whose credential is the secret to
  paste an API key. `fix/start-form-secret` (on /3) has the form ask auth what the start asks (`GET /claude?agent=`) and
  take no key itself. It came out of /4 because /4 waits for /3's walk, and people start agents from that page. Its links
  go to secrets-pages/1's pages, so that lands first. Not typechecked or tested yet.

- CLAUDE_LOGIN has no reader in main's code. If gh-engine still has it as a Worker secret, it can be deleted.
- `claude/0004-no-login` is destructive: the rollback floor moves to its commit once it has held.
- Nothing shows which agent holds the login's lease, or takes it back. The agent page's line for it read the old store,
  which is empty once a login is in the secret. The lease has no read route: it's `codespaces_login.holder_agent` and
  `lease_until`, in the person's keys object. agent-page has what it offers.
- `CodespacesSql.insertCarried` has no caller after /2. It's in a file secrets-held is changing, so it's theirs to drop.
- serve:system runs no agent containers, so an agent's session on the secret, and Remote Control, can only be seen on
  githost.ai.
- `gh` reaches a local githost over plain HTTP with GH_HOST=github.localhost and tests/gh/egress.ts as its proxy, so
  `gh secret set --user` can be walked as a person runs it.
