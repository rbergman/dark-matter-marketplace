---
name: game-design
description: "Start a new game, choose a playable slice, critique a mechanic or diagnose why play feels wrong. Routes to the common game template, simulation, AI, Unreal and specialist skills."
---

# Game design

## Starting a game

Read the brief, current build and relevant constraints. State the player decision, intended feeling and what would disprove the design. If feel is unspecified, leave it open for the owner. Build a short playable loop with a consequential choice, feedback and retry.

- Use **game-vision** for the promise and **systems-design** for interactions. Adapt the [shared game template](../game-ui-patterns/references/new-project-template.md) in the project record at kickoff. Plan shell coverage up front and build only what this slice needs.
- For art direction, choose a gameplay camera and a representative scene before producing a set. Agree on silhouette, scale, value hierarchy, palette roles, material response, lighting and motion with a reference and a counterexample. Compare an actual frame in motion, at distance, under peak effects and on the low quality tier. Can players still separate interactive objects from scenery? Store approved frames and shared render settings with the project. A screenshot diff catches drift. A person judges coherence and taste. See Valve’s [Illustrative Rendering in Team Fortress 2](https://www.valvesoftware.com/en/publications) for how art constraints guide shading.
- Decide local or shared authority before state spreads. For multiplayer, define who submits intent, validates, owns persistent results and recovers after reconnect. Prove a contested action from a remote seat early. For Unreal, use **unreal-engine**. For autonomous actors, use **game-ai**.
- Connect a reproducible scenario to the real update path with **simulation-first-design**. Use **game-verification** to check the playable build and **playtest-design** for human judgment.

## Diagnosing a mechanic

Follow a specific attempt from input to consequence. This plugin’s 5-Component Filter synthesizes Hodent’s *The Gamer’s Brain*, Swink’s *Game Feel* and Hunicke, LeBlanc and Zubek’s MDA. Pick the question that distinguishes competing explanations.

| Question | Discriminating check |
|---|---|
| Clarity | Pause before resolution. What does a newcomer predict? |
| Motivation | What alternative did the player give up and why? Immediate curiosity can suffice. |
| Response | Trace press, acknowledgment, commitment and resolution. Separate input lag from deliberate weight. |
| Satisfaction | Compare strong and weak outcomes with numbers hidden. Ask which felt earned. |
| Fit | Compare variants against the promised experience. What is lost if the mechanic disappears? |

For stateful actions define entry, commitment, cost, cancellation, interruption, chaining and exit. Try held input, simultaneous events and depleted resources. Resolve tradeoffs against the game’s promise. Keep useful ambiguity in a mystery and readable causality for a precision challenge.

For tuning use the [Numbers Policy](references/numbers-policy.md). Report the decision, evidence, limits and next discriminating test. Skip empty rubric sections.

[Routing map](references/routing-map.md) · [Detailed rubric](references/5-component-rubric.md) · [Domain checks](references/domain-guide.md) · [Examples](references/worked-examples.md) · [Test templates](references/templates.md)
