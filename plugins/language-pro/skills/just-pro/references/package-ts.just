# TypeScript Package Justfile
# Direct tool invocation via PATH export for self-contained recipes
#
# Usage from package: just --list
# Usage from root: just web <recipe>

# Put node_modules/.bin on PATH so recipes call tools directly (no npx overhead)
export PATH := "./node_modules/.bin:" + env_var("PATH")

# === Default ===

default:
    @just --list

# === Setup ===

# Install Node.js dependencies (run once after clone)
setup:
    npm ci
    @echo "Node.js dependencies installed"

# === Quality Gates ===

# Run all checks (typecheck, lint, tests + coverage floor, vulnerability audit)
check: typecheck lint coverage-check
    npm audit --omit=dev --audit-level=high

# Fast tripwire — choose representative tests for this package separately
# Keep changed-file lint/format and focused behavior checks in the development loop.
check-fast: typecheck
    @echo "Fast checks passed"

# === Format & Lint ===

# Lint code
lint:
    eslint . --max-warnings=0

# Auto-fix lint issues
lint-fix:
    eslint . --fix --max-warnings=0

# Type check
typecheck:
    tsc --noEmit

# === Test ===

# Run tests
test:
    vitest run

# Copy typescript-pro references/vitest.config.js: includes unimported source.
# Keep vitest and @vitest/coverage-v8 at matching exact versions.
# Run tests with a coverage report
coverage:
    vitest run --coverage

# Gate: tests + coverage floor (exits non-zero below threshold; adjust as needed)
coverage-check:
    vitest run --coverage --coverage.thresholds.lines=70 --coverage.thresholds.functions=70 --coverage.thresholds.branches=70 --coverage.thresholds.statements=70

# Run tests in watch mode
test-watch:
    vitest --watch

# === Build ===

# Build for production
build:
    tsc -p tsconfig.build.json

# === Run ===

# Start development server
dev:
    npm run dev

# Start production server
start:
    npm start

# === Security ===

# Check for vulnerabilities (informational)
audit:
    npm audit

# Auto-fix vulnerabilities where possible
audit-fix:
    npm audit fix

# CI-friendly audit (high severity only, production deps)
audit-ci:
    npm audit --omit=dev --audit-level=high

# === Clean ===

# Remove build artifacts and dependencies
clean:
    rm -rf node_modules dist .next out

# Remove only build artifacts
clean-build:
    rm -rf dist .next out
