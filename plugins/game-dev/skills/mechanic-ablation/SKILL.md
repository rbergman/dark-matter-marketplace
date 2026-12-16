---
name: mechanic-ablation
description: "Test whether removing a mechanic, currency or readout changes play. Diagnose flat metrics and blind bots before recommending a cut."
---

# Mechanic ablation

This plugin adapts component removal experiments to games. Use **simulation-first-design** for the runner. Define the expected effect, smallest consequential difference and relevant population before comparing.

1. **Exercise.** Trace eligibility, activation and downstream reads in the actual loop. Count opportunities and uses by policy and scenario. If unused, report UNEXERCISED and supply a case that needs it. Trace every consumer of a shared variable.
2. **Sensitivity.** Make a controlled, conspicuous change along the intended causal path. Check that it reaches the expected event and outcome. If the instrument misses it, report INVISIBLE and fix the probe or policy. Detecting an extreme change still gives no assurance about subtle ones.
3. **Ablate.** Restore baseline first. Disable the feature including its costs and downstream effects. A zero-valued parameter may leave branches active. Prefer an isolated flag or disposable copy and verify baseline restoration. Pair seeds, scenarios and fixed policies. Show per-case changes and tails. Then allow adaptation to expose strategies a frozen policy misses.
4. **Verdict.** Report LIVE for a demonstrated effect and distinguish magnitude from desirability. Report no material effect *in tested conditions* only when uncertainty fits inside the declared tolerance. Otherwise report inconclusive. Keep rare consequential counterexamples.

A bot reading state can miss the entire purpose of a displayed value. Compare human decisions with and without the cue. A redundant scoring rule can still carry fiction or teach the player. Check that role with the owner before cutting it.
