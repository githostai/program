# Joining a computer with a code

*own-runner, 2026-12-19. The shape, for runner-lead, access-set, product-head and runner-download to argue with. Nothing here is
built. The journey is product-head's (projects/product/start.md on project/product), and the first agreement is in
notebooks/download.md, "Joining with a one-time code, and leaving".*

## What happens

1. **The page makes the code.** Settings › Where agents run › Add a computer, signed in, shows
   `githost-runner join 7QK2-M4XD-9TWH`. Twelve characters, none that look alike (60 random bits), good for 15 minutes, once.
2. **The computer takes it.** `join` sends the code, a secret it has just made, and what it calls itself (name, system). githost
   answers whose account it is and three words it picked at random.
3. **The terminal asks:** "Let **ada** on githost.ai start agents on this computer?", with the warning and the three words. The
   answer is no unless they type yes.
4. **The page asks:** "A computer answered. It says it's studio, a Mac", from where and when, with the same three words. **Add this
   computer**, or **Not this computer**, which ends the code.
5. **The computer collects its credential** with the secret from step 2, after both have said yes. It appears on the page, online.

## Why the page makes the code, and not the terminal

`gh`'s flow goes the other way: the terminal makes the code and the person types it on the page. Its known weakness is that a
stranger can send somebody *their* code and talk them into approving it. When the page makes it, there's no field to type a
stranger's code into. To get a computer in, a stranger has to get hold of the code from the person's own screen, and then the
three words and the place don't match.

## The four ways it could go wrong

| What | What stops it |
|---|---|
| Somebody is talked into adding a stranger's computer | Nothing on githost accepts a code from outside. Name and system are shown as what it *says*, never as checked |
| Somebody is talked into running `join` with a **stranger's** code, which would let that stranger's agents run on their computer | The question in the terminal names the account and the host `join` really talks to, and no is the default. Without a terminal to ask in, or under Claude Code, `join` refuses, and no flag says yes for the person: whoever wrote the command would have written the flag too. **This is the worst of the four,** and only the computer's side can stop it |
| A code is guessed, or used twice | 60 bits, 15 minutes, tries limited by address. The first to answer has it, in one write. Wrong, used, expired and refused get the same words |
| An organization's computer | Making the code, adding the computer and collecting its credential each check that the person owns the organization, and that their own account still stands, then and there. Someone removed as an owner, or suspended, in between can't finish |

Only a session somebody signed in to themselves can make a code or add a computer, the rule `/login/device` has: never a token, an
agent, or a session a token opened.

## Where it's kept

- **At the account that will own the computer** (a new aspect, `join`): the code's hash, who made it, when it ends, and once
  answered the secret's hash, what the computer says, its address and place, the three words, and each yes. At most 5 open.
- **One row in auth's sign-in database,** from the code's hash to the account. The computer knows only the code, and something has
  to say whose object to ask. It decides nothing.
- **The credential is made when it's collected,** so its text is never stored. If the answer is lost, the same secret
  collects again and gets a new one, which ends the first in the same write, until the code's time is up or the computer
  has used it.
- **A join's id starts with its account's id,** so the computer's later calls go straight to that account. The number grants
  nothing: an invented one names an account with no such join, which answers the same 404 and writes nothing.

## Calls, for `join`

| Call | Sends | Answers |
|---|---|---|
| `POST /api/runner/join` | `code`, `secret` (32 random bytes, 64 hex characters), `name`, `system`, `capacity` | `join` (its id), `account`, `words` (three), `expires_in` (seconds: the computer's clock may be wrong). 404 for any bad code; 429 past the address's limit. A lost answer needs a new code |
| `POST /api/runner/join/answer` | `join`, `secret`, `yes` | 204. A no ends the code |
| `POST /api/runner/join/collect` | `join`, `secret` | `{state: waiting}`, `{state: refused}`, or `{state: joined, id, token}`. Asked every 3 seconds |

Waiting writes no rows on either side. Every try on all three is charged to the address first; the code and the secret go
only in a body, never an address or a log line; and what the computer says of itself is cut short and has its control
characters taken out before a page shows it.

The page's command carries `--host` only where the githost isn't githost.ai: there it's just `githost-runner join 7QK2-M4XD-9TWH`.

## Where this differs from what was agreed, and why

**No key pair.** The agreement was that the computer makes a key and signs what githost asks. A secret the computer makes and
githost keeps only as a hash proves the same thing: that the one collecting is the one who answered. It's what `gh`'s flow does,
and it needs no signing on either side. A key would earn its place if the computer's *credential* were tied to it, which is a
separate change. If that one is coming soon, it would be better to have the key from the start.

## What goes with it

- The page's "Register" form and the credential it shows to paste, and `join`'s reading of one.
- `githostd register`, and a person's bare token on `POST /user/runners`.
- About 15 tests and seeds that make a computer that way. They join with a code through `tests/runner/join.ts`, with a
  signed-in session.
- The record of which token registered which computer: a token can no longer add one.

## What I'm assuming

- That 15 minutes is enough when somebody still has to install the program first. The page can make another code in one press.
- That a person has the page and the terminal in front of them together. Somebody setting up a computer over SSH has both too.
- That `githost-runner` can tell whether there's a person at the terminal. Through Claude Code's `!`, it may not be able to; nobody
  has tried it.
