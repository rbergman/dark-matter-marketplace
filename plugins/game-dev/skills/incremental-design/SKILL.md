---
name: incremental-design
description: "Design accumulation, automation, waiting, resets and offline progress as play. Use for idle games and incremental layers; general resource flows belong to economy-design."
---

# Incremental Design

Owns accumulation, automation and resets as the main activity. **economy-design** owns flows, **progression-systems** owns general growth, and **motivation-design** owns reasons to continue and stop.

## Model the next decision

For geometric purchase prices `c(n)=b*r^n`, `r>1`, the next `k` purchases cost `b*r^n*(r^k-1)/(r-1)`. Handle `r=1` separately. Distinguish marginal price, total purchase cost and cumulative spending. Model production, unlock multipliers and time-to-next-valued-purchase together.

A wall is growing waiting time without a useful new decision. It can support anticipation, signal a reset, or simply drive players away. Plot waits and unlocks under plausible purchase policies; an optimal bot does not establish human patience. Avoid assuming that the newest generator must always dominate or that a fixed growth ratio works across the game.

## Reset with a reason

Specify what is lost, retained, gained and newly possible. Preview the consequence before commitment. Compare the journey before and after resetting: merely replaying the same waiting with a slightly larger number may not earn the loss. A sawtooth of rising power and resets is one structure, not a genre requirement; finite and narrative incrementals can end instead.

## Automate the obsolete task

Automation should change what the player decides, not just remove the last interaction. Unlocks can alter resource relationships, control or goals; another tab is not inherently more meaningful than another tier. Check whether complexity arrives with enough context to use it.

## Offline behavior is a contract

Define accrual rate, cap, elapsed-time source, suspended processes, negative time, clock changes and save reconciliation. Show what was earned and what stopped. Neither a mandatory offline penalty nor active income always exceeding offline income is a universal rule; choose the intended relationship and test it.

## Satire and verification

A spoof still needs its intended decisions to work. If deliberately frustrating tuning is the artistic point, establish that with Bob and test whether it lands; do not quietly substitute broken pacing for satire.

Check large-number notation, overflow, purchase rounding, bulk buys, resets, offline return and late-game waits. Simulations verify explicit policies; human play establishes anticipation, fatigue and meaning.

## Practitioner grounding

[Anthony Pecorella, The Math of Idle Games, Part I](https://www.gamedeveloper.com/design/the-math-of-idle-games-part-i) models cost and production growth. [His GDC 2015 slides](https://media.gdcvault.com/gdc2015/presentations/Pecorella_Anthony_Idle_Games_The.pdf) examine idle loops; neither supplies a universal cadence or the only public evidence about the genre.
