---
name: mise
description: Dev-tool and runtime version management with mise — the modern replacement for nvm, pyenv, goenv, rbenv, and asdf. Use when setting up a new repo, pinning Node/Python/Go/Rust/Bun versions, configuring per-project tool versions via .mise.toml or .tool-versions, wiring direnv-style env loading, debugging "wrong version active" errors, or migrating off legacy version managers. Covers mise.toml schema, env hooks, task definitions, and integration with just and CI.
---

# Mise: Modern Dev Tool Management

[Mise](https://mise.jdx.dev) is a polyglot version manager that replaces nvm, pyenv, rbenv, and most Homebrew CLI tools with a single, fast, declarative system.

**Related skills:**
- **just-pro** - Build system setup (includes mise integration patterns)
- **cli-tools** - Power CLI tools (many installable via mise)

## Why Mise?

| Problem | Old Way | Mise Way |
|---------|---------|----------|
| Node versions | nvm, fnm, volta | `mise use node@26` |
| Python versions | pyenv, conda | `mise use python@3.15.3` |
| Go versions | goenv, manual | `mise use go@1.27` |
| CLI tools | Homebrew | `mise use jq ripgrep bat` |
| Per-project versions | `.nvmrc` + `.python-version` + ... | Single `.mise.toml` |

**Benefits:**
- 1000+ tools available (`mise registry | wc -l`)
- Parallel installs, prebuilt binaries
- Works on macOS and Linux
- Declarative config in repo = reproducible environments

---

## Quick Start

### Install Mise

```bash
curl https://mise.run | sh
```

### Shell Setup

Add to your shell rc file. If using both mise and direnv (recommended), load mise first:

```bash
# ~/.zshrc - recommended order
eval "$(mise activate zsh)"
eval "$(direnv hook zsh)"

# fish: ~/.config/fish/config.fish
mise activate fish | source
direnv hook fish | source
```

For faster startup, use shims instead of (or with) activation:

```bash
# zsh: add to ~/.zshrc
export PATH="$HOME/.local/share/mise/shims:$PATH"
eval "$(mise activate zsh)"
eval "$(direnv hook zsh)"

# fish: add to ~/.config/fish/config.fish
fish_add_path -p ~/.local/share/mise/shims
mise activate fish | source
direnv hook fish | source
```

### Install Tools

```bash
mise use node@26 python@3.15.3 go@1.27.5  # Current directory
mise use -g jq ripgrep bat              # Global (all directories)
```

---

## Project Setup

### New Repo

```bash
# Pin language versions
mise use node@26 go@1.27

# Creates .mise.toml - commit it
git add .mise.toml
```

### Existing Repo (first clone)

```bash
mise trust      # Allow repo's .mise.toml
mise install    # Install pinned tools
```

### Pinning a Group of Repos Without Touching Them

mise merges config from every directory up the tree, so a `mise.toml` in a **parent folder** pins a tool for every repo beneath it — even repos with their own `.mise.toml` that don't mention that tool. Use it to hold a team's repos on an older CLI while your global default moves on, without committing anything to their repos:

```toml
# ~/Projects/<client>/mise.toml  (not in any repo)
[tools]
"github:gastownhall/beads" = "1.0.4"
```

Run `mise trust` and `mise install` in that folder once. A repo's own pin for the same tool still wins, so the parent pin only fills gaps.

**GUI apps and hooks don't run `mise activate`.** A desktop app's hooks see a bare PATH, so a tool resolved only through activation is missing there, or an older standalone copy earlier on PATH wins. Shims resolve the per-folder pin from the working directory with or without activation, so the fix is to route that PATH entry through the shim — but **only after every folder resolves a version** (a global `mise use -g <tool>@<ver>`, plus parent pins where needed). A shim with no version set fails with `No version is set for shim`, which breaks every hook that calls the tool. A shim also refuses to run in a folder whose config has an untrusted `[env]` section or template — a fresh clone or new worktree of such a repo — so cover your project root with `trusted_config_paths` in the global config (or run `mise trust` on every new clone and worktree). Then move the old copy aside rather than overwriting it. This helps only if the app's PATH includes that folder, so print PATH from a hook first.

**Install every pinned version before you add the symlink.** If a shim has to auto-install while `mise` itself isn't on PATH, it can rewrite itself into a symlink loop, and the tool then fails in every folder (seen on mise 2026.7.7). To repair it, delete the shim and run `mise reshim`. Example for beads (tool id `github:gastownhall/beads`, executable `bd`):

```bash
mise use -g github:gastownhall/beads@1.3.4   # first: a version everywhere
mv ~/.local/bin/bd ~/.local/bin/bd.pre-mise
ln -s ~/.local/share/mise/shims/bd ~/.local/bin/bd
```

### Example `.mise.toml`

```toml
[tools]
node = "26"
go = "1.27.5"
golangci-lint = "2.16.0"
python = "3.15.3"

# Project-specific tools
just = "1.59.0"
sqlc = "latest"
```

---

## Configuration Hierarchy

Mise merges configs from multiple levels:

```
~/.config/mise/config.toml     # Global defaults
  └── ~/projects/.mise.toml    # Workspace defaults
        └── ~/projects/foo/.mise.toml  # Project-specific
```

More specific configs override less specific ones.

### Global Config (`~/.config/mise/config.toml`)

Your daily-driver tools:

```toml
[tools]
# Languages
node = "lts"
python = "3.15.3"
go = "latest"

# CLI tools (replaces Homebrew)
jq = "latest"
yq = "latest"
ripgrep = "latest"
fd = "latest"
bat = "latest"
eza = "latest"
delta = "latest"
fzf = "latest"
gh = "latest"
lazygit = "latest"
just = "latest"
direnv = "latest"
starship = "latest"

[settings]
auto_install = true
```

---

## Direnv Integration

[Direnv](https://direnv.net) handles per-directory **environment variables**. Combined with mise:

- **Mise** → tool versions (node, go, python)
- **Direnv** → environment variables (DATABASE_URL, API keys)

> **Best Practice:** Keep a single source of truth:
> - `.mise.toml` → tool versions only (node, go, python)
> - `.envrc` → environment variables (DATABASE_URL, API_KEY, etc.)
>
> Don't use `[env]` section in `.mise.toml` - it creates confusion about where vars come from.

### Setup

1. Install direnv via mise:
   ```bash
   mise use -g direnv
   ```

2. Add direnv hook to shell rc:
   ```bash
   # zsh
   eval "$(direnv hook zsh)"

   # fish
   direnv hook fish | source
   ```

3. Create `.envrc` in your project:
   ```bash
   # Load mise tools for this directory
   if command -v mise &> /dev/null; then
     eval "$(mise hook-env -s bash)"
   fi

   # Project-specific environment
   export DATABASE_URL="postgres://localhost/myapp"
   export LOG_LEVEL="debug"
   ```

4. Allow the envrc:
   ```bash
   direnv allow
   ```

**Tip:** Use `.envrc.example` (committed) + `.envrc` (gitignored with secrets).

---

## Just Integration

[just](https://just.systems) and mise complement each other:
- **mise** → pins tool versions
- **just** → runs commands using those tools

**See the `just-pro` skill** for full patterns. Quick summary:

### Shell Override (recommended for teams)

```just
# Every recipe runs through mise automatically
set shell := ["mise", "exec", "--", "bash", "-c"]

build:
    npm run build

test:
    go test ./...
```

### Graceful Degradation (for open source)

```just
_exec cmd:
    #!/usr/bin/env bash
    if command -v mise &>/dev/null; then
        mise exec -- {{cmd}}
    else
        {{cmd}}
    fi

build: (_exec "npm run build")
```

### Setup Recipe

Review and trust the repository configuration before running setup. Keep `mise install` failures visible. Review any local environment file before authorizing it. Run `mise exec -- just check` to exercise the selected tools from a non-interactive shell.

## Mise vs Devcontainer

| Aspect | Mise + Direnv | Devcontainer |
|--------|---------------|--------------|
| **Isolation** | Shared host filesystem | Full container isolation |
| **Speed** | Native performance | Container overhead |
| **Setup time** | Seconds (`mise install`) | Minutes (image build) |
| **Works offline** | After first install | After first build |
| **IDE support** | Any editor, native | VS Code / JetBrains |
| **Team adoption** | Low friction | Requires Docker knowledge |
| **CI parity** | Good (mise in CI) | Excellent (same container) |

**Recommendation:** Use mise for fast local dev. Add devcontainer for hermetic reproducibility if needed. They're not mutually exclusive.

---

## Troubleshooting

### Tools not in PATH

```bash
mise doctor  # Check activation status
```

Ensure mise activates **after** other PATH modifications in shell rc.

### Shims vs Activate

- **Shims** (`~/.local/share/mise/shims`): Wrapper scripts, work without shell activation
- **Activate**: Dynamic PATH modification, faster for frequent version switching

Use both for reliability:
```bash
# Shims first (fallback), then activate (dynamic)
export PATH="$HOME/.local/share/mise/shims:$PATH"
eval "$(mise activate zsh)"
```

### Direnv + Mise

Use `mise hook-env -s bash` in `.envrc`, not `mise activate`:
```bash
eval "$(mise hook-env -s bash)"  # Correct
eval "$(mise activate bash)"     # Wrong - generates shell hooks
```

---

## Quick Reference

```bash
# Install tools
mise use node@26              # Current directory
mise use -g ripgrep           # Global

# Manage versions
mise ls                       # List installed
mise ls-remote node           # Available versions
mise outdated                 # Check for updates

# Project setup
mise install                  # Install from .mise.toml
mise trust                    # Trust current directory's config

# Maintenance
mise prune                    # Remove unused versions
mise reshim                   # Rebuild shims
mise self-update              # Update mise itself
```

---

## Further Reading

- [Mise Documentation](https://mise.jdx.dev)
- [Mise Registry](https://mise.jdx.dev/registry.html) - All available tools
- [Direnv Documentation](https://direnv.net)
