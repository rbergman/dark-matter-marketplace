---
name: go-pro
description: "Build, debug and review Go modules, package boundaries, typed errors, concurrency, generics and tests. Set up strict golangci-lint v2, race detection, coverage and vulnerability checks."
---

# Go

Start with go.mod, go.work, the module's tool directives and CI. Compare the effective compiler, module language version and support policy. If tools disagree after a directory change, compare `go env GOVERSION GOROOT GOTOOLCHAIN` inside the recipe with the selected SDK. A stale GOROOT can mix compiler and standard library releases. Avoid raising its minimum for a tooling convenience.

## Starter

For a new module choose the current supported patch from [Go releases](https://go.dev/doc/devel/release). The tested pair is Go 1.27.5 and golangci-lint 2.16.0. Pin both in the repo tool manager. Prefer the [released linter binary](https://golangci-lint.run/docs/welcome/install/local/) so dependency resolution in the application cannot change its analyzers. Check the Go version used to build the binary supports the module.

1. Run `go mod init` with the real import path. Register `go get -tool golang.org/x/vuln/cmd/govulncheck@v1.11.0`. Review go.mod and go.sum including any floor changes. Commit both.
2. Copy [lint rules](references/golangci-v2.yml) to .golangci.yml and merge the [ignore patterns](references/gitignore). Use **just-pro**'s package-go.just as justfile for a module or standalone project.
3. Run `just setup`, add a behavior and its test, then `just check`. The gate runs lint including gofumpt and gci, race-instrumented tests with a 70% statement floor and govulncheck. The audit needs database access. Use a supported race target with cgo and a C compiler. Surface unavailable checks.
4. When updating tools, rerun `golangci-lint config verify`, inspect `golangci-lint linters`, and run a real module. Require a named reason for each suppression. Keep security findings visible in CLI tools too. Run `just fix` separately and inspect edits.

## Implementation and evidence

- Put small interfaces where consumed. Return concrete types where useful. Start with concrete functions, extract generics for repeated algorithms with clear constraints. Prefer built-in min/max and standard slices/maps helpers when supported.
- Return recoverable errors. Wrap with %w when callers should match the cause, test with errors.Is or errors.As. Include the operation and a safe identifier. Use slog structured fields at the handling boundary. Avoid logging secrets and duplicate errors.
- Pass context first across blocking boundaries. Propagate cancellation into I/O and channel operations. Give every goroutine an exit and join path. The sending owner closes a channel after all sends. Use a mutex for shared invariants and bounded concurrency for fan-out. Protect against cancellation during both send and receive.
- Use named table cases, t.Cleanup and isolated temporary paths. Check cancellation, timeouts, partial reads, shutdown and copy versus alias behavior. Exercise race-sensitive paths repeatedly. A clean race run covers only observed interleavings. Fuzz parsers and round trips and preserve minimized failures.
- Split oversized functions at validation, transformation and I/O boundaries. Benchmark representative sizes before pooling or parallelizing. Report allocations and the workload alongside timing.

See [Go testing](https://pkg.go.dev/testing), [race detection](https://go.dev/doc/articles/race_detector) and [vulnerability checks](https://go.dev/doc/security/vuln/).
