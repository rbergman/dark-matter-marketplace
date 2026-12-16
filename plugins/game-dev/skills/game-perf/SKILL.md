---
name: game-perf
description: "Profile JS/TS frame hitches and GC pressure in browser games. Choose allocation, pooling, culling or spatial query changes from measurements."
---

# Browser game performance

Replay the same production scene on target hardware. Capture frame-time tails, CPU and GPU work, allocation traces, pauses and retained heap after repeated restarts. Separate cold shader compilation, sustained load and a rare hitch. [V8’s GC overview](https://v8.dev/blog/trash-talk) explains the collector. A source pattern alone cannot establish a bottleneck.

## Match the fix to the trace

- **Allocation churn.** Replace a measured hot filter/map chain with one pass into caller-owned output. Pass a reference instead of a spread copy only if the caller needs no snapshot. TypeScript readonly forbids some writes through that reference. It guarantees neither ownership nor lifetime. Check nested queries and retained results for aliasing.
- **Frequent creation and destruction.** Pool only when reuse beats allocation in the trace. Reset timers, listeners and references, test exhaustion, and cap retained storage. Defer removals during iteration. Swap removal changes order and can break deterministic play.
- **Pairwise scans.** Build a broad phase once per step. For point centers in a uniform grid, inspect cells from floor((x−radius)/size) through floor((x+radius)/size) on each axis, then filter by actual distance. Account for object extents and wrapping. Compare with brute force on boundaries, negative coordinates, crowded cells and radii larger than a cell. Dense buckets can still cost quadratic work.
- **Rendering.** Compare lower resolution, fewer draw calls and disabled effects separately. Cull against rendered bounds with camera rotation and shake. Offscreen entities may still need simulation.
- **Retained growth.** Compare snapshots after the same teardown. Follow retaining paths through pools, event listeners and scene roots before blaming the collector.

Re-run the original workload and a contrasting scene. Compare tails and memory alongside gameplay checksums or equivalent outcomes. Reject optimizations that merely skip required work. For a browser harness use **game-verification**.
