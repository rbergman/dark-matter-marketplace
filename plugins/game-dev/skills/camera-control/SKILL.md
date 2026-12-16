---
name: camera-control
description: "Design framing, follow motion, zoom, transforms and camera clocks. Use for poor visibility, disorienting motion, rotated aiming or inconsistent world/screen coordinates."
---

# Camera Control

Owns framing, motion, zoom and world/screen transforms. **game-feel** owns impact effects; **settings-and-persistence** owns stored options; **accessibility-design** owns motion alternatives.

## Separate intent from motion

Compute a target from relevant simulation state, then move the camera toward it. Keep these independently testable. Choose dead zones, velocity look-ahead, aim lead, bounds and framing to support the actual navigation or combat problem; a camera for a platformer is not automatically a camera for a spacecraft.

Use frame-rate independent damping or a spring with explicitly defined parameters. For exponential damping, `x += (goal-x) * (1-exp(-lambda*dt))`; its half-life is `ln(2)/lambda`. A spring's envelope half-life is a different contract. Tune position and zoom separately. Check fast reversals, sudden aim changes, bounds, overshoot and a long frame.

## Protect useful visibility

Name zoom factors: viewport fit, user preference, speed and encounter framing. Apply documented clamps in one place. Test narrow and wide displays; averaging threats can leave every important target badly framed.

If combat promises visible threats, define the promise jointly with AI and spawning. Zoom has a readability floor; beyond it, change attack eligibility, signal offscreen danger, or change the encounter. Do not claim every shooter must put everything that can shoot on screen.

Heading-follow is an explicit design choice. Where optional, provide a stable orientation alternative. Ease angles on the shortest arc and test every rotated overlay and visibility query.

## Use one transform

Derive render position, aim, world markers, inverse pointer mapping and visible bounds from the same camera state. Include rotation. Round-trip representative world/screen points. World-attached markers follow rendering offsets; fixed HUD does not.

Shake is a render offset, never a change to simulation position or target. **game-feel** owns accumulation and reduction settings.

## Define the clock

State pause, hit-stop, time dilation, death and focus-return behavior explicitly. Camera follow, shake and UI may need different clocks; pass them deliberately. Clamp or reset pathological elapsed time after suspension rather than flinging the camera.

## Check

Exercise spawn, fast reversal, edge/corner bounds, zoom limits, rotated aim, pause/resume, death and resize. Geometry tests verify transforms and bounds, not comfort or orientation; play the same route with motion settings enabled and reduced.

## Practitioner grounding

[Itay Keren, Scroll Back (GDC 2015)](https://media.gdcvault.com/gdc2015/presentations/Keren_Itay_ScrollBack.pdf) surveys camera techniques and argues for tailoring them to mechanics. Formulas and cross-channel invariants above are implementation guidance, not Keren's universal defaults.

Adapt the [TypeScript camera sketch](references/camera.ts) for a concrete target, mover and transform implementation.
