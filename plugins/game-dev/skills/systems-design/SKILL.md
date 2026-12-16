---
name: systems-design
description: "Trace interactions, feedback loops, emergence and conflicting promises. Use when many features produce little depth, coupling is brittle or combinations break intended choices."
---

# Systems Design

Owns consequential interactions and feedback between rules. **game-vision** supplies priorities, **game-balance** tunes values, and **mechanic-ablation** tests whether a rule matters.

## Map causes

List the systems relevant to the question and draw directed links: what feeds, constrains, enables, or competes with what? For each important link give a concrete player-visible consequence. A matrix is useful when it clarifies this graph; its density is not a quality score.

An isolated expressive or accessibility system can earn its place without two mechanical connections. Conversely, more coupling can produce brittle tuning rather than depth. Keep only connections that serve the intended experience.

## Trace feedback and failure

1. Follow a resource or advantage around a closed loop. Does it amplify, stabilize, oscillate or stall?
2. Combine rules adversarially. Check duplication, infinite conversion, trivialization, inaccessible states and strategies that dominate across contexts.
3. Define actual invariants at system boundaries. Do not impose arbitrary caps where unbounded growth is part of the game; use suitable representation and explicit failure handling.
4. Preserve surprising interactions that create valued choices. Repair harmful consequences at their cause rather than banning every unexpected combination.

Two- and three-system traces are practical starting points, not a claim that higher-order effects do not matter. There is no universal factorial growth law for every interaction graph.

## Resolve conflicting promises

Name the exact incompatible player expectations before calling a problem “cursed.” Ordinary tuning tensions may have workable solutions. If the promises truly conflict, decide which to preserve, change the contract or context, and record the accepted cost. Do not pretend implementation cleverness can fulfill incompatible requirements.

## Check depth through play

Compare approaches to the same situation. Are there different viable plans, adaptations and outcomes? Search for a dominant approach and identify when it ceases to work. Faster expert execution can itself be meaningful mastery; behavioral archetype counts and system utilization percentages are not universal depth targets.

Use simulations for explicit policies and invariants, then human play for discovery, interpretation and felt trade-offs. Report the instrument's blind spot alongside its result.

## Practitioner grounding

[Alex Jaffe, Cursed Problems in Game Design (GDC 2019)](https://www.gdcvault.com/play/1025756/Cursed-Problems-in-Game) concerns incompatible promises, rather than labeling every trade-off insoluble. The cause graph and testing sequence above are this skill's working method.
