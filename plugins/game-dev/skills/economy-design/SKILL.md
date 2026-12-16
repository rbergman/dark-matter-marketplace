---
name: economy-design
description: "Design resource sources, sinks, pools, conversions and economic feedback. Use for currencies, hoarding, scarcity, trading and arbitrage; number tuning belongs to game-balance."
---

# Economy Design

Owns sources, sinks, pools and conversion rules. **game-balance** tunes an existing economy; **progression-systems** owns growth pacing; **incremental-design** owns accumulation as the main activity.

## Draw the flow

For each resource record where it enters, where it leaves permanently, what converts it, what holds it, and who controls those operations. Transfers are not sinks; a currency spent into another player's wallet remains in circulation. State quantities and time units explicitly.

Add a currency only when it separates a useful decision, audience, pacing constraint or exchange boundary. More currencies can conceal value and raise learning cost. A sink should purchase a valued possibility or sustain a meaningful constraint; a tax that exists only to delete excess money may feel arbitrary.

## Model decisions over time

Simulate representative new, typical, expert and returning players. Include hoarding, nonparticipation, repeated optimal routes, trading where available, and failed runs. Plot balances, time to a valued purchase, affordability and changes in viable choices. An average hides players stranded at either extreme.

- Positive feedback can reward success while accelerating inequality or snowballing.
- Negative feedback can stabilize a system while making accomplishment feel erased.
- Scarcity can create decisions or merely force repetition. Ask which behavior the constraint produces.
- Crafting can transform excess stock, but arbitrage cycles can create unbounded output. Trace closed conversion loops, rounding and transaction boundaries.

Separate price inflation from larger balances: prices, supply, velocity, distribution, purchasing power and tradable goods matter. A money-supply ratio or Gini value alone cannot diagnose economic health.

## Verify

Check conservation where intended, issuance, destruction, integer/precision boundaries, duplicate rewards, save/load and transaction idempotency. Test a full purchase-and-use loop. Simulations establish consequences under their policies, not what humans value or whether earning feels satisfying.

## Basis and limits

[Project Horseshoe 2019, Economics & Games](https://www.projecthorseshoe.com/reports/ph19/ph19r7.htm) distinguishes tokens, sources, sinks and the designer’s control over them. This skill deliberately supplies no universal currency-count, inflation, sink-ratio or inequality target. Choose those from the game's exchange rules and player goals, then validate them against actual behavior.
