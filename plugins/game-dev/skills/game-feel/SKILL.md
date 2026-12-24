---
name: game-feel
description: "Tune immediate control, motion, contact and feedback. Use for sluggish, weak, noisy or misleading responses, shake and hit-stop; camera framing belongs to camera-control."
---

# Game Feel

Owns the immediate relationship between input, motion, contact and feedback. **camera-control** owns framing; **audio-design** owns the mix; **game-perf** owns delivery cost.

## Diagnose before adding effects

Pick one action and describe the intended sensation. Observe input sampling, response onset, motion, contact, recovery and feedback. Is the response perceivable, interpretable and timely? A visually spectacular response can still conceal whether an action worked.

Change the cause of the complaint: acceleration, braking, collision response, input buffering or recovery may matter more than particles. Preserve intentional anticipation and commitment; responsiveness does not mean every action cancels instantly.

Gameplay actions usually respond to the press edge. DOM controls retain native click and keyboard activation; pointer cancellation and destructive actions need their own interaction contract. Prefer undo for reversible operations. Do not globally rewrite UI activation to pointer-down in pursuit of feel.

## Give feedback meaning

Use distinct layers for intention acknowledged, action performed and consequence resolved. Scale impact to significance. Confirm pickups without turning routine collection into an interruption. Check feedback lies: a hit effect on a miss, an upgrade with no effective change, or a sound for an action the simulation rejected.

For shake, route sources through one bounded accumulator. Add the offset at rendering rather than altering simulation coordinates; decay by elapsed time, not frames. Seed the shake noise so a replay reproduces it. Define whether stacked events add or take the maximum. Rate-limit hit-stop and test rapid combined events. Reduced motion scales or replaces effects without changing game state.

Flashing safety requires more than counting events: area, contrast and saturated red matter. Consult **accessibility-design** for applicable thresholds and verification; a “three flashes” counter alone cannot establish safety.

## Verify

Play the action alone and under representative load. Capture actual output when judging timing or sound. Compare with the intended sensation and record whose reaction it is. Frame-time and latency measures expose delivery problems; they cannot establish satisfaction. No universal millisecond timing card proves good feel.

## Practitioner grounding

[Steve Swink, Principles of Virtual Sensation](https://www.gamedeveloper.com/design/principles-of-virtual-sensation) treats feel as the relationship between control, simulation and sensory response. Juice serves that relationship rather than substituting for it.
