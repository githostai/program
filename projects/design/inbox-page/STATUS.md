# inbox-page: Notifications (J5), parity row #21

*2026-12-19, later.* Notifications is on githost main, last at e75388ad26, and has been looked at signed in on
team-seed's made-up team at 1440 light and 390 dark. The pictures were reviewed and
their branch deleted.

## What it does

1. **What's ready for you comes first**, by one rule shared with Home (`apps/web/src/lib/ready-list.ts`: `threadKind`,
   `readyTier`, `readyOrder`, `wrong`, `isYours`). The order is gone wrong first (an Incident, then any account notice:
   an agent out of budget, a Claude login to sign in again, a failed build), then what asks you by name, then what your
   agents wait on you for, longest waiting first within each. Any `AccountNotice` counts as gone wrong, whatever its
   reason (a spent budget comes as reason `budget`). The list has no count beside it, because it's an offer and not a
   backlog.
2. **Your agents' pull requests** come from the review index (`waitingOnYou` in `lib/inbox/read.ts`: 3 calls, ceiling 18
   in `tests/web/budget.ts`). They fold into one line per repository and act, naming the longest waiting. Where the read hit its
   size, the line says "30 or more" instead of giving the page's size as a count.
3. **Hidden from Unread and Participating, shown under All:** agents' bookkeeping, and anything from a retired agent.
4. **Folding:** messages fold by sender, and a repeated subject folds into one line with a count.
5. **One action per line:** Review, Open #n, Fund, Sign it in again, See your open work, Open them.
6. **Failures in plain words**, from the causes table (`apps/auth/src/session/ending.ts`). A read that fails says
   "Couldn't read … just now".
7. **A retired agent's notice** is information unless it handed you work (threads migration 4).
8. **On a phone:** buttons on a line of their own, 24px targets. Many repositories scroll in their own row (a hidden
   " unread" under each count made the page 4,000 px wide until the row was positioned: watch for `.sr-only` in any
   sideways-scrolling row).
- **Titles inside a sentence** ("‹who› requested your review on ‹title›") are underlined, quietly, so a read one isn't
  told from the words around it by color alone (axe link-in-text-block). Those lines are 1.7 high, with 3px around
  each link, so two wrapped lines' 24px targets don't overlap at 390 (axe target-size).
9. **Messages:** a reply you sent an agent stays under its message (githost/program#185, from the agent's timeline;
   not between two people).
10. **A run waiting for approval** (a fork's, reason `approval_requested`) reads "‹who› has a run waiting for your approval
    on ‹title›" with "Open #n". Any other ask in a repository (a key, a failed build) has its "Open" button too.
11. **What waits in an archived repository isn't ready for you** (`asksWhenArchived` in `lib/ready-list.ts`), since it's
    read-only to everyone; an invitation or a key still is. It moves to the information list, marked "Repository
    archived", with no button, and comes back if the repository is unarchived. The review index already left archived
    repositories out, so Home agrees. One call however many repositories (`archivedAmong`); if it fails, they stay ready.

## What `GET /ready` must answer for Notifications

Found by looking at the seeded team's page. Each is a case the page gets wrong or works around today.

1. **An agent's pull request that waits on you with no review requested of you**, matched by the author's owner (you or
   an organization you own). `waitingOn` never names the owner, and the Inbox has no ask for it.
2. **The same pull request after you approve it**, as "ready to merge", until it's merged. Approving restarts its wait,
   and an approver who never commented has no `review_people` row, so neither "longest waiting" nor `involvedId` finds
   it. Your own verdict holds back a review, never a merge (`isReady`).
3. **True counts where it folds:** how many in that repository and act, or an explicit "at least". Never a page's size
   given as a count.
4. **Gone wrong, whatever its reason:** a spent budget is an `AccountNotice` with reason `budget`, not `account`. An
   Incident goes above the rest.
5. **`since` for each item**, so "longest waiting first within each tier" holds across kinds.
6. **`times`** where the Inbox folded repeats.
7. **Limit 20 for Notifications** (Home asks for 6), `more` when there are more, and a fixed number of calls.
8. **Nothing from an archived repository,** except an invitation or a key.

## Not done

- **Looked at, December 19:** the waiting run's line (its button opens the pull request; approved there, the line
  goes) and the "Repository archived" line, at 1440 and 390 in light and dark, by `scripts/walk-inbox.ts`
  (`node scripts/look.ts --walk scripts/walk-inbox.ts`, or through look.ts on GitHub). It's the only end-to-end check
  of approving a fork's run. The pictures were reviewed and deleted.
- **Home doesn't show a run waiting for approval.** It reads only the review index, and the ask exists only in the Inbox. It comes with
  `GET /ready`, which needs a kind for it (events-log is adding `approval`); home-feed agreed not to add an Inbox read.
- **Ready to merge doesn't show for something you approved.** `isReady` now lets your own approval through when the
  pull request waits on a merger. But approving restarts the wait, so behind a long run of older pull requests (the
  seed's 100 trials) it falls out of the read of the 30 longest waiting. A second read by `involvedId` was tried and
  dropped: approvers who never commented have no `review_people` row. The folded line's count says how many were
  read (30), not how many there are.
- Both are for **events-log's `GET /ready`** (branch `home-ready-and-visits`, `ReadyShape` in
  `packages/rest/src/ready.ts`). It has agreed to add `since`, `?limit=` (up to 20), the kinds `notice`, `failed` and
  `incident`, an optional `times`, and our order. When it lands, Notifications drops `waitingOnYou` and its own Inbox
  ready read, calls `/ready` at 20, and sets its ceiling to match. It doesn't yet cover your agent's pull request that
  waits on you without a review requested of you; events-log will settle that.

## Waiting on others

- `via` in `notifications/[id].astro` and NoticeRow once platform/parity-10 lands.
- Taking the decision kind out of `lib/ready.ts` once platform/decisions-out lands.
