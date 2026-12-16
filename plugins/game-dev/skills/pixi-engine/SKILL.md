---
name: pixi-engine
description: "Build, migrate and debug PixiJS 8 browser games. Use for canvas startup, scene ownership, asset loading, ticker integration, input transforms, GPU performance and optional vector arcade rendering."
---

# PixiJS games

Check the lockfile, browser targets, render backend and existing loop first. For a new game, start with one playable interaction in a small TypeScript entry point. Use **game-shell** for screen flows and **simulation-first-design** for headless rules. With dm-lang installed, use **typescript-pro** for type and lint settings. Keep existing project gates.

## Wire one scene end to end

1. Await [Application initialization](https://pixijs.com/8.x/guides/components/application) before mounting `app.canvas`. Size to the host. Separate CSS size, renderer resolution and world units. Recompute the camera and UI layout on resize. Choose a resolution budget on target hardware.
2. Keep a world container under the camera and a screen-space HUD outside it. Give each scene its own subscriptions, display objects and pending work. Use [Assets](https://pixijs.com/8.x/guides/components/assets) for shared loads. Show progress and retry failures. Ignore late results for replaced scenes. Unload a resource only after its last consumer leaves.
3. Use one clock owner. A v8 [ticker](https://pixijs.com/8.x/guides/components/ticker) callback receives the ticker. Its deltaMS reflects speed and clamping. Convert to seconds once. For fixed-step rules, accumulate time, bound catch-up work and interpolate snapshots for display. Decide explicitly how to handle backlog and background tabs. Keep replay and single-step independent of the browser clock.
4. Translate [pointer events](https://pixijs.com/8.x/guides/components/events) into game commands. Set eventMode and hitArea on intended targets. Convert event.global with the world container’s toLocal once. Test zoom and letterboxing. For dragging beyond a hit target use globalpointermove where appropriate. Clear held state on outside release, cancellation and focus loss. Let DOM menus own focus and block gameplay beneath them.
5. On exit detach ticker callbacks, observers and listeners. Destroy owned nodes without destroying shared textures or graphics contexts. If initialization finishes after unmount, dispose the initialized application. Exercise enter → leave during load → return and repeated restarts.

## Prove the result

Replay the same inputs headless and at different presentation rates. Compare rule snapshots at equal ticks. In a production browser build test resize, high pixel density, tab suspension, failed loads and input through a menu. Check for duplicate commands, accumulating listeners and retained GPU resources. Verify the actual backend and each advertised fallback, including shader variants.

Profile a busy scene with **game-perf**. Reuse stable geometry and textures. Add pooling only for measured allocation churn, spatial indexing for expensive candidate searches, and culling when saved draw work pays for the traversal. Validate pooled resets and compare indexed queries to brute force at cell boundaries. Keep pause, step and counters in development tools.

For an intentional neon look see [vector arcade rendering](references/vector.md). Use **game-verification** for browser evidence and human review of readability and feel.
