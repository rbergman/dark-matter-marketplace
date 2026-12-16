---
name: cpp-pro
description: "Implement, debug, refactor and review portable C++ with explicit ownership and lifetimes, strict compiler and lint gates, complete static-analysis coverage, sanitizer probes and leak checks. Use for C++ libraries, applications and engine-independent code; keep engine object models and build rules in the engine-specific skill."
---

# C++ Pro

Read the project's language standard, supported compilers and platforms, build recipes, dependency policy, format and lint configuration first. Keep its build system and required gates. Check the installed toolchain's documentation before selecting flags; upstream development documentation can describe unavailable features. Trace one changed translation unit through the existing checks before adding machinery.

## Ownership and lifetimes

Apply the [C++ Core Guidelines](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines), especially R.1, R.21, R.30, F.43 and CP.2:

- Prefer values and RAII for memory, files, locks and other resources. Use unique ownership by default; use shared ownership only when the lifetime is truly shared and break cycles with weak observers. Prefer the rule of zero to custom copy, move and destruction code.
- Make ownership transfer explicit in interfaces. Raw pointers, references, spans and string views are borrows: identify the owner and invalidation conditions. Never return a reference or view into a dead local, temporary or invalidated container. Check captures, moved objects and views across callbacks or suspension points.
- Give every asynchronous operation a teardown owner. Cancel or join work and assume completion can race cancellation. Revalidate owner and request identity before applying results. Shared ownership protects lifetime, not thread safety; establish synchronization and avoid data races.
- Initialize state, validate indexes and narrowing at boundaries, and report recoverable failures through the project's error model. Keep required side effects outside assertions that can compile out. Test malformed input and partial initialization as well as success.

Framework-managed objects may require a different ownership model. Follow that framework's rules rather than wrapping its managed objects in standard smart pointers indiscriminately.

## Strict, executable checks

Share a warning policy across owned libraries, executables and tests. Treat actionable warnings as errors. For Clang/GCC, start with `-Wall -Wextra -Wpedantic -Werror` and deliberately evaluate conversion, sign-conversion, shadow, format and non-virtual-destructor diagnostics; use the supported equivalent on other compilers. These groups are not exhaustive or identical across compilers. Check effective commands, not just configuration intent. See [GCC warning options](https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html) and [Clang diagnostics](https://clang.llvm.org/docs/DiagnosticsReference.html).

Run the project's formatter in check mode and [clang-tidy](https://clang.llvm.org/extra/clang-tidy/) with an explicit, version-supported check set. Configure selected findings to fail the gate; `--warnings-as-errors` promotes findings but does not enable checks. Keep exceptions beside the affected code or configuration, scoped to a named diagnostic, location and reason. Do not hide owned-code findings through global suppression or third-party header exclusions.

Build self-contained headers and check owned translation units without unity builds or precompiled headers at the repository's handoff checkpoint. This exposes accidental transitive includes. Include new files and affected dependents when headers, flags or checker policy change. Verify configuration-dependent behavior in the actual release target, including assertions being disabled.

For new portable code, merge the [starter checks](references/clang-tidy.yml) into .clang-tidy. Verify with `clang-tidy --verify-config` and inspect `clang-tidy --list-checks` from the source directory. Run `clang-tidy -p build src/example.cpp` against a real database, adapting paths. Include owned headers through a project-specific header filter. This subset was exercised on clang-tidy 21.1.7 and 23.1.7. Recheck it on upgrades. Use engine-specific settings for engine modules.

## Prove analyzer coverage

Use a compilation database or equivalent action records from the matching target, configuration and toolchain. Compare the expected owned sources against actual tidy and analyzer actions by resolved path. Resolve duplicate basenames using action records. Fail a full run for missing units, empty expected scope, tool failures or project findings. Accept cached evidence only when source, dependencies, flags, toolchain and checker configuration match.

[Clang Static Analyzer](https://clang.llvm.org/docs/ClangStaticAnalyzer.html) and clang-tidy overlap but do not have identical purposes or enabled check sets. Inspect actual enabled checkers before deduplicating runs. Do not assume deleting a disabled-check list enables optional checkers. Prove a known diagnostic reaches the gate with an isolated disposable fixture; remove the fixture afterward. A clean analyzer run covers only the analyzed code and modeled paths.

## Dynamic and leak probes

Use supported [ASan](https://clang.llvm.org/docs/AddressSanitizer.html) and [UBSan](https://clang.llvm.org/docs/UndefinedBehaviorSanitizer.html) configurations for memory errors and undefined behavior. Instrument compilation and link the final executable with the compiler driver and required runtime. Make reports fail the gate, symbolize them and prove both runtime startup and detection with isolated known faults before trusting a clean run. These tools inspect executed paths and selected fault classes, not all possible behavior.

Use [ThreadSanitizer](https://clang.llvm.org/docs/ThreadSanitizer.html) in a separate supported configuration for concurrency changes; it cannot be combined with ASan. Check platform and toolchain support. A fallback such as library hardening or Guard Malloc can catch some faults but is not equivalent sanitizer coverage; record what remains untested.

Check leaks explicitly with [LeakSanitizer](https://clang.llvm.org/docs/LeakSanitizer.html) where supported, or a platform allocation profiler. Verify detection is enabled and exercise shutdown. Also warm up, record live allocation baselines, repeat create → use → teardown, drain pending work, and compare equivalent checkpoints. Reachable retained objects can evade leak detectors; distinguish bounded caches from continued growth and inspect ownership chains. Turn confirmed retention or stale callbacks into regression scenarios. A clean compile or ASan run alone does not prove leak freedom.

## Verification cadence and handoff

During iteration run affected behavior tests plus changed-scope format, lint and compile checks. At a coherent handoff run the repository's required gate, expand to dependent units for shared changes, and verify analyzer coverage and relevant sanitizer scenarios. Preserve broader integration and release gates without repeating unchanged checks gratuitously.

Report exact revision, target, toolchain, commands, executed scope, failures and untested paths. Distinguish verified evidence from assumptions; neither static analysis nor instrumented tests prove overall correctness.

## Related skills

- **unreal-engine** (dm-game, when installed) — UObject ownership, UBT, engine lifecycle and packaged-target verification. This skill works without dm-game; use the project's framework documentation when it is absent.
