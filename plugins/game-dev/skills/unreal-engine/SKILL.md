---
name: unreal-engine
description: "Plan and verify Unreal Engine game development, including C++ compile and lint gates, crash and leak checks, frame time and hitch diagnosis, editor MCP, engine features, AI, replication and packaged multiplayer tests."
---

# Unreal Engine

Read the project descriptor, engine association, enabled plugins, target rules and local build recipes. Check installed headers and matching version docs before generating code. Prove the smallest vertical slice in the intended target. An editor module dependency leaking into runtime can pass PIE and break cooking.

For native code, use the [Unreal C++ quality gates](references/cpp.md) for UObject ownership, UBT, analyzer coverage and teardown. With dm-lang installed, **cpp-pro** covers portable ownership, strict builds, lint and sanitizer practice. This skill remains usable on its own; reuse existing project checks and the engine guidance below.

For low frame rate, hitches or lag that builds up during play, read [frame time and hitches](references/performance.md) before profiling or changing code.

## Editor access

For builds with Epic’s experimental [Unreal MCP](https://dev.epicgames.com/documentation/unreal-engine/unreal-mcp-in-unreal-editor) (instructions checked against 5.9):

1. In Edit → Plugins verify Unreal MCP and enable the individual toolset plugins the task needs. Restart if prompted. Check the actual local endpoint in Unreal MCP settings. With auto-start off, use the editor console command `ModelContextProtocol.StartServer`.
2. Use the connected Unreal Assistant panel or generate client settings, e.g. `ModelContextProtocol.GenerateClientConfig Codex`. Inspect the Output Log for location, especially with a source build. Merge only the intended entry into authorized project configuration. Keep control local and out of packaged builds.
3. Confirm the connected project, level and selection with a read-only query. With tool search, discover via `list_toolsets` and `describe_tools` first. Preview affected assets, edit a scoped test object, inspect the resulting properties, compile and check logs. Save only intended changes, reload and verify persistence. A tool success reply cannot prove runtime behavior.
4. If absent, check the project’s documented bridge and its supported engine version. Otherwise use existing commandlets, editor automation or manual steps. Never assume a third-party bridge shares these commands. Say which editor checks remain unrun.

## Buy back the engine’s work

Trace one interaction through existing project systems before adding a framework. Compare the stock path with the specific missing behavior, platform cost or testability constraint. Extend at that seam. For loading, effects, scatter, distance scaling and other performance work, see [engine systems to try first](references/performance.md#engine-systems-to-try-before-writing-your-own).

| Need | First spike | Probe |
|---|---|---|
| Contextual controls and focus | Enhanced Input and, if appropriate, CommonUI | Rebind, swap devices, dismiss nested screen and regain focus |
| NPC seeking a reachable location | AI Perception, Navigation, EQS for scored locations, StateTree or Behavior Tree for decisions | Lose sight, invalidate path and inspect recovery with Gameplay Debugger |
| Movement or shared abilities | Character Movement for character prediction, Gameplay Ability System where tags, effects and prediction justify it | Reject a predicted action under latency and restore resources |
| Rendering direction | Representative map, parent materials, lighting, post-process and scalability settings | Compare actual gameplay captures at lowest and target quality against the approved reference |

## When multiplayer is a goal

For online play inspect the project’s existing session service. Prove host or discovery → join → travel → play → leave in packaged builds. Exercise cancellation, failed travel, full session and host loss. Clear stale session handles, ignore callbacks from cancelled attempts, restore focus and prove a second join works. Decide whether disconnect ends the match or supports reconnect or migration before promising continuity.

Start the first shared action across a server and remote client. Decide listen vs dedicated and what remains local. For a shared pickup, the client requests through an owned actor. The server checks eligibility, distance and availability, resolves simultaneous claims once and updates authoritative state. Replicate the durable result to relevant peers, scope private inventory to its owner and derive cosmetics locally. A one-shot multicast cannot rebuild state for late joiners. Keep bot authority on the server. Reconcile rejected predictions without paying twice.

GameMode holds server-only rules, GameState shared match facts and PlayerState player facts visible to peers. Check ownership, relevancy, dormancy and bandwidth before adding per-tick RPCs. Avoid dependencies on cross-actor delivery order. See [Epic networking](https://dev.epicgames.com/documentation/en-us/unreal-engine/networking-overview-for-unreal-engine).

## Evidence ladder

Test pure rules with low-level tests, engine integration with Automation or Functional Tests, then the cooked target with project launch scripts or [Gauntlet](https://dev.epicgames.com/documentation/unreal-engine/gauntlet-automation-framework-overview-in-unreal-engine). Require the named test to execute and finish. Headless runs with NullRHI miss render and input regressions.

For online play run separate processes with loss and latency, contest the same object, disconnect, rejoin late and regain relevancy. Compare timestamped server and per-client traces for a single award, convergence and private state leaks. Check a remote player’s actual view, not just host PIE. For offline projects skip replication.
