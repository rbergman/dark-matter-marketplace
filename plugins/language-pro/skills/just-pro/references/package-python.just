# Python package justfile template
# Copy to your project and adjust as needed

# Default recipe - show available commands
default:
    @just --list

# Run the main application
[positional-arguments]
run *args:
    uv run --locked python -m projectname "$@"

# Install dependencies and set up environment
setup:
    uv sync --locked

# Format code
fmt:
    uv run --locked ruff format .

# Fix linting issues
fix:
    uv run --locked ruff check --fix .
    uv run --locked ruff format .

# Run all checks (lint + typecheck + tests with coverage floor)
check:
    uv run --locked ruff format --check .
    uv run --locked ruff check .
    uv run --locked pyright
    uv run --locked pytest --cov=src --cov-fail-under=70

# Run linter only
lint:
    uv run --locked ruff check .

# Run type checker only
typecheck:
    uv run --locked pyright

# Run tests
test *args:
    uv run --locked pytest {{args}}

# Run tests with coverage report
test-cov:
    uv run --locked pytest --cov=src --cov-report=term-missing --cov-report=html

# Gate: tests + coverage floor (exits non-zero below threshold; adjust as needed)
coverage-check:
    uv run --locked pytest --cov=src --cov-fail-under=70

# Add a dependency
[positional-arguments]
add +packages:
    uv add "$@"

# Add a dev dependency
[positional-arguments]
add-dev +packages:
    uv add --dev "$@"

# Update dependencies
update:
    uv lock --upgrade
    uv sync --locked

# Validate toolchain versions
doctor:
    #!/usr/bin/env bash
    set -euo pipefail
    echo "Checking toolchain..."

    command -v uv
    uv --version
    # Resolve the project interpreter; requires-python and lock metadata set its floor.
    uv run --locked python --version
    uv run --locked ruff --version
    uv run --locked pyright --version
    uv run --locked pytest --version
