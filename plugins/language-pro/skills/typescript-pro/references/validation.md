# Starter validation — 2026-12-16

On macOS arm64, Node 26.13.1 / npm 11.20.0, copied the ESLint, strict
compiler, build compiler, Vitest and package justfile templates into an isolated
temporary package with one exported arithmetic function and a behavior test.
Installed from npm registry (no peer bypass): ESLint 10.17.0, @eslint/js 10.0.1,
typescript-eslint 8.76.0, TypeScript 6.0.3, SonarJS 4.2.3, eslint-comments
4.8.1, Vitest and coverage-v8 5.1.2. `npm ls --depth=0` confirmed resolution.

Commands: `just clean-build`, `just check`, `just build`, `just --list`.
All passed; one test, 100% source coverage, production audit zero findings.
These tiny fixtures validate template execution, not framework compatibility or
real-world defect detection. React/Next/Express snippets were not executed.

Negative checks: `just lint` rejected an eslint-disable of no-explicit-any via
no-restricted-disable. Adding an unimported source function made
`just coverage-check` fail all four 70% thresholds (lines 25%, functions 50%,
statements 16.66%, branches 0%). Fixtures were removed before the final pass.
A first build exposed TS6's explicit rootDir requirement; repaired and reran.
Build configuration excludes tests; Vitest discovers only source tests to avoid
running stale emitted copies. Temporary dependencies and output were removed.

Sources: [Node releases](https://nodejs.org/en/about/previous-releases),
[TS7 transition](https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/),
[typed-lint compatibility](https://typescript-eslint.io/users/dependency-versions/),
[coverage](https://vitest.dev/guide/coverage.html), Context7
`/typescript-eslint/typescript-eslint` scoped typed-preset examples, and direct
`npm view` version/peer/engine queries. Registry latest TypeScript was 7.0.2;
its native compiler lacks the API typed linting needs. The compatible starter
keeps TS6 rather than replacing the linter or bypassing peer requirements.
