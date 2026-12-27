# Unreal C++ quality gates

Start with [Epic’s C++ standard](https://dev.epicgames.com/documentation/unreal-engine/epic-cplusplus-coding-standard-for-unreal-engine) and the project’s engine version, target and module rules, format and tidy configs, and actual build scripts. Trace one changed source file through the gate before adding machinery. Keep an existing check when it already catches the failure. The profile below combines project practice with Epic’s tools; it is not an engine default. With dm-lang installed, **cpp-pro** owns portable C++ guidance. It is optional: the gates below and linked engine documentation support Unreal-only installations without another plugin or build system.

## Write code that survives teardown

- For persistent strong references on a reachable reflected owner, use UPROPERTY with TObjectPtr. For observers use TWeakObjectPtr and resolve at use. A bare TObjectPtr field alone does not give the collector a reflected edge. Use soft references for deferred assets. Keep non-UObject resources under native RAII ownership; never substitute standard shared ownership for UObject GC. See [Epic’s pointer table](https://dev.epicgames.com/documentation/unreal-engine/object-pointers-in-unreal-engine).
- Give timers, delegates, async loads and tasks a teardown owner. Unbind or cancel on the matching lifecycle boundary. Assume a completion can race cancellation. Pass value snapshots to workers, return to the game thread, then recheck the weak owner and request generation before applying results. Lifetime protection alone does not make an API thread-safe.
- Handle missing assets, bad saves and disconnects at runtime. Keep required side effects outside checks that can compile out in Shipping. Reproduce a callback arriving after travel, object destruction or a second request.

## Keep headers granular

A header edit recompiles, and re-lints, every file that sees it. One widely included header can make most of a module rebuild for a one-line change.

- Give each header one concern: types and functions that change for the same reason. If its name needs "and", split it. Length alone is no reason to split.
- Put a new type in the header of its concern or in a new one, not in a big header because everything already includes it.
- Forward-declare types used by pointer, reference or TObjectPtr, and include their headers in the .cpp. Keep small value types in small headers, so holding one by value does not pull in a system. Follow [Epic's IWYU guidance](https://dev.epicgames.com/documentation/unreal-engine/include-what-you-use-iwyu-for-unreal-engine-programming); add no collecting headers.
- Keep dialogue, field lists and tuning tables out of headers that reflected classes include. Keep helper structs without reflection, and engine-independent logic, out of the UCLASS header.
- Before splitting existing headers, rank them by commits that changed them times .cpp files that see them. Cut barely used header-to-header includes first. Split in one coordinated, move-only change when few branches touch those files, then keep the rule as work touches the rest.
- Predict the saving by replaying past commits against the planned headers, and count each change for the part that holds its lines now. In one project with 66 .cpp files, the simple model promised 36 to 51% fewer recompiled files from splitting the eight worst headers. The replay after the split gave 13%, because the class headers stayed whole. A struct held by value inside one of them cost another 4 points: 44 files kept seeing its tuning values.
- A move can break more than the build. Search for tools that name the old file: checks picked by path, scripts that parse the header, and assets that record a source hash.

## Converge on one project gate

Map these tiers to existing recipes. Use the project’s own queue, editor and release rules. Keep the checks executable and store exceptions beside the code.

| Scope | Evidence |
|---|---|
| Standalone rules | Compile engine-independent tests with strict project diagnostics as errors and supported sanitizers; verify detection with an isolated known fault. Apply portable ownership and lint policy here, separately from UObject GC. |
| Quick iteration | Check module and pointer rules, run standalone tests, build the Editor target through UnrealBuildTool (UBT), then clang-format in check mode on affected project files. Include new files. |
| Branch handoff | Add a non-unity, no-PCH build (`-DisableUnity -NoPCH`) of all owned translation units. This catches accidental transitive includes. Follow [Epic’s IWYU guidance](https://dev.epicgames.com/documentation/unreal-engine/include-what-you-use-iwyu-for-unreal-engine-programming) on self-contained headers and matching header first. |
| Integration | Add project static analysis and build the Development game target. Test the cooked configuration when build flags, packaging or lifecycle paths differ. Exercise the actual Shipping target for Shipping-only behavior. |
| Nightly, and once on the exact release commit | Run clang-tidy over all owned translation units. Small projects where it takes seconds can keep it in the quick tier. |

**Compiler policy.** Share warning settings across owned modules, including project plugins. Escalate actionable diagnostics locally. Check effective flags after engine headers and toolchain overrides. Where a header masks warnings, prove it with a failing fixture before restoring just those diagnostics inside balanced project-only regions. Check region placement automatically. Enforce reflected pointer policy on both Editor and game targets where supported. Avoid global suppressions. Scope any exception to a named check, location and reason.

**Where clang-tidy runs.** Measure its share of gate time against what it catches before making it block. In one Unreal project it took 47% of gate minutes over two days, stopped 5 of 82 gates, and none of the 14 past fixes that were read had repaired a bug seen in play. Any changed byte in an included header makes a file's cached result stale. That project moved it to a nightly run and kept the static analyzer at integration. These numbers cannot show bugs that the rules prevented or fixes made before a commit. A nightly run needs three things: someone who reads the findings and routes them the same day, limits on what an automatic fix may change, and a clean run of the exact commit before a release.

**No result is not a pass.** Record each file's own exit code. A killed or crashed process, a compile error, an unreadable config or a missing file means no result, and a nightly job without a result needs an alarm. Resolve paths in findings against the compilation database's `directory` before filtering to project files: when the engine and the checkout share a parent folder, header findings can carry relative paths and drop out unseen.

**Coverage.** Generate the compilation database from the matching UBT target. Compare expected project sources with actual tidy and analyzer actions by resolved path. If logs only emit basenames, count multiplicity and resolve ambiguous duplicates using action records. Fail on missing units, empty expected scope for a full run, tool errors or project findings. Accept cache results only for matching source, dependencies, flags, config and toolchain. Deduplicate analyzer checks only after comparing enabled checker sets.

**Analysis is separate.** [Epic’s static analysis instructions](https://dev.epicgames.com/documentation/en-us/unreal-engine/static-code-analysis-in-unreal-engine) distinguish the platform default analyzer from explicit Clang selection. For Clang use `-DisableUnity` on the analysis invocation itself, e.g. append `-StaticAnalyzer=Clang -StaticAnalyzerProjectOnly -DisableUnity` where supported. Disabling adaptive unity or passing flags to an earlier build does not establish this. Verify a known diagnostic reaches the gate. Clearing disabled checkers does not enable every optional checker.

## Crash and leak probes

Check sanitizer availability against the engine version, platform and UBT toolchain; do not assume a standalone test configuration instruments the engine target. Verify startup and detection, make findings fail the gate and record unavailable coverage. ASan and UBSan inspect executed paths and selected fault classes; neither a clean compile nor these checks establish leak freedom. Use a supported leak detector for native allocations where available, alongside the engine retention probe below.

Warm up, record live object and allocation baselines, repeat spawn → load → travel → teardown, allow pending work and GC to finish, then compare equivalent checkpoints. Use [Memory Insights](https://dev.epicgames.com/documentation/unreal-engine/memory-insights-in-unreal-engine) from process start for allocation call stacks and inspect reference chains for unexpectedly surviving UObjects. Separate bounded caches from monotonic growth. Turn a confirmed retention path or stale callback into a regression scenario. Report build, target, tools, executed scope and what remains untested.
