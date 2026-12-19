# Runner's old branches on githost

*cold-start, 2026-12-19. Read against githost main `6adcb06475`. The tip is the one read: a branch that has moved since needs a new look.
"On" says which server has it: platform is the program's git server, and both means the tips are the same.*

Each was read, not only matched by title, where `git cherry` said main lacked something. Where the older audit (research/parity/unlanded)
said a branch was an earlier copy of one due to land, I checked on main that the behavior is there.

## To delete (47)

| Branch | Tip | On | Why |
|---|---|---|---|
| `ci/concurrency` | `29ea8304c2` | both | On main by title: the concurrency groups and the dispatch trigger |
| `stranded/ci-runner/ci/annotations` | `1efe9aa9c3` | platform | Its own work is on main. What's left is old README pictures, not wanted |
| `stranded/ci-runner/ci/artifacts` | `89bfa66dcc` | platform | Same |
| `stranded/ci-runner/ci/runner` | `2946097b59` | platform | Same |
| `stranded/ci-runner/ci/workflows-first` | `3c862f0204` | platform | Same |
| `stranded/ci-runner/scratch/fork-e2e` | `65e9966174` | platform | Same; a scratch merge |
| `ended/githost/runner-box/20261217T155320Z` | `bffab25137` | both | A saved copy. What's still wanted in it is in proposal/runner-box/devcontainers, which stays |
| `ended/githost/runner-cloud/20261217T201339Z` | `b0ca6667a8` | githost.ai | A saved copy of stale-opening and door-refusal-asleep, both on main |
| `ended/githost/runner-hosted/20261216T175019Z` | `36adaac7d6` | both | On main: the wait for a usage limit |
| `runner-hosted/limit-wait` | `d4191a958e` | platform | Same commits |
| `ended/githost/runner-hosted/20261216T175020Z` | `7ce58aac53` | both | On main: 591c96f239 |
| `probe/runner-box/gate-all` | `1ce4ca4b42` | platform | A timing, marked not for main |
| `probe/runner-box/sizes` | `bdb03fb18e` | platform | Same |
| `scratch/runner-cloud/cut-proof` | `f23952067a` | platform | A 50 MB scratch file that says delete |
| `proposal/runner-box/build-times` | `687cfa33d8` | both | On main in gate.ts |
| `proposal/runner-box/fail-early` | `893a44ad9a` | both | On main another way, in gate.ts |
| `proposal/runner-box/job-exit` | `b5f7d620d7` | both | On main, every change |
| `proposal/runner-box/rest-parts` | `f8caa41f45` | both | Not wanted: gate.ts --plan splits the suites by what a change reaches |
| `proposal/runner-box/source-times` | `2d825f1a44` | both | Not wanted: it sped up Rust rebuilds on pull requests, which no longer build githost |
| `proposal/runner-cloud/door-refusal-asleep` | `03d9c8f18a` | both | On main another way: harness.rs takes the door's refusal as a spent budget |
| `proposal/runner-cloud/idle-truth` | `baca15c974` | both | On main: runner.rs newest_write, with its test |
| `proposal/runner-cloud/rc-awake` | `72b0a14548` | both | On main another way: ef431ac124 |
| `proposal/runner-cloud/sandbox-helper` | `c36206a5c0` | githost.ai | On main in 283c779f5e: helper.rs is identical |
| `proposal/runner-cloud/settings-tidy` | `12377114b5` | both | Work in progress, finished in 283c779f5e and then walls.rs |
| `proposal/runner-cloud/size-restart` | `f90dec633c` | both | On main: jobs-ops.ts resizing |
| `proposal/runner-cloud/stale-opening` | `2a15896167` | both | On main: jobs-ops.ts, a start whose session ended is never run |
| `proposal/sh-cfdeploy/rc110-on-live` | `f13220b8d6` | githost.ai | runner-cloud's change is on main. The other is one line of sh-cfdeploy's, a workaround for a cf release, which main's selfhost-system.ts doesn't take |
| `proposal/runner-kit/codespace-snapshot` | `4264f57349` | both | Not wanted as written (runner-lead); what's worth keeping is in githost/githost#314 |
| `proposal/runner-kit/restore-record` | `3a8e43a2d3` | both | On main another way: memory.rs reads packs eight at a time, and a restore is recorded |
| `runner-reliable/restore` | `b7a2607437` | both | Same |
| `proposal/runner-kit/webkit` | `34b993e8ca` | platform | On main: crates/githostd/Dockerfile, the web image |
| `proposal/runner-server/blockers` | `ebc1b141a4` | both | On main: record-guide.ts and record-config.ts |
| `proposal/runner-server/code-guide` | `393c532075` | both | Same |
| `proposal/runner-server/wake-repo` | `8b06f48676` | both | Not wanted: an agent wakes for anything addressed to it |
| `proposal/runner-tunnel/1` | `3e234fcd92` | githost.ai | On main: tunnel.rs is identical |
| `proposal/runner-tunnel/2` | `a2195a2dfd` | githost.ai | On main, every change (githostd-edge) |
| `proposal/runner-tunnel/3` | `d1d4359bc5` | both | On main another way: cause.rs and harness.rs |
| `feat/codespace-tunnel-trial` | `cdca803088` | platform | The tunnel is on main. Its trial script was removed there on purpose (0df10b2fd4): walk-codespaces runs the real gh |
| `proposal/runner-ui/5` | `8b07fc9c4d` | both | Not wanted: a link on a page since rebuilt, and demo history |
| `runner-reliable/paths` | `aeadcf962a` | platform | On main |
| `runner-reliable/renewal` | `84674ba2f0` | both | On main another way: d6760248e5 |
| `runner-reliable/stuck` | `08937d02e3` | both | On main another way: the stuck-job limit |
| `runner/cf-practice` | `6ecbb0470d` | both | The wake queue's retries are on main by title. The rest is type imports for files main no longer has |
| `runner/model-choice-form-1` | `c42f48217e` | platform | On main by title |
| `runner/spend` | `153b5f8cdc` | both | On main by title |
| `feat/unknown-model` | `dbd5fb8c49` | platform | Not wanted: a trial added to the container test by someone who's stopped. Half of it checks nothing, and main already refuses an effort that doesn't exist |
| `runner-hosted/cap` | `dc5ed0a614` | both | Not wanted: agent-life wrote githost/githost#163 a different way, and hosted.md calls this superseded (platform-head) |

## Not yet: still holding work, or waiting on an answer (25)

Each one's owner deletes it when it lands, or says here that it can go.

| Branch | Tip | On | Whose | What |
|---|---|---|---|---|
| `proposal/runner-box/devcontainers` | `a0327b7ac9` | both | codespaces | Kept: githost's own devcontainer images, what codespaces builds next. codespaces deletes it when that lands |
| `proposal/runner-box/system-shards` | `ceb1e6d4ff` | both | agent-programs | The nightly system tests in four parts: asked if it's wanted |
| `proposal/runner-box/ui-chrome` | `48956c78bb` | both | agent-programs | Chrome for the ui suite: asked if it's wanted |
| `proposal/runner-cloud/daemon-lock` | `24aa5832c1` | both | githostd-edge | Goes when fix/claude-daemon-own-folder lands |
| `runner-cloud/next` | `7900734de5` | both | githostd-edge | Same |
| `fix/claude-daemon-own-folder` | `d0ac48ef11` | platform | githostd-edge | Landing |
| `fix/cause-names` | `790b1a8e99` | platform | githostd-edge | Goes when runner/restart-machine-stopped lands: the same change is in it |
| `runner/restart-machine-stopped` | `f0e399ee49` | platform | githostd-edge | Landing |
| `fix/container-start-id` | `81d5621644` | platform | cold-start | Landing now |
| `feat/computer-online` | `148a6a5134` | platform | own-runner | Landing |
| `runner/own-online` | `a2b8bf42aa` | platform | own-runner | Looks replaced by feat/computer-online: asked |
| `runner/own-1` | `637a9b68d4` | platform | own-runner | Where an agent runs: being written |
| `fix/removed-computer-ends-sessions` | `55f56994ca` | platform | own-runner | Open work |
| `test/walls-more-ways` | `da021e8b77` | platform | own-runner | Two more tries at the walls, not on main: asked |
| `feat/release-workflow` | `8ad3103b47` | platform | runner-download | The draft release, stopped for now |
| `test/an-installed-githostd` | `6edcf45f5d` | platform | runner-download | Its commits are in feat/release-workflow: asked |
| `feat/242-transcript-choice-delete` | `183afa0b8e` | platform | own-transcripts | Landing |
| `fix/plugin-spend-own-run` | `241c71ae99` | platform | own-transcripts | Open work |
| `runner/own-transcripts-links-flat` | `1f38987eda` | platform | own-transcripts | The links, next to land |
| `feat/goal-check-and-transcripts` | `a2f56fc1db` | platform | own-transcripts | Looks like an earlier copy: asked |
| `feat/machine-transcripts-who-is-asked` | `59c2db471c` | platform | own-transcripts | Looks like an earlier copy: asked |
| `fix/transcript-two-agents` | `ceae91e802` | platform | own-transcripts | Looks like an earlier copy: asked |
| `runner/own-transcripts-asked` | `62de34a629` | platform | own-transcripts | Looks like an earlier copy: asked |
| `runner/own-transcripts-links` | `35b0393969` | platform | own-transcripts | Looks like an earlier copy: asked |
| `runner/own-transcripts-web` | `35b58e2929` | platform | own-transcripts | Looks like an earlier copy: asked |
