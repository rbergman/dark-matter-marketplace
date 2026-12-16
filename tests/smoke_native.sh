#!/usr/bin/env bash
# Usage: bash tests/smoke_native.sh [go|rust|cpp|router|bevy]
set -euo pipefail
skills="$(cd "$(dirname "$0")/../plugins/language-pro/skills" && pwd)"
recipes="$skills/just-pro/references"
scratch=$(mktemp -d "${TMPDIR:-/tmp}/dm-native.XXXXXX")
trap 'rm -rf "$scratch"' EXIT
export CARGO_TARGET_DIR="$scratch/target"

reject() {
    local diagnostic=$1
    shift
    if "$@" > "$scratch/log" 2>&1; then
        echo "Expected failure from $*" >&2
        exit 1
    fi
    grep -F "$diagnostic" "$scratch/log" || { cat "$scratch/log" >&2; exit 1; }
}

smoke_go() {
    cp "$recipes/package-go.just" justfile
    cp "$skills/go-pro/references/golangci-v2.yml" .golangci.yml
    go mod init example.com/fixture
    go get -tool golang.org/x/vuln/cmd/govulncheck@v1.11.0
    printf '// Package fixture exercises the gate.\npackage fixture\n\n// Add returns a sum.\nfunc Add(left, right int) int { return left + right }\n' > add.go
    printf 'package fixture\n\nimport "testing"\n\nfunc TestAdd(t *testing.T) {\n\tif Add(2, 3) != 5 {\n\t\tt.Fatal("sum")\n\t}\n}\n' > add_test.go
    just setup
    just check
    printf '\n//nolint\nfunc bad() int { return 0 }\n' >> add.go
    reject nolintlint just lint
    reject '1 of 2 statements covered' just coverage-check
}

smoke_rust() {
    cargo init --edition 2024 --name fixture --lib --vcs none
    cp "$recipes/package-rust.just" justfile
    cp "$skills/rust-pro/references/"{clippy,rustfmt}.toml .
    cat "$skills/rust-pro/references/cargo_lints.toml" >> Cargo.toml
    cat > src/lib.rs <<'RUST'
//! Smoke test.

/// Return a sum.
pub fn add(left: u64, right: u64) -> u64 {
    left + right
}

#[test]
fn adds() {
    assert_eq!(add(1, 2), 3);
}
RUST
    cargo generate-lockfile
    just setup
    just check
    printf '\n/// Check unwrapping.\npub fn bad(value: Option<i32>) -> i32 { value.unwrap() }\n' >> src/lib.rs
    reject 'unwrap_used' just lint
}

smoke_bevy() {
    cargo init --edition 2024 --name fixture --lib --vcs none
    echo 'bevy_ecs = "=0.20.1"' >> Cargo.toml
    sed -n '/^```rust$/,/^```$/p' "$skills/rust-pro/references/bevy.md" | sed '1d;$d' > src/lib.rs
    cargo test --lib | grep 'test consume_once ... ok'
}

smoke_cpp() {
    cp "$skills/cpp-pro/references/clang-tidy.yml" .clang-tidy
    clang-tidy --verify-config
    echo 'int twice(int n) { return n * 2; }' > clean.cpp
    clang++ -std=c++20 -Wall -Wextra -Wpedantic -Werror -fsyntax-only clean.cpp
    clang-tidy clean.cpp -- -std=c++20
    echo 'int broken() { int *ptr = nullptr; return *ptr; }' > broken.cpp
    reject clang-analyzer-core.NullDereference clang-tidy broken.cpp -- -std=c++20
}

smoke_router() {
    cp "$recipes/monorepo-root.just" justfile
    for package in api-go web; do
        mkdir -p "packages/$package"
        printf 'setup:\n    touch ready\ncheck:\n    test -f ready\n' > "packages/$package/justfile"
    done
    just setup
    just check
    test -f packages/api-go/ready
    test -f packages/web/ready
    mv packages/web/ready packages/web/disabled
    reject 'test -f ready' just check
}

if [[ $# == 0 ]]; then set -- go rust cpp router bevy; fi
for suite in "$@"; do
    case "$suite" in go|rust|cpp|router|bevy) ;; *) exit 2 ;; esac
    mkdir "$scratch/$suite"
    (cd "$scratch/$suite"; "smoke_$suite")
    echo "$suite passed"
done
