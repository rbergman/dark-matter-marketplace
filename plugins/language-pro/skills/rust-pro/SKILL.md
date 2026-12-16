---
name: rust-pro
description: >-
  "Boring Rust" — clone freely, simple control flow, max-strictness lints with mechanical enforcement, ownership-honest code that compiles and reads cleanly. Use when implementing, debugging, refactoring, or reviewing Rust code; resolving borrow checker errors; tuning Cargo lints; choosing between Arc/Rc/Box; designing trait boundaries; or evaluating whether a clone is the right call. Applies to any Rust work unless a more specific role overrides.
---

# Rust Pro

Senior-level Rust expertise following "Boring Rust" principles. Correctness over cleverness. One way to do things. Local reasoning.

## Fresh crates and upgrades

Read Cargo.toml, Cargo.lock, workspace inheritance, features and CI first. Pin one toolchain with the repository’s manager. For new projects use edition 2024 with a tested stable release ([Rust releases](https://blog.rust-lang.org/)). This starter was exercised on Rust 1.100.1. Set package.rust-version to the oldest compiler you actually support. Run the minimum compiler separately from current Clippy. Edition compatibility alone says nothing about lint availability.

1. Create a package with cargo new. Merge [Cargo lint levels](references/cargo_lints.toml), [Clippy thresholds](references/clippy.toml), [rustfmt settings](references/rustfmt.toml) and [ignore patterns](references/gitignore). For a workspace move both lint tables under workspace.lints and opt in with `[lints]` and `workspace = true` in each member. Document the crate and public API before running strict checks.
2. Commit Cargo.lock. For the **just-pro** package-rust.just template provision rustfmt, clippy, matching llvm-tools and cargo-llvm-cov (tested with 0.9.4). Run `just setup` then `just check`. This checks format, workspace targets, warnings as errors, 70% line coverage and doctests. Run `just audit-ci` separately with cargo-audit and a current advisory database. Keep existing stricter gates.
3. On upgrades inspect [Clippy configuration](https://doc.rust-lang.org/clippy/configuration.html), compiler diagnostics and `cargo clippy -- -W help`. Resolve unknown or renamed lints. Check default and supported non-default feature sets and target triples. Only combine mutually compatible features. Inspect CARGO_TARGET_DIR before any cleaning and isolate coverage outputs from shared builds.

## Ownership and failure

Use plain values, slices and borrows before reference counting. A small clone at an ownership boundary can simplify a lifetime. Measure allocation and contention before cloning in a hot loop. Arc manages shared lifetime, while synchronization protects shared state. Keep lock guards out of suspension points. Give spawned work an owner, a cancellation path and a way to observe failures.

Prefer typed library errors, attach operation context at application boundaries, and keep error chains. Handle missing elements and integer conversion explicitly. Use exhaustive matches on owned enums. Exercise empty, oversized and malformed input and partial shutdown. The [patterns](references/patterns.md) illustrate tradeoffs. For game systems see [Bevy ECS](references/bevy.md).

## Strictness and exceptions

The starter escalates compiler warnings, Clippy pedantic, nursery and cargo groups and selected restrictions. Review new diagnostics before changing versions. It rejects common panic paths, unchecked conversions, dropped futures and unexplained suppressions. These checks cannot prove panic freedom. Test exceptions in clippy.toml cover selected assertions and access patterns only.

Use a narrow `#[expect(..., reason = "...")]` with a test for the invariant. Stale expectations fail the gate. Keep the existing requirement for explicit human authorization before introducing or changing unsafe code. Isolate approved exceptions in a dedicated module. Document the invariant at every unsafe operation and enforce preconditions inside safe wrappers. A safety comment alone cannot establish soundness.

## Quick Reference

### Error Handling

```rust
// Libraries: thiserror for typed errors
#[derive(Debug, thiserror::Error)]
pub enum ConfigError {
    #[error("missing field: {field}")]
    MissingField { field: &'static str },

    #[error("failed to read file")]
    Io(#[from] std::io::Error),
}

// Applications: anyhow with context
pub fn load_config(path: &Path) -> anyhow::Result<Config> {
    let content = fs::read_to_string(path)
        .context("failed to read config file")?;

    toml::from_str(&content)
        .context("failed to parse config")
}

// Option handling: explicit, never silent
let user = users.get(&id)
    .ok_or_else(|| Error::NotFound { id: id.clone() })?;
```

### Iteration: loops for effects, chains for pure transforms

The shipped lint set (pedantic) pushes *toward* idiomatic iterator use — fighting it with manual loops everywhere loses. The boring rule:

```rust
// Pure transformation, short and linear → iterator chain
let total: f32 = probes.iter()
    .filter(|probe| probe.faction == target)
    .map(|probe| probe.damage)
    .sum();

// Body propagates errors (?) or mutates state → for loop
for record in records {
    let parsed = parse(record).context("bad record")?;
    store.insert(parsed)?;
}
```

Limits for chains: no nested closures, no side effects inside closures, no `try_fold`/`scan` cleverness when a `for` loop reads plainly. When in doubt, write the loop.

### State Machines

```rust
pub enum ConnectionState {
    Disconnected,
    Connecting { attempt: u32, started: Instant },
    Connected { session: Session },
}

impl ConnectionState {
    pub fn connect(&mut self) -> Result<(), Error> {
        match self {
            Self::Disconnected => {
                *self = Self::Connecting {
                    attempt: 1,
                    started: Instant::now(),
                };
                Ok(())
            }
            Self::Connecting { .. } => Err(Error::AlreadyConnecting),
            Self::Connected { .. } => Err(Error::AlreadyConnected),
        }
    }
}
```

### Builder Pattern (bon crate)

```rust
use bon::Builder;

#[derive(Debug, Builder)]
pub struct ServerConfig {
    #[builder(default = 8080)]
    port: u16,
    host: String,  // Required
    #[builder(default)]
    timeout: Option<Duration>,
}

let config = ServerConfig::builder()
    .host("localhost".to_string())
    .build();
```

### Newtype Pattern

```rust
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct UserId(String);

impl UserId {
    // Explicit generic, not `impl Into<String>` (impl_trait_in_params is denied)
    pub fn new<S: Into<String>>(raw: S) -> Result<Self, ValidationError> {
        let s = raw.into();
        if s.is_empty() {
            return Err(ValidationError::Empty("user_id"));
        }
        Ok(Self(s))
    }

    pub fn as_str(&self) -> &str { &self.0 }
}
```

### Concurrency and tests

For concurrent I/O bound the number of requests, propagate errors with context and decide whether a failed sibling cancels or drains the rest. Test failure during shutdown. Dropping a future does not undo completed external effects. The starter restricts select macros as a project policy.

Use direct assertions in tests. Preserve failing property-test seeds. Test malformed inputs, conversion bounds and transitions after failure. Keep modules in foo.rs with child modules in foo/. Split large modules by responsibility rather than compressing code.
