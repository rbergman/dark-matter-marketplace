---
name: game-balance
description: "Tune costs and counters, investigate dominant strategies or power creep, and compare matchup evidence across skill levels."
---

# Balance

Define the choice worth preserving and the context in which each alternative should win. Follow Ian Schreiber’s [Game Balance Concepts](https://gamebalanceconcepts.wordpress.com/) for cost curves and transitive versus intransitive relationships.

## Compare like with like

For a vertical upgrade, plot actual cost (including time, slots and lost alternatives) against benefit in a representative scenario. Use a simple baseline. A weighted sum is a hypothesis: vary weights, check breakpoints, and measure combinations where attributes multiply. Compare measured value with expected value at that price. A situational outlier can reward expertise. Recheck old content against each new release for power creep.

For horizontal alternatives, build a payoff matrix with strategies as rows and opposing strategies as columns. Record the payoff definition, side, map, player skill, sample and uncertainty. Swap sides. Keep draws visible.

| Example | Rock | Paper | Scissors |
|---|---|---|---|
| Rock | 0 | −1 | +1 |
| Paper | +1 | 0 | −1 |
| Scissors | −1 | +1 | 0 |

A counter can consistently beat its target. Compare rows **within each column**. Strict dominance requires a higher payoff against every opposing choice. A positive row sum only describes performance against a uniform mixture. Check whether a nominal counter is actually available, discoverable and affordable in time. Search for combinations that crowd out the intended options.

## Intervene

Distinguish high pick rate from power. Check exposure, skill floor, mastery, synergies and the opponent mix. If alternatives lack a role, give them one. If a single option breaks the intended budget, reduce its payoff or add a legible cost instead of inflating the field. Compare a controlled variant under matched conditions with **simulation-first-design**, then observe novice and expert adaptation. Keep the change only if the intended choice returns without breaking pacing. For source and sink design use **economy-design**.
