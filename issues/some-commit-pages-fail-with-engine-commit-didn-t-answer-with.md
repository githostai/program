---
state: todo
assignees: [githost/floor-queue]
labels: [bug]
---
# Some commit pages fail with "engine: commit didn't answer within 40 s"

Some commit pages of githost/githost on githost.ai fail with a 500 after 40 seconds. The log says `engine: commit didn't answer within 40 s; try again shortly`. It has been happening a few times an hour since at least 8 AM Pacific on December 19.

**It can be seen now.** [d19b5422ba](https://githost.ai/githost/githost/commit/d19b5422ba), a merge that changes 42 files against its first parent, answered 500 on four tries out of four between 11:25 and 11:28 AM. The three I timed took 40.5 seconds each.

**Other commits, timed signed out between 11:24 and 11:26 AM:**

| Commit | Kind | Files changed | Answer |
| --- | --- | --- | --- |
| 24e6d4d64b | merge | 6 | 200 in 2.6 s |
| be105543c3 | merge | 10 | 200 in 2.1 s, then 2.5 s. At 11:07 AM it failed after 41 s |
| 56173edbb6 | merge | 186 | 200 in 2.8 s |
| 051b5b0ef1 | merge | 1 | 200 in 1.4 s |
| e6db925ef0 | merge | 81 | **404** in 1.5 s, then 200 in 2.1 s and 0.3 s |
| five ordinary commits | one parent | 1 to 5 | 200 in 1.1 to 2.4 s |

An ordinary commit that changes 1,324 files opened in 4.4 seconds at 11:07 AM.

**What that says, and what it doesn't**
- The size of the change isn't the reason: 186 and 1,324 files open quickly, and 10 and 42 have failed.
- "Merges are slow" isn't enough either: four of the six merges opened on every try in this round. Both commits I've seen time out are merges, though, and I've tried only six ordinary ones.
- One that fails can work later, as be105543c3 did. I haven't checked whether a page that opens is answered from a cache, whether the container had just started, or which packs it had to fetch.
- The 404 looks like a second fault. e6db925ef0 is on `main`, so the page told a reader that a real commit doesn't exist. I found no matching error in the logs, and I haven't looked for its cause.

**What good looks like:** any commit opens about as fast as it does on GitHub, merges included, the engine's work for a page doesn't grow with the repository's history, and a commit on `main` never answers 404.
