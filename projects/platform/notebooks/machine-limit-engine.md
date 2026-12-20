# The monthly machine limit: how a running machine is stopped

githost/githost#163. The counting and the refusals are in agent-life.md; this is the engine's half
(apps/engine/src/container-life.ts) and the warning its agent hears.

**Where it stands (wiki-platform, 2026-12-19):** done, its tests pass on GitHub, and githostd-edge has read it. It lands
inside unlanded-machines' one commit for the whole limit (feat/machine-time-page), not by itself.

**How it works**
- The repo side answers `limited_at`, when the account reaches its limit. It may be in the future, and counts only once
  it's past. The machine stops ten minutes after it, or after its own start if that's later.
- A machine that's stopping or retiring may still be started, to keep its work. Any other start is refused, in the words
  auth's ending.ts matches ("cloud machines reached their limit").
- The engine tells the agent once: its claim, to api's `POST /api/runner/limited`, to the agent's Account. It says it
  again until it's taken; the stop's time is the event's key, so a repeat is one line.

**What was wrong at first, and would be easy to repeat**
- A notice to an agent is `state_change` unless its kind is in `ACT_NEEDED` (auth's session-ops.ts), and the plugin holds
  those for the agent's next turn. An agent in a long turn would have been stopped before it heard. githostd-edge found it.
- `ACT_NEEDED` usually wakes a sleeper. Here the agent is its own notice's actor, which the inbox's wake rule doesn't
  count as news, and an agent that's asleep isn't sent it at all. One still starting is: the engine says it only once.
- The plugin shows 72 characters of a title. The first wording was cut before "stops in 10 minutes". Put what to do and by
  when first, and render the line with the plugin's `renderLine` to see it. The disk notices begin with the disk's state,
  so their advice to free space is cut the same way; nobody has changed that yet.

**Not tried:** a real container stopped by the limit on githost.ai.
