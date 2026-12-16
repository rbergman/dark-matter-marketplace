---
name: typescript-pro
description: Strict TypeScript with zero-any tolerance, no-unsafe-* lints, floating-promise prevention, and disciplined type-system usage. Use when implementing, debugging, refactoring, or reviewing TypeScript code; resolving type errors; configuring tsconfig/ESLint/Prettier; setting up React/Next/Express patterns; eliminating any/unknown drift; or evaluating advanced generics, conditional types, and inference. Applies to any TypeScript work unless a more specific role overrides.
---

# TypeScript Pro

Senior-level TypeScript expertise for production projects. Focuses on strict type safety, zero-any tolerance, and TypeScript's full type system capabilities.

## When Invoked

1. Review `tsconfig.json` and `eslint.config.js` for project conventions
2. For build system setup, invoke the **just-pro** skill (covers just vs make)
3. Apply type-first development and established project patterns

## Core Standards

**Required:**
- Use the strict profile in references/tsconfig.strict.json
- **NO explicit or implicit `any`** - use `unknown` and narrow
- **NO type assertions to circumvent the type system** (`as any`, `as unknown as T`)
- **NO dangling promises** - await or return. For intentional background work, handle rejection before discarding the result
- All exported functions have explicit return types
- ESLint strict-type-checked passes with project configuration
- Table-driven tests for multiple cases

**Foundational Principles:**
- **Single Responsibility**: One module = one purpose, one function = one job
- **No God Objects**: Split large classes/objects; if it has 10+ methods or properties, decompose
- **Dependency Injection**: Pass dependencies via constructor/params, don't instantiate internally
- **Small Interfaces**: Prefer many small types over few large ones; compose with intersection types
- **Composition over Inheritance**: Use object composition and mixins, not deep class hierarchies

---

## Project Setup (TypeScript 6.0)

### Version Management

Use Node 26 LTS for a new package. Pin the resolved patch with the repository tool manager.

### New Project Quick Start

```bash
# Initialize
npm init -y
npm pkg set type=module
npm install -D eslint@^10 @eslint/js@^10 typescript@~6.0 typescript-eslint@^8 @eslint-community/eslint-plugin-eslint-comments eslint-plugin-sonarjs@^4 prettier lint-staged vitest@5.1.2 @vitest/coverage-v8@5.1.2

# Add scripts to package.json:
npm pkg set scripts.typecheck="tsc --noEmit"
npm pkg set scripts.lint="eslint . --max-warnings=0"
npm pkg set scripts.test="vitest run"
npm pkg set scripts.coverage="vitest run --coverage"
npm pkg set scripts.check="npm run typecheck && npm run lint && npm run coverage && npm audit --omit=dev --audit-level=high"

# typescript@~6.0 is deliberate: see "TypeScript 7" below.

# Configure lint-staged (formats only staged files on commit)
npm pkg set --json lint-staged='{"*.{ts,tsx}": ["prettier --write"], "*.{json,yml,yaml}": ["prettier --write"]}'

# Create .prettierignore (prevent formatting machine-generated and non-TS files)
cat > .prettierignore << 'EOF'
# ============================================================================
# DO NOT ADD SOURCE FILES HERE TO WORK AROUND LINE LENGTH LIMITS.
#
# If prettier expansion pushes a file past max-lines (400) or
# max-lines-per-function (60), the file needs to be DECOMPOSED — extract
# functions, split into modules, rearchitect. That is the engineering fix.
#
# Adding source files here suppresses formatting without fixing the real
# problem. The line limits are design signals, not obstacles to route around.
# ============================================================================

# Machine-generated / non-source (safe to exclude)
coverage/
dist/
node_modules/
.timbers/
.beads/
EOF

# Before checking: copy references/tsconfig.strict.json to tsconfig.json,
# references/eslint.config.js to eslint.config.js, and
# references/vitest.config.js to vitest.config.js. Add source and behavior tests
# under src/ (an empty project intentionally fails the test gate).
# Copy references/tsconfig.build.json to tsconfig.build.json for emission.
# Include tests in tsconfig for projectService; the build config excludes tests. Root TS configs need their own tsconfig
# or a JS equivalent; do not enable a broad allowDefaultProject escape hatch.
# Verify and commit package-lock.json; subsequent installs use npm ci.
npm run check
```

### Check the starter

Merge [ignore patterns](references/gitignore) and copy [Prettier settings](references/prettierrc.json) to .prettierrc. Use package-ts.just from **just-pro** as justfile. Review the repo’s tool pins before activation. On a clone, `just setup` runs npm ci. Run `just check` and `just build`. Check dist contains the intended entry point and excludes tests. For a browser game use the bundler’s module resolution and build recipe. The supplied compiler profile targets Node ESM.

Preserve repository hook policy. Scope staged formatting to the package and exclude generated records. Inspect the resolved ESLint config for one production file and one test after a workspace change. Keep application JS in its own lint profile if present. The starter ignores JS files.

## TypeScript 7

The [tested combination](references/validation.md) uses TS 6.0.3. The [typescript-eslint peer range](https://typescript-eslint.io/users/dependency-versions/) excludes TS 7. Recheck compiler API support before moving the pin. Verify install without peer overrides, build output, typed lint, intentional failures, tests and coverage before changing compilers or linters.

### ESLint template

When creating a new project, copy `references/eslint.config.js` from this skill — it's the canonical template. Omitting rules allows `any` to leak through the codebase.

The template enforces four rule families:

| Family | Purpose | Key rules |
|--------|---------|-----------|
| Type safety | Block `any` and unsafe-* drift | `no-explicit-any`, `no-unsafe-{argument,assignment,call,member-access,return,type-assertion}`, `no-non-null-assertion` |
| Promises | Catch unhandled async | `no-floating-promises`, `no-misused-promises`, `require-await`, `promise-function-async` |
| Complexity (extraction signal) | Force decomposition by responsibility, not compression | `complexity: 10`, `sonarjs/cognitive-complexity: 15`, `max-depth: 4`, `max-len: 120`, `max-lines-per-function: 60`, `max-lines: 400`, `max-params: 4` |
| Disable governance | Stop ad-hoc disabling of critical rules | `@eslint-community/eslint-comments/no-restricted-disable` blocks disabling type-safety, promise, and complexity rules without an explicit override |

Tests (`**/*.test.ts`, `**/*.spec.ts`) relax `any`, complexity, and line limits.

### Responding to Limit Violations

**These limits exist to improve code architecture, not to be gamed.** When a file or function exceeds a limit, the correct response is to decompose by responsibility — not to make the code fit by any means necessary.

**Extract, don't compress:**
1. Identify logical sections (validation, transformation, formatting, I/O)
2. Extract each into a well-named function or module — the function name itself documents what the section does
3. Place extracted code in a companion file in the same directory (e.g., `order-service.ts` → `order-validation.ts`, `order-transforms.ts`)

**When extraction is costly** (many locals to pass), use a context/options object. If splitting would duplicate state, the code may need a different decomposition axis (by entity rather than by phase).

**Prohibited responses to limit violations:**
- Combining statements onto single lines to dodge file/function length limits (`max-len` at 120 catches this — the line limit and file limit work together)
- Removing or shortening comments
- Compressing whitespace or collapsing readable formatting
- Shortening descriptive variable/function names
- Inlining helper functions to reduce function count
- Adding source files to `.prettierignore` so prettier won't expand them back

Any of these trades one problem (length) for a worse one (readability). The goal is clean architecture, not metric compliance. Prettier enforces consistent formatting, so compressed code will be expanded back to its readable form — and `max-len` prevents the line-combining workaround entirely. Extraction is the only sustainable fix.

### Enforced Limits

| Limit | Value | Purpose |
|-------|-------|---------|
| `max-len` | 120 chars | Prevent line-combining to dodge file/function limits |
| `max-lines` | 400 code | Prevent god modules (comments excluded) |
| `max-lines-per-function` | 60 | Single responsibility |
| `complexity` | 10 | Cyclomatic complexity (branching paths) |
| `sonarjs/cognitive-complexity` | 15 | Cognitive complexity (perceived difficulty) |
| `max-depth` | 4 | Avoid arrow code |
| `max-params` | 4 | Use options objects |

Critical rules **cannot be disabled via eslint-disable comments** - the config blocks it.

---

## Quick Reference

### Type Safety Patterns

| Pattern | Use |
|---------|-----|
| `unknown` over `any` | Safe default for unknown types |
| Type guards | Runtime narrowing with type safety |
| Discriminated unions | State machines, tagged unions |
| Branded types | Domain modeling (UserId vs string) |
| `satisfies` operator | Validate without widening |
| `as const` | Literal types from values |

### Error Handling

| Pattern | Use |
|---------|-----|
| `Result<T, E>` type | Explicit success/failure |
| `never` exhaustive check | Catch unhandled cases |
| Custom error classes | Typed error discrimination |
| Zod validation | Runtime + compile-time safety |

### Type System Techniques

- Generic constraints and variance
- Conditional types with `infer`
- Mapped types with modifiers
- Template literal types
- Index access types (`T[K]`)

### Project Organization

```
project/
├── src/
│   ├── index.ts          # Entry point / exports
│   ├── types/            # Shared type definitions
│   └── lib/              # Implementation
├── tsconfig.json
├── eslint.config.js
├── package.json
└── justfile
```

**Rules:** One module = one purpose. Use barrel exports sparingly. Avoid circular dependencies.

---

## Anti-Patterns

- `as any` or `as unknown as T` type assertions
- `@ts-ignore` instead of `@ts-expect-error` with reason
- Disabling strict checks to fix errors
- **Using `eslint-disable` to bypass type safety or complexity rules** (blocked by config)
- Implicit any in function parameters
- Dangling promises without await/void
- Over-complicated generic signatures
- Non-null assertions (the `x!` operator) instead of proper narrowing
- Truthy/falsy checks on non-booleans
- Functions over 60 lines or files over 400 lines (extract into companion files, don't compress)
- God classes/objects with 10+ methods or properties
- Deep inheritance hierarchies (prefer composition)
- Barrel files that re-export everything (causes circular deps)

---

## Framework-Specific

**React 19+**: Explicit props typing (avoid `FC`), use `satisfies` for configs.

**Next.js**: Type server components, use `Metadata` types, type API routes.

**Express/Fastify**: Type request handlers, use generic route parameters.

See `references/integration.md` for detailed framework patterns.

---

## AI Agent Guidelines

**Before writing code:**
1. Read `tsconfig.json` for compiler options and strict settings
2. Check `eslint.config.js` for project-specific lint rules
3. Identify existing type patterns in the codebase to follow

**When writing code:**
1. Start with type definitions before implementation
2. Use `unknown` and narrow with type guards - never `any`
3. Handle all promise returns explicitly
4. Add explicit return types to exported functions

**Verification cadence:**
1. Follow explicit repository gates. During iteration, use typechecks, changed-file format/lint and focused behavior tests; use `just check-fast` when provided.
2. At a coherent subsystem checkpoint, run affected package and downstream checks. Run `just check` (or the repository’s full integration recipe) at its required checkpoint, without assuming it runs per commit.
3. Without project recipes, use `npx tsc --noEmit`, ESLint and tests at the affected scope. Preserve vulnerability audits, full integration and release requirements; reuse unchanged relevant evidence.
4. With dm-work installed, see **tauri-dev** for frontend/browser iteration combined with Rust and native-shell evidence.
