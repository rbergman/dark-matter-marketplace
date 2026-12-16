# Unreal C++ quality gates

Start with [Epic’s C++ standard](https://dev.epicgames.com/documentation/unreal-engine/epic-cplusplus-coding-standard-for-unreal-engine) and the project’s engine version, target and module rules, format and tidy configs, and actual build scripts. Trace one changed source file through the gate before adding machinery. Keep an existing check when it already catches the failure. The stricter profile below combines project practice on macOS with Epic’s tools. It is neither an engine default nor a requirement to install a second build system.

## Write code that survives teardown

- For persistent strong references on a reachable reflected owner, use UPROPERTY with TObjectPtr. For observers use TWeakObjectPtr and resolve at use. A bare TObjectPtr field alone does not give the collector a reflected edge. Use soft references for deferred assets. Reserve native RAII and unique ownership for non-UObject resources. Break shared ownership cycles. See [Epic’s pointer table](https://dev.epicgames.com/documentation/unreal-engine/object-pointers-in-unreal-engine).
- Give timers, delegates, async loads and tasks a teardown owner. Unbind or cancel on the matching lifecycle boundary. Assume a completion can race cancellation. Pass value snapshots to workers, return to the game thread, then recheck the weak owner and request generation before applying results. Lifetime protection alone does not make an API thread-safe.
- Initialize state, check indexes and narrowing at boundaries, and handle missing assets, bad saves and disconnects at runtime. Keep required side effects outside assertions that can compile out. Reproduce a callback arriving after travel, object destruction or a second request.

## Converge on one project gate

Map these tiers to existing recipes. Use the project’s own queue, editor and release rules. Keep the checks executable and store exceptions beside the code.

| Scope | Evidence |
|---|---|
| Standalone rules | Compile engine-independent tests with strict conversion, shadow, format and virtual-destructor diagnostics as errors. Run with supported sanitizers. Verify the runtime starts and catches an isolated known fault before relying on it. |
| Quick iteration | Check module and pointer rules, run standalone tests, build the Editor target through UnrealBuildTool (UBT), then clang-format in check mode and clang-tidy on affected project files. Include new files. Expand to dependent translation units for header, module or checker changes, or all owned units if uncertain. |
| Branch handoff | Add a non-unity, no-PCH build (`-DisableUnity -NoPCH`) and check all owned translation units. This catches accidental transitive includes. Follow [Epic’s IWYU guidance](https://dev.epicgames.com/documentation/unreal-engine/include-what-you-use-iwyu-for-unreal-engine-programming) on self-contained headers and matching header first. |
| Integration | Add project static analysis and build the Development game target. Test the cooked configuration when build flags, packaging or lifecycle paths differ. Exercise the actual Shipping target for Shipping-only behavior. |

**Compiler policy.** Share warning settings across owned modules, including project plugins. Escalate actionable diagnostics locally. Check effective flags after engine headers and toolchain overrides. Where a header masks warnings, prove it with a failing fixture before restoring just those diagnostics inside balanced project-only regions. Check region placement automatically. Enforce reflected pointer policy on both Editor and game targets where supported. Avoid global suppressions. Scope any exception to a named check, location and reason.

**Coverage.** Generate the compilation database from the matching UBT target. Compare expected project sources with actual tidy and analyzer actions by resolved path. If logs only emit basenames, count multiplicity and resolve ambiguous duplicates using action records. Fail on missing units, empty expected scope for a full run, tool errors or project findings. Accept cache results only for matching source, dependencies, flags, config and toolchain. Deduplicate analyzer checks only after comparing enabled checker sets.

**Analysis is separate.** [Epic’s static analysis instructions](https://dev.epicgames.com/documentation/en-us/unreal-engine/static-code-analysis-in-unreal-engine) distinguish the platform default analyzer from explicit Clang selection. For Clang use `-DisableUnity` on the analysis invocation itself, e.g. append `-StaticAnalyzer=Clang -StaticAnalyzerProjectOnly -DisableUnity` where supported. Disabling adaptive unity or passing flags to an earlier build does not establish this. Verify a known diagnostic reaches the gate. Clearing disabled checkers does not enable every optional checker.

## Crash and leak probes

Use ASan for supported memory faults and UBSan for undefined behavior where available. On a Mac where ASan fails its startup probe, hardened libc++ and Guard Malloc alongside UBSan can catch some faults in standalone tests. Record the coverage gap. Neither a clean compile nor these checks establish leak freedom.

Warm up, record live object and allocation baselines, repeat spawn → load → travel → teardown, allow pending work and GC to finish, then compare equivalent checkpoints. Use [Memory Insights](https://dev.epicgames.com/documentation/unreal-engine/memory-insights-in-unreal-engine) from process start for allocation call stacks and inspect reference chains for unexpectedly surviving UObjects. Separate bounded caches from monotonic growth. Turn a confirmed retention path or stale callback into a regression scenario. Report build, target, tools, executed scope and what remains untested.
