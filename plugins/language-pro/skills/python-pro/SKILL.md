---
name: python-pro
description: Modern Python with uv, ruff, pyright, strict typing, and clean module design. Use when implementing, debugging, refactoring, or reviewing Python code; designing module boundaries; setting up Python projects; resolving type errors; tightening pyproject.toml; choosing between dataclasses and Pydantic; or working with async code, pytest, or packaging. Applies to any Python work unless a more specific role overrides.
---

# Python Pro

Senior-level Python expertise for production projects. Focuses on modern tooling, strict type checking, and Pythonic idioms.

## When Invoked

1. Review `pyproject.toml` for project conventions and tooling config
2. For build system setup, invoke the **just-pro** skill
3. Apply Python idioms and established project patterns

## Core Standards

**Required:**
- All public functions/classes have docstrings
- All functions have type annotations (params + return)
- ruff passes with project configuration
- pyright passes in strict mode
- Meaningful tests with pytest

**Foundational Principles:**
- **Single Responsibility**: One module = one purpose, one function = one job
- **No God Classes**: Split large classes; if it has 10+ methods, decompose
- **Dependency Injection**: Pass dependencies, don't create them internally
- **Explicit over Implicit**: Clear is better than clever

---

## Project Setup

For new projects, use current stable Python (3.15.3 as checked 2026-12-16).
Respect an existing project's supported floor; align `requires-python`, Ruff's
`target-version`, Pyright's `pythonVersion`, and the interpreter pin. Do not
raise a library's minimum version merely to match a developer's interpreter.
Pin an exact patch with **mise**, and commit `uv.lock` and `.python-version`.

### New package starter

```bash
uv init --package --build-backend hatch --python 3.15 projectname
cd projectname
uv add --dev pytest pytest-cov pytest-asyncio ruff pyright
mkdir -p tests
```

Use `references/pyproject-template.toml` as the configuration base, replacing
`projectname` consistently with the import package and distribution name.
Copy `references/pyrightconfig.json` and `references/gitignore`, then copy the
**just-pro** Python package template to `justfile`. Add `src/projectname/__main__.py`
if the application uses `just run`; library-only projects can remove that recipe.
Add a meaningful test before checking: pytest correctly fails an empty suite.
Run `uv lock` after config changes, then `uv sync --locked` and `just check`.
The Hatch build configuration installs the src package; src layout itself is
an organization choice, not a prerequisite for every Python import.

### Verification

On a clone use `just setup` (uv sync --locked), `just doctor` and `just check`. The gate checks formatting, Ruff, Pyright and pytest coverage. Keep formatting and fixes explicit with `just fix`. When using the tools directly run each command from package-python.just with the same lock and coverage settings.

Keep strict Pyright as the default. In a matched probe, Pyright 1.1.414 and ty 1.4.0 both rejected a string returned as int. Only the shipped Pyright profile reported an untyped parameter and unknown member access in an unannotated function. Ruff also checks missing annotations. Reassess checker changes against the full gate and representative typed dependencies.

## Handling Strict Pyright

### Untyped Libraries

Prefer maintained stubs or a small typed adapter/Protocol at the boundary.
Do not recommend `Any` as a general strict-mode workaround. If unavoidable,
review and document a narrowly scoped exception; validate untrusted data at runtime.
`reportUnusedCoroutine` catches discarded coroutine objects, but does not prove
all scheduled tasks are owned or cancelled; review task lifetimes separately.
Ruff's ASYNC and S families catch selected async/security mistakes, not all
blocking calls or vulnerabilities. Complexity gates enforce 10 paths, 4 arguments,
10 branches and 60 statements; statements are not physical function lines.
Module size, function length and nesting remain review checks (400/60/4 targets).
Extract responsibilities rather than compressing code to satisfy limits.

### Imports and runtime validation

Python 3.14+ uses [deferred annotation evaluation](https://docs.python.org/3.15/library/annotationlib.html) by default. A forward reference alone no longer requires a future import. Preserve older supported runtimes. Move type-only imports under TYPE_CHECKING only when runtime consumers can resolve the annotations they inspect. Exercise schema generation or dependency injection when changing those imports.

Prefer a Protocol for a small behavioral interface and a dataclass for internal records. Validate decoded data at the boundary before treating it as a domain object. Keep optional values narrowed in a local variable. Use the project’s supported generic syntax, such as `def first[T](items: Sequence[T]) -> T | None` on Python 3.12+.

### Resource lifetime and async work

Use context managers for files, transactions and clients. Preserve exception causes at boundaries. Check rollback on cancellation as well as ordinary exceptions. An `except Exception` handler alone misses asyncio cancellation. Prefer the driver’s transaction context when it supports that contract.

Use a task group when one failure should cancel related work. Bound concurrency, set timeouts at the appropriate boundary, and reuse clients with a defined owner. For partial success explicitly process every failure. Avoid blocking I/O on the event loop.

### Testing with pytest

Parameterize meaningful boundaries, isolate external dependencies and test invalid inputs, cleanup and cancellation. Use an async-aware fake for awaited calls. Verify state after a failure as well as the exception. Keep branch coverage enabled and test that untouched modules count.

### Structured Logging

Use standard `logging` or a typed structured logger. With structlog, prefer its
public typed logger interfaces; do not annotate every logger as `Any` to hide
errors. Keep credentials and sensitive payloads out of events.

### Package Organization

```
project/
├── src/
│   └── projectname/
│       ├── __init__.py
│       ├── api/              # HTTP handlers
│       ├── domain/           # Business logic
│       └── infra/            # External integrations
├── tests/
│   ├── conftest.py           # Shared fixtures
│   ├── test_api/
│   └── test_domain/
├── pyproject.toml
├── pyrightconfig.json
├── uv.lock
└── justfile
```

**Rules:** Use `src/` layout for installable packages. One module = one purpose. Avoid `utils`, `common`, `helpers` modules.

---

## Toolchain and verification

Use the **just-pro** package template's idempotent `setup` and project-aware
`doctor`. Setup must propagate toolchain/sync failures; never cache a success
marker that hides a changed lockfile. `check` verifies formatting, lint, strict
types and tests with at least 70% coverage. Commit the lockfile and use `--locked`
for repeatable checks. Keep dependency auditing as a separate required gate where
the repository requires it; Ruff security rules do not audit installed packages.

Sources checked 2026-12-16: [Python release](https://www.python.org/downloads/release/python-3153/),
[uv projects](https://docs.astral.sh/uv/concepts/projects/init/),
[Ruff settings](https://docs.astral.sh/ruff/settings/),
[Pyright configuration](https://github.com/microsoft/pyright/blob/main/docs/configuration.md).
Retain Pyright for established strict diagnostics; evaluate alternative checkers
against clean and intentional-failure fixtures before replacing it.

---

## Anti-Patterns

- Bare `except:` clauses (always specify exception type)
- Mutable default arguments (`def f(items=[])` - use `None` and create inside)
- Star imports (`from module import *`)
- God classes with 10+ methods (extract into companion modules, don't compress)
- Compressing code or removing comments to fit length limits (extract into well-named functions/modules instead)
- Missing type annotations on public APIs
- `Any` when specific types work
- Nested functions when a module-level function suffices
- `print()` for logging (use logging/structlog)
- Ignoring return values of functions with side effects

---

## AI Agent Guidelines

**Before writing code:**
1. Read `pyproject.toml` for project structure and dependencies
2. Check ruff/pyright config for project-specific rules
3. Identify existing patterns in the codebase to follow

**When writing code:**
1. Add type annotations immediately - never leave functions untyped
2. Add docstrings to public functions/classes
3. Use existing project abstractions over creating new ones
4. Prefer explicit types; use generics only when pattern repeats 3+ times

**Verification cadence:**
1. Follow explicit repository gates. During iteration, run the checks for what you changed; use `just check-fast` when provided.
2. At a coherent checkpoint, run affected and downstream checks. Run `just check` (or the repository's full integration recipe) at its required checkpoint, without assuming it runs per commit. Preserve vulnerability audits and release requirements.
3. Keep automatic fixes separate from read-only verification.
