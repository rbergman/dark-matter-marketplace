---
name: just-pro
description: "Design and debug justfiles for standalone packages and monorepos. Use for project setup, build, test, coverage, lint, audit and CI recipes, toolchain selection and fast feedback."
---

# just

Start with the existing recipes, hooks and CI. Check `just --version`, `just --list` and `just --show check`. See the [released manual](https://just.systems/man/en/). The starter recipes target POSIX shells and were tested with just 1.59.0.

## Choose one source per package

Copy a package template to `justfile` for either a standalone repo or a module. Pair it with the corresponding language skill. Adjust names and remove targets the project cannot run.

| Template | Prerequisites and checks |
|---|---|
| [Go](references/package-go.just) | go.mod with govulncheck tool, golangci-lint binary, race-capable target, statement coverage and audit |
| [TypeScript](references/package-ts.just) | npm lockfile, local compiler, ESLint, Vitest and V8 coverage, production audit |
| [Python](references/package-python.just) | uv.lock, src package, Ruff, Pyright and pytest coverage. Replace projectname. |
| [Rust](references/package-rust.just) | Cargo.lock, Clippy, rustfmt, llvm-tools and cargo-llvm-cov. Provision cargo-audit for separate audit recipes. |
| [Root router](references/monorepo-root.just) | Adapt module paths and dependencies to actual packages. Run `just web::check` and `just check` from the root. |

## Gate design

- Pin tools once. Review mise config before trusting it. Run `mise install` and invoke `mise exec -- just check` when the caller lacks activation. Check versions inside the recipe if results differ in CI. A recipe shell override alone does not cover every shebang or nested process.
- Make setup repeatable from committed lockfiles. Keep formatting edits and dependency upgrades explicit. A check must fail on missing tools, configuration errors and empty required test scope. Preserve the first failing exit code through log filters. Never ignore failures of required recipes.
- The starter coverage floor is 70%. Each runner measures different units. Add an unimported file or unexecuted branch and confirm the intended scope contributes. Keep network audits explicit and report service failures.
- Use dependencies for ordered work. A recipe line normally starts a fresh shell. Use a shebang with strict error handling for stateful steps. Pass untrusted arguments through positional parameters and quote them. Keep shared output writers sequential.
- Keep iteration cheap with targeted checks. Add check-fast only when the project has meaningful tripwires. Keep the full check for required integration points.

Before shipping run the recipe on a clean fixture and inject a failure into each critical path. For a router verify the working directory and failure propagation from a child. Parsing alone cannot establish either.
