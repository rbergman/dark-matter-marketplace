# Vector arcade rendering

Use this treatment when it fits the art direction. Establish one reference frame with the player, a hazard, a reward and the busiest background. Assign contrast and shape by gameplay priority.

- Inspect silhouettes at gameplay scale with all effects off. Give hazards a distinct contour and movement cue so hue never carries the warning alone.
- Build crisp paths with Graphics. Reuse immutable GraphicsContext geometry across instances and keep its lifetime with the group. Transform the instance for movement. Rebuild only when the shape changes.
- Keep a sharp core over a dim, wider copy. If bloom earns its cost, try blurring a bounded effects layer behind the core. Compare GPU time and edge clipping against the unfiltered frame. Keep HUD text out of the blur.
- Give particles a purpose and a lifetime. Under pressure shed decoration before telegraphs. Let reduced-motion settings suppress shake and repeated pulses while preserving impact feedback.
- Compare normal, reduced-effects and grayscale captures at the smallest supported viewport. Ask a player to point out the next danger during motion. A still frame cannot establish when they saw it.

These are art-direction suggestions. See Pixi’s [Graphics guide](https://pixijs.com/8.x/guides/components/scene-objects/graphics) for geometry ownership.
