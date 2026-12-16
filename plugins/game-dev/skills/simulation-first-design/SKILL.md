---
name: simulation-first-design
description: "Build a headless runner for real gameplay rules, replay seeded scenarios, explore emergence and evaluate bots or spectator simulations."
---

# Simulation-first design

## Make the game runnable twice

Expose the production step through the project’s existing test command or a thin adapter. For real-time rules see [Glenn Fiedler on fixed steps](https://gafferongames.com/post/fix_your_timestep/). Inject clock, seeded randomness and input at the boundary. Run engine-dependent physics, navigation and ability code in the engine when substituting them could change the result. Check a short recorded input trace in both rendered and headless play before scaling up.

Example interface to implement if missing:

```text
game run --scenario bridge --seed 31 --policy cautious --ticks 600 --trace run.jsonl
game replay run.jsonl --check
```

Record build, content digest, step size, scenario, policy versions, initial state and RNG streams. Each tick, feed legal commands, step the real rules, assert invariants and record decisions, events and a canonical state digest. Distinguish terminal outcomes, timeouts, crashes and skipped setups. Return failure on invalid state, missing scenario or replay divergence. Save the first differing tick and preceding inputs. Replay recorded inputs to isolate the simulation, then regenerate decisions to check the policy too.

Use stable ordering and separate cosmetic randomness. Test save/resume against uninterrupted play. Compare across machines only where promised. If physics or scheduling precludes exact replay, record external inputs and compare bounded invariants or distributions across repeated trials. State the tolerance and why. [Factorio’s tests](https://factorio.com/blog/post/fff-60) illustrate determinism checks.

## Find emergence

- Start with a known success, a known failure and an intentionally broken rule the check must catch. Track whether each mechanic was actually exercised. For causal removal use **mechanic-ablation**.
- Cross maps, seeds, starting resources and policies. Include idle, greedy, cautious and exploit-seeking agents where meaningful. Swap seats. Keep a frozen baseline and reserve unseen cases. Use **game-ai** for repertoire search.
- Example: vary route capacity and replenishment independently and together. Predict when queues should drain. Track wait tails, stranded agents, repeated states and who monopolizes access. Compare the joint change with each isolated change. Reduce surprising traces to a minimal seed, population and command prefix. Reproduce in the build before attributing an interaction to the design.
- Report outcomes by matchup, spread, worst cases and uncovered choices. A policy that never waits cannot test delayed rewards. Keep regression seeds and rotate exploration seeds separately.

## When watching is the game

Show intention before motion, the constraint that changed the decision and the eventual consequence. Let spectators follow an agent, slow down and inspect a turning point. Keep omniscient debug scores separate. Ask a viewer to predict the next choice and explain a reversal without logs. Bots can expose deadlocks. Only viewers can say whether they cared.
