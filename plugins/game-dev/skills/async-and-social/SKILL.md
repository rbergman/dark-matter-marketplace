---
name: async-and-social
description: "Design ghosts, leaderboards, asynchronous competition and anti-snowball mechanisms for games."
---

# Async and Social

Use **unreal-engine** for real-time UE replication. These async patterns are design hypotheses. Test whether players choose to compete again and whether the losing side still has a decision.

## Asynchronous interaction

Use a local personal best or self-ghost when the game must work with one player. Shared competition needs a real opponent, recorded run or clearly labeled benchmark. Version rules and content with replay data. Verify scores before publishing a competitive rank.

| Form | What it is | Works when |
|---|---|---|
| **Ghost / replay** | A recording of another run, raced against live | The game is time- or score-scored and deterministic enough to replay |
| **Async PvP** | AI plays another player's loadout, team, or build while they are away | Loadout choice is a meaningful part of play |
| **Challenge sharing** | Players author a seed, a constraint, or a layout for others | The game has a seedable generator |
| **Passive presence** | Other players' names, marks, or traces appear in your world | Even a small population; the illusion is cheap and durable |

**Design rule: ghost data should read as a person, not a recording.** Carry the
name, the cosmetic, the moment they failed. A ghost that is just a fast line is
a benchmark; a ghost that stumbles where you stumbled is an opponent.

*Heuristic, not sourced.* Test it: show players two ghosts, one with identity
signals and one without, and ask which they wanted to beat.

---

## Leaderboards

Match the board to the comparison players want. A static record can motivate experts while hiding a newcomer’s progress.

| Type | Strength | Failure mode |
|---|---|---|
| Global all-time | Clear hierarchy | Stagnates; irrelevant to almost everyone |
| Time-limited (daily / weekly / seasonal) | Fresh competition, a reason to return | Rewards grind over skill unless the window is short |
| Segmented (friends, region, skill band) | Achievable, relevant | Prestige fragments across boards |
| Relative (top X%) | Every player can move their number | Less legible than a rank |

Compare a personal best, a nearby rival and a global record. Watch which goal leads to another attempt.

### The seed-sharing shortcut

If the game has a seedable generator, a shared daily seed gives you the whole
social layer for almost nothing: everyone plays the same run, scores are
comparable without matchmaking, and the board resets itself every day. This is
the highest ratio of social value to engineering cost available to a solo
developer, and it requires determinism — see **simulation-first-design**.

---

## Offline vulnerability

If a player's assets can be attacked while they are away, the design owes them
guardrails. Without them, the mechanic is a churn generator: the loss lands
without the player present to contest it, which is the worst possible ratio of
felt punishment to agency.

- **Shield window** after login or logout
- **Automatic defence** — structures or AI that act on the player's behalf
- **Attack rate limits** per target, not just per attacker
- **Recoverable losses** — never below a floor the player can climb back from
- **Notification** so the player learns about it from you, not from the wreckage

**Rule: a player who sleeps should not wake up to nothing.**

---

## Anti-snowball

Snowballing is when an early advantage compounds into an unrecoverable lead.
**This is not a multiplayer-only problem** — it appears in roguelike runs, in
4X games, in economic sims, and in any system with a positive feedback loop on
resources. It is included here because competitive play surfaces it first and
most brutally.

Some snowball is necessary: if an early advantage does not matter, the early
game does not matter. The failure is *unchecked* snowball, where the outcome is
determined long before the match or run ends.

**Diagnostic:** if more than ~30% of matches or runs feel decided in the first
quarter, you have a snowball problem. Track surrender rate, early quit rate, and
the point in the timeline at which the eventual winner takes a lead they never
lose. *This 30% figure is a working threshold, not a sourced benchmark — replace
it with a number measured on your own game as soon as you can.*

| Lever | Mechanism | Cost |
|---|---|---|
| **Comeback bonus** | Trailing side gets more resources, faster respawn, objective value | Can feel unearned if visible |
| **Rubber-banding** | Advantage scales inversely with lead | Feels like cheating the moment players notice it |
| **Phase reset** | New stage partially neutralises positional advantage | Can erase earned advantage wholesale |
| **Resource cap** | Ceiling on accumulated advantage | Blunt; punishes the skilled as well as the lucky |
| **Risk escalation** | Closing out requires the leader to take risk | Best of the five — preserves earned advantage while re-opening the outcome |

**Prefer risk escalation.** The other four take the lead away from the player who
earned it; risk escalation makes them spend it. This is the same principle as
`economy-design`'s *positive feedback for skill, negative feedback for time*.

**Test:** plot the eventual winner's advantage over match time across many
matches. If the curves diverge and never cross after the first quarter, no
comeback path exists regardless of what the design document claims.

---



## Cross-References

- **motivation-design** — Relatedness, and why social features retain
- **simulation-first-design** — Determinism is what makes seeds and ghosts possible
