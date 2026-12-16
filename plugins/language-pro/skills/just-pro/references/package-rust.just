# Run in a package or at the workspace root. Commit Cargo.lock.
default:
    @just --list

setup:
    cargo fetch --locked
    cargo clippy --version
    cargo fmt --version
    cargo llvm-cov --version

build:
    cargo build --workspace --locked

build-release:
    cargo build --workspace --release --locked

fmt:
    cargo fmt --all --check

fmt-fix:
    cargo fmt --all

lint:
    cargo clippy --locked --workspace --all-targets -- -D warnings

fix:
    cargo clippy --fix --locked --workspace --all-targets
    cargo fmt --all

test:
    cargo test --locked --workspace

coverage:
    cargo llvm-cov --locked --workspace

coverage-check:
    cargo llvm-cov --locked --workspace --fail-under-lines 70

audit:
    cargo audit

audit-ci:
    cargo audit --deny warnings

# Run doctests separately because coverage does not run them by default.
check: fmt lint coverage-check
    cargo test --workspace --locked --doc
