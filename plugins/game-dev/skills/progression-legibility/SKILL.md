---
name: progression-legibility
description: "Make stacking, upgrades, caps and changing challenge understandable. Use when players cannot predict a pick’s effect; curve design belongs to progression-systems."
---

# Progression Legibility

Owns whether players can predict and recognize growth. **progression-systems** owns curves, **game-balance** owns tuning and **game-shell** owns modal/input behavior. See `references/stacking.ts` for arithmetic sketches; inspect before reuse.

## Explain the real pipeline

| Stacking | Three 20% picks | Consequence |
|---|---|---|
| Additive multiplier `1+n*p` | 1.60× | Constant increase relative to base |
| Multiplicative `(1+p)^n` | 1.728× | Compounding |
| Remaining-fraction reduction `1-(1-p)^n` | 48.8% | Approaches 100% under exact arithmetic |

These are choices, not laws assigning offense to one rule and defense to another. Additive reductions can intentionally cap; multiple modifier categories can intentionally mix. State ordering and caps, and compute displayed before/after values from the same effective-stat function used in play.

Use useful units: shots/s, seconds, distance, probability. Choose precision that reveals the actual change. Show capped or ineffective picks honestly, and remove them from a draft where appropriate. A combo readout should explain its active multiplier and break/decay rule; a hard cap is optional.

## Make challenge understandable

Give changes a perceptible cause where that serves the game: region, wave, enemy behavior, elapsed time or an explicitly disclosed adaptation. A single scalar can aid a model but cannot fully represent difficulty. `threat/power` is only a proxy; geometry, action reliability and execution change the experience.

Start from Bob's stated felt target. Select measurable anchors, solve parameters, and test the resulting situations with people. For exponential growth `T(x)=T0*exp(r*x)`, a factor `k` across `x1..x2` gives `r=ln(k)/(x2-x1)`. This verifies the curve, not a feeling of being “twice as strong.”

## Draft presentation

Show the effect, effective before/after values, stacks and relevant synergy. Choice count depends on decision complexity. Protect against held-fire selection and duplicate submission through **game-shell**; label skip, reroll and their costs. Do not infer card quality solely from selection speed.

## Check

Test pick order, rounding, caps, near-100% probabilities, save/load and displayed values against the runtime pipeline. Ask an unfamiliar player to predict a card's effect, then inspect their build understanding after use. Arithmetic tests cannot establish comprehension; bot sweeps cannot establish felt power.
