---
name: game-ai
description: "Build and debug NPC decisions, bots and strategy search in a running game. Choose between rules, utility, planning and MAP-Elites, then test against unseen scenarios."
---

# Game AI

Start with an observable decision. For instance, a courier under time pressure should take a safe detour when the bridge closes, resume its route when it opens and never react to closures it cannot see. Record a counterexample before tuning. Specify what players can learn or exploit, including intended mistakes.

## Get one policy through real play

- Give human and bot the same legal action path. Pass a filtered observation with timestamps, memory and uncertainty. Test two worlds differing only in hidden state with the same policy seed. A decision difference needs an explanation.
- Separate perception, choice and execution. Log tick, available facts, rejected actions and reasons, component scores, tie break, chosen intent, path result and actual outcome. Reproduce stalls with the real navigation, collision and action costs. Count rejected and never-completed intents.
- Keep a cheap baseline. Use states for distinct modes with explicit exits, a tree for interruptible sequences, utility for competing needs. Normalize inputs against meaningful ranges, gate infeasible actions before scoring, use commitment or hysteresis against churn and cancel immediately on invalidation. Test starvation and emergency override. See [Game AI Pro on utility inside trees](https://www.gameaipro.com/GameAIPro/GameAIPro_Chapter10_Building_Utility_Decisions_into_Your_Existing_Behavior_Tree.pdf).
- Plan over preconditions and effects when order creates opportunity. Use bounded lookahead or Monte Carlo tree search when a cheap, faithful forward model can distinguish consequences. Budget expansions, recheck before acting and fall back on timeout. A learned policy needs affordable rollouts, stable observations and an evaluation advantage over the scripted baseline. Measure worst-case decision cost under crowd load.

## Search for a repertoire

Use **simulation-first-design** for the runner. Enumerate small spaces exactly. Compare a larger search to uniform random sampling at equal rollout cost. For one objective, try local mutations first. For different *effective styles*, use [Mouret and Clune’s MAP-Elites](https://arxiv.org/abs/1504.04909). [Fontaine et al.](https://arxiv.org/abs/1904.10656) demonstrate deck search, not a guarantee for live agents.

1. Encode valid policy parameters (detour tolerance, reserve threshold). Freeze rules, budget, opponents and training seeds. Score delivered cargo by deadline, reject illegal runs. Define descriptor bins from **observed** behavior, e.g. route changes per trip and fraction spent waiting. Define no-trip behavior explicitly. Check for correlated axes and cells filled by idling.
2. Evaluate initial candidates, then sample occupied cells, mutate their winners within bounds and replay. Replace only a weaker occupant in the same cell. Log attempts, invalids, actual rollouts, occupied bins and quality by bin. Empty cells may mean poor search or impossible combinations. Changing bins requires rebinning the evidence.
3. [scripts/archive.py](scripts/archive.py) is a dependency-free reference kernel. Import search in a project test. Supply immutable profiles, seeded draw(rng) and mutate(profile, rng), and evaluate(profile) returning (integer bin tuple, finite score) or None for infeasible profiles. Close over a common scenario suite, record replays there and surface runner failures as errors. The search seed controls proposals only.
4. Re-evaluate noisy incumbents and challengers on matched fresh trials before trusting rank or cell. Freeze finalists, cross-play them against baseline, each other and exploit-seeking responses on held-out maps, opponents and seeds. Swap seats. Report spread, behavior drift and worst matchups. Retuning on that set spends it. [Uncertain quality diversity](https://arxiv.org/abs/2302.00463) explains selection bias.
5. Replay representative wins, failures and surprising neighbors in the shipping decision path at target tick rate. Compare against the baseline blind where possible. Ask a player what they anticipated, how they adapted and whether the difference mattered. Keep a versioned profile with regression scenarios only after that check. A diverse archive can still feel like one opponent.
