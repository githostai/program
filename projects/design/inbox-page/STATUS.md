# inbox-page: Notifications (J5), parity row #21

*2026-12-19, later.* Notifications is on githost main, last at 7803351fed, and has been looked at signed in on
team-seed's made-up team at 1440 light and 390 dark. The pictures are on this repository's orphan branch
`shots/inbox-page` (9903c9b733).

## What it does

1. **What's ready for you comes first**, by one rule shared with Home (`apps/web/src/lib/ready-list.ts`: `threadKind`,
   `readyTier`, `readyOrder`, `wrong`, `isYours`). The order is gone wrong first (an Incident, then any account notice:
   an agent out of budget, a Claude login to sign in again, a failed build), then what asks you by name, then what your
   agents wait on you for, longest waiting first within each. Any `AccountNotice` counts as gone wrong, whatever its
   reason (a spent budget comes as reason `budget`). The list has no count beside it, because it's an offer and not a
   backlog.
2. **Your agents' pull requests** come from the review index (`waitingOnYou` in `lib/inbox/read.ts`: 3 calls, ceiling 17
   in `tests/web/budget.ts`). They fold into one line per repository and act, naming the longest waiting.
3. **Hidden from Unread and Participating, shown under All:** agents' bookkeeping, and anything from a retired agent.
4. **Folding:** messages fold by sender, and a repeated subject folds into one line with a count.
5. **One action per line:** Review, Open #n, Fund, Sign it in again, See your open work, Open them.
6. **Failures in plain words**, from the causes table (`apps/auth/src/session/ending.ts`). A read that fails says
   "Couldn't read … just now".
7. **A retired agent's notice** is information unless it handed you work (threads migration 4).
8. **On a phone:** buttons on a line of their own, 24px targets. Many repositories scroll in their own row (a hidden
   " unread" under each count made the page 4,000 px wide until the row was positioned: watch for `.sr-only` in any
   sideways-scrolling row).
9. **Messages:** a reply you sent an agent stays under its message (githost/program#185, from the agent's timeline;
   not between two people).

## Not done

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
