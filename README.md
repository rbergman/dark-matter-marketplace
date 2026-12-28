# Dark Matter Marketplace

A personal Codex and Claude Code plugin marketplace for workflows, skills, and agents that I use daily.

## Disclaimer

**This is my personal repo.** It reflects my workflows, preferences, and experiments. YMMV.

- Changes frequently, often without notice
- Often in an experimental state
- May contain half-baked ideas alongside polished tools
- Not designed for general consumption, but you're welcome to browse

If something here is useful to you, great. If not, no worries.

---

## Releasing changes

The [merge workflow](AGENTS.md#dark-matter-releases-codex-and-claude) includes **dm-work:plugin-propagation**. The agent landing plugin updates on main refreshes both Macs and verifies Codex and Claude against the same commit. For a merge made outside an agent session, use the [rollout procedure](plugins/workflow/skills/plugin-propagation/SKILL.md) with the merged SHA.

## Quick Start

```bash
# Add the marketplace
claude plugin marketplace add rbergman/dark-matter-marketplace

# Install plugins
claude plugin install dm-work@dark-matter-marketplace
claude plugin install dm-lang@dark-matter-marketplace
claude plugin install dm-game@dark-matter-marketplace
```

---

## Naming Convention

All components use the `dm-*` plugin prefix with semantic groupings:

| Plugin | Prefix | Example |
|--------|--------|---------|
| dm-game | Game development | `dm-game:game-design` |
| dm-lang | Language expertise | `dm-lang:typescript-pro` |
| dm-work | Workflow tools | `dm-work:browser-qa` |

---

## Repository Structure

```
dark-matter-marketplace/
├── plugins/           # Installable Claude Code plugins
│   ├── game-dev/      # dm-game: design methodology, narrative craft, sim-first, perf
│   ├── language-pro/  # dm-lang: C++, Go, Rust, TypeScript, Python, just
│   └── workflow/      # dm-work: spec shaping, repo init, browser QA, ELI5 output style
├── references/        # Non-installable reference materials
│   ├── official-plugins.md  # Official Anthropic plugins guide
│   └── lang-skill-adaptation.md  # Adapting skills + DX testing
└── README.md
```

> **Removed November 2026:** `dm-arch` plugin (skills `solid-architecture`, `data-oriented-architecture`) was deleted: neither skill was being invoked. Recover it from git history if needed.
>
> **Removed in May 2026 spring cleaning:** `dm-tool` plugin (single skill `agent-dx-cli`) was deleted. If the CLI-design-for-agents content is needed again, recover it from git history (last commit before deletion).

---

## Plugins

### dm-lang (language-pro/)

Use `dm-lang:cpp-pro` for portable C++ lifetimes, strict builds, analysis and sanitizers. Use `dm-lang:typescript-pro` for TypeScript and ESLint. Use `dm-lang:go-pro`, `dm-lang:python-pro` and `dm-lang:rust-pro` with the [package recipes](plugins/language-pro/skills/just-pro/references/) from `dm-lang:just-pro`.

Run the starter regressions from the repository root. These create disposable projects and fetch dependencies. Use the matching skill’s prerequisites.

- `bash tests/smoke_typescript.sh` needs Node 26, npm and just.
- `bash tests/smoke_python.sh` needs mise, uv, just and ripgrep. It installs an isolated Python.
- `bash tests/smoke_native.sh` runs Go, Rust, C++, router and Bevy probes. Select individual suites with `go rust cpp router bevy`. Provide just, Go with race support, golangci-lint, Cargo with Clippy, rustfmt, llvm-tools and cargo-llvm-cov, clang++ and clang-tidy on PATH for the full run.

A clean run must also reject the injected failures. The Bevy probe exercises message delivery without rendering.

### dm-work (workflow/)

Workflow tools for spec refinement, context management, and subagent delegation.

| Component | Type | Purpose |
|-----------|------|---------|
| `dm-work:plugin-propagation` | Skill | [Update and verify all catalog plugins](plugins/workflow/skills/plugin-propagation/SKILL.md) in Codex and Claude on the laptop and Grizz |
| `dm-work:mise` | Skill | Dev tool version management — replaces nvm/pyenv/goenv, direnv integration |
| `dm-work:tauri-dev` | Skill | Tauri and mixed Rust/frontend iteration, focused checks, batch integration and native acceptance |
| `dm-work:repo-init` | Skill | Initialize new repos with standard scaffolding — git, CLAUDE.md, justfile, mise, beads |
| `dm-work:browser-qa` | Skill | QA web apps via Chrome DevTools MCP — navigate, click, assert, screenshot, console/network checks |
| `dm-work:compare-options` | Skill | Settle a taste or feel decision by comparing a few real options, then cull |
| `dm-work:spec-shaping` | Skill | Shape a durable spec before implementing — interview to the goal, decision checkpoint, slice into beads |
| `dm-work:eli5` | Output style | "Talk to me like I'm 5" — small words, short paragraphs, 2 options max ([source](https://x.com/lydiahallie/status/2080378470111256907)) |

> Session pause/recovery uses Claude Code's native `/rewind`, `/compact`, and `/clear`. Set `autoCompactWindow` (100k–1M tokens) to make auto-compaction fire with headroom instead of at the context cliff, and `/compact <focus>` to steer what survives.

> **Removed November 2026:** the commit-time `sanity-review` hook. Across about 7,500 commit commands it raised seven real findings, against 213 unverified notices and 106 overrides; independent review before close covers the same ground.

> **Removed November 2026:** the `triage`, `merge`, `post-merge`, `review`, `council`, `spec`, `align-steering` and `align-agents` commands, the `council`, `evaluator`, `output-compression` and `workflow-commands` skills, and the `dm-team` plugin. Nine weeks of session history showed no one typing the commands and almost no agent use; the evaluator's rules moved into `spec-shaping`.

> **Removed November 2026:** the `handoff` command. Current models write a complete handoff when asked, and compaction carries the rest.

> **Removed August 2026:** `/dm-work:advice`, `/dm-work:devloop` and `/dm-work:beads-migrate`. Native `/goal`, `/loop` and the Disciplined Development Loop in global steering cover what devloop did; beads-migrate was interim and its repos are migrated. Recover from git history if needed.

### dm-game (game-dev/)

Start a project with **dm-game:game-design** and the [common game template](plugins/game-dev/skills/game-ui-patterns/references/new-project-template.md).
The [routing map](plugins/game-dev/skills/game-design/references/routing-map.md) separates design, implementation and evidence.
Run `python3 -B tests/test_game_skills.py` to check discovery, local links and the MAP-Elites archive.

**Upstream (vision → structure):**

| Component | Type | Purpose |
|-----------|------|---------|
| `dm-game:game-vision` | Skill | Define a game’s player promise, priorities and falsifiable prototype. Use for new concepts, pivots, scope drift or disagreement about what the game should be. |
| `dm-game:game-ai` | Skill | Build and debug NPC decisions, bots and strategy search in a running game. Choose between rules, utility, planning and MAP-Elites, then test against unseen scenarios. |
| `dm-game:pixi-engine` | Skill | Integrate PixiJS 8 scenes, assets, clocks, input, GPU checks and optional vector rendering. |
| `dm-game:unreal-engine` | Skill | Plan and verify Unreal Engine game development, including C++ compile and lint gates, crash and leak checks, editor MCP, engine features, AI, replication and packaged multiplayer tests. |
| `dm-game:systems-design` | Skill | Trace interactions, feedback loops, emergence and conflicting promises. Use when many features produce little depth, coupling is brittle or combinations break intended choices. |
| `dm-game:north-star-check` | Skill | Compare a build or tuning proposal to the written game brief. Check for drift or evidence that the brief needs revisiting. |

**Design systems (structural architecture):**

| Component | Type | Purpose |
|-----------|------|---------|
| `dm-game:economy-design` | Skill | Design resource sources, sinks, pools, conversions and economic feedback. Use for currencies, hoarding, scarcity, trading and arbitrage; number tuning belongs to game-balance. |
| `dm-game:incremental-design` | Skill | Design accumulation, automation, waiting, resets and offline progress as play. Use for idle games and incremental layers; general resource flows belong to economy-design. |
| `dm-game:encounter-design` | Skill | Compose space, opposition, objectives and resources into readable decisions. Use for repetitive, tactically flat or unfair encounters, including noncombat obstacles. |
| `dm-game:motivation-design` | Skill | Diagnose why players begin, continue, return or feel obliged to play. Use for reward design, autonomy, mastery, connection and compulsion; growth math belongs to progression-systems. |
| `dm-game:narrative-design` | Skill | Design quests, narrative state, choices, branches, storylets and re-entry. Use when story consequences are weak, branching costs grow, or narrative contradicts gameplay. |
| `dm-game:show-dont-tell` | Skill | Turn story facts into things the player does, sees or works out. Use when a game explains its story through lore dumps, narration or expository dialogue, for environmental storytelling, or when planning a story opening, villain, plant and payoff, or ending. |
| `dm-game:story-beats` | Skill | Map a mission, level, chapter or act as one table: what the player does, the question in their head, what answers it and the new question that pulls them on. Use when planning or reviewing mission sequences, when the middle sags, when players have no reason to want the next stage, when story lines play at random, or when deciding which voice knows and says what. |
| `dm-game:game-narrative-craft` | Skill | Write and revise game passages, choices and teaching copy. Covers concrete scene compression, player knowledge, agency, callbacks and voice; narrative architecture belongs to narrative-design. |
| `dm-game:cosmic-horror-register` | Skill | Apply a restrained cosmic-horror house register: concrete representational failure, human-scale payoff and unexplained ontology. Includes a reusable six-slot register template. |
| `dm-game:deadpan-institutional-register` | Skill | Write institutional comedy-horror through sincere procedure and administrative understatement. Use when the institution is the satirical target and the prose must avoid winking. |
| `dm-game:game-trailer` | Skill | Plan, script, capture and review game trailers, teasers, devlogs and update videos. Use for a store page trailer, an announcement, a shot list, title cards, or a cut that is confusing, slow or generic. |
| `dm-game:generated-content-quality` | Skill | Audit variety across a generated or authored content set. Use saturation and referent ledgers to spot repetition or missing combinations. |
| `dm-game:simulation-first-design` | Skill | Build a headless runner for real gameplay rules, replay seeded scenarios, explore emergence and evaluate bots or spectator simulations. |
| `dm-game:async-and-social` | Skill | Design ghosts, leaderboards, asynchronous competition and anti-snowball mechanisms for games. |
| `dm-game:audio-design` | Skill | Design audible priorities, repetitive sounds, spatial cues, adaptive music and runtime mix checks. Use when sounds mask information or audio fails to communicate events. |
| `dm-game:accessibility-design` | Skill | Check game access barriers, alternative cues, remapping, motion, flash safety and assist options with affected players. |
| `dm-game:data-driven-design` | Skill | Instrument game telemetry, diagnose funnels and cohort shifts, or evaluate an A/B test for balance, retention or UX. |

**Evaluation & tuning (mechanics → feel):**

| Component | Type | Purpose |
|-----------|------|---------|
| `dm-game:game-design` | Skill | Start a new game, choose a playable slice, critique a mechanic or diagnose why play feels wrong. Routes to the common game template, simulation, AI, Unreal and specialist skills. |
| `dm-game:mechanic-ablation` | Skill | Test whether removing a mechanic, currency or readout changes play. Diagnose flat metrics and blind bots before recommending a cut. |
| `dm-game:game-balance` | Skill | Tune costs and counters, investigate dominant strategies or power creep, and compare matchup evidence across skill levels. |
| `dm-game:experience-design` | Skill | Diagnose session-level boredom, repetition, weak choices and pacing. Connect rules and player behavior to the intended experience; individual response belongs to game-feel. |
| `dm-game:player-ux` | Skill | Diagnose missed cues, cognitive overload, onboarding and player misunderstanding of game UI or rules. |
| `dm-game:progression-systems` | Skill | Design growth in power, skill, options and access. Use for XP curves, unlocks, grind and adaptive difficulty; motivation and readable presentation have separate skills. |
| `dm-game:game-feel` | Skill | Tune immediate control, motion, contact and feedback. Use for sluggish, weak, noisy or misleading responses, shake and hit-stop; camera framing belongs to camera-control. |
| `dm-game:synthetic-playtest` | Skill | Choose or repair the rules of an unbuilt or early game with simulated players. Search strategies with scripted bots, then seat live language models to test talk, bluffing and trust. Use to test card, board, co-op, negotiation or hidden-role rules, or when a paper test is not practical. |
| `dm-game:playtest-design` | Skill | Plan a human playtest, observe comprehension, compare feel variants or interpret conflicting player reports. Includes solo checks and sampling limits. |
| `dm-game:moment-capture` | Skill | Record an actual player’s felt reaction verbatim during play in the project moments log. |
| `dm-game:game-perf` | Skill | Profile JS/TS frame hitches and GC pressure in browser games. Choose allocation, pooling, culling or spatial query changes from measurements. |

**UI shell & HUD (shared template and browser implementation):**

| Component | Type | Purpose |
|-----------|------|---------|
| `dm-game:game-ui-patterns` | Skill | Start from a reusable new-game template for menus, loading, credits, controls, graphics, audio and HUD. Route individual browser UI problems. |
| `dm-game:game-shell` | Skill | Implement browser game screen transitions, pause and modal ownership, held input guards and safe restart. |
| `dm-game:menu-navigation` | Skill | Debug menu focus, keyboard and controller navigation, repeat behavior and focus restoration. |
| `dm-game:input-bindings` | Skill | Implement browser game action maps, rebinding, conflict recovery, gamepad edges and current-device prompts. |
| `dm-game:touch-controls` | Skill | Implement phone and tablet game input, multi-touch sticks, cancellation, orientation and browser gesture handling. |
| `dm-game:settings-and-persistence` | Skill | Implement game options, audio buses, motion controls, save migration and resilient settings storage. |
| `dm-game:pointer-lock` | Skill | Debug browser mouse capture, unlock events, virtual cursors and safe recovery after Escape or focus loss. |
| `dm-game:hud-readouts` | Skill | Build game HUD markers, edge arrows, compass, minimap, scores and notification queues aligned with rendered state. |
| `dm-game:in-play-comms` | Skill | Design radio, hints and coaching during action. Manage interruptions, timing and messages that become stale. |
| `dm-game:camera-control` | Skill | Design framing, follow motion, zoom, transforms and camera clocks. Use for poor visibility, disorienting motion, rotated aiming or inconsistent world/screen coordinates. |
| `dm-game:progression-legibility` | Skill | Make stacking, upgrades, caps and changing challenge understandable. Use when players cannot predict a pick’s effect; curve design belongs to progression-systems. |
| `dm-game:game-verification` | Skill | Choose evidence for game changes, from reproducible simulation to production frame timing and browser input walks. Diagnose false greens. |
| `dm-game:situational-ui` | Skill | Decide when to use radial menus, inventory grids, dialogue, photo mode and other conditional game interfaces. |

## References

Non-installable materials for reference and sharing.

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Global instructions — personality, prime directive, quality gates, disciplined development loop, beads guidance |
| `official-plugins.md` | Guide to official Anthropic plugins (code-simplifier, feature-dev, etc.) |
| `lang-skill-adaptation.md` | Workflow for adapting skills to new languages and DX testing them |

---

## Installation

For individual setup outside the two-Mac release workflow, use the host’s plugin manager:

```bash
codex plugin marketplace add git@github.com:rbergman/dark-matter-marketplace.git
codex plugin marketplace upgrade dark-matter-marketplace
codex plugin add dm-work@dark-matter-marketplace
```

Repeat the last command for the desired `dm-*` plugins. Claude uses the commands
below, then `claude plugin update <plugin>@dark-matter-marketplace --scope user`
for an existing user install. Start a new session after updating. Codex discovers
the plugin's skills. Claude-specific tools still require their host
or an explicitly described fallback; installed files alone do not prove every
hook or native command is supported.

The Claude Stop hook runs an explicit `just check-fast` tripwire when present;
it does not infer a full gate when absent. In a repo with a mise config it runs
the tripwire through `mise exec` so the pinned toolchain comes first on `PATH`. Another
session holding golangci-lint's lock counts as a skip, and once a failure repeats on
an unchanged tree, later stops on that tree are allowed. Repository integration/release gates
and explicit stricter hooks still apply. A tripwire is not acceptance evidence.

Workflow changes are checked against `tests/workflow-cases.md` and mocked hook
tests (`bash tests/test-run-gates-on-stop.sh` and `bash tests/test-warn-no-verify.sh`).
The mocks verify command and evidence handling, not live model quality, native
behavior or quota savings.

```bash
# Add the marketplace
claude plugin marketplace add rbergman/dark-matter-marketplace

# Update marketplace index
claude plugin marketplace update dark-matter-marketplace

# Install plugins
claude plugin install dm-game@dark-matter-marketplace
claude plugin install dm-lang@dark-matter-marketplace
claude plugin install dm-work@dark-matter-marketplace
```

---

## Philosophy

Core ideas (see `~/.claude/CLAUDE.md` for the full Disciplined Development Loop):

1. **Gall's Law** — Always grow complexity from a simple system that already works. Minimal slices first; speculative architecture last.
2. **Quality gates remain explicit** — Fix introduced and in-scope failures. Track pre-existing blockers without silently expanding scope or calling a failing gate passed.
3. **Delegate when useful** — Spawn subagents for parallel work or fresh context. With Agent Teams enabled, a *named* subagent launches as a teammate that can talk to its peers — worth it only when cross-examination is the point. Otherwise work directly; 1M context handles most tasks.
4. **External state via beads** — `bd` survives session boundaries; conversation context doesn't.
5. **Review is non-negotiable** — Any substantive implementation gets an independent review pass before close; the implementer owns the fixes.

### Developer Experience (DX)

The plugins include opinionated DX tooling that works together:

| Tool | Skill | Purpose |
|------|-------|---------|
| [mise](https://mise.jdx.dev) | `dm-work:mise` | Version management for all languages/tools — replaces nvm, pyenv, goenv |
| [just](https://just.systems) | `dm-lang:just-pro` | Command runner — consistent `just check`, `just setup` across projects |

**The pattern**: Projects have a `.mise.toml` (pinned versions) and `justfile` (commands). Setup is always `just setup` → runs `mise trust && mise install` + language deps. This ensures reproducible environments without requiring devs to configure their shells.

### Beads

[Beads](https://github.com/gastownhall/beads) is the issue tracking CLI I use, and it appears throughout these plugins. It's a critical part of my workflow — providing external state that survives session boundaries, enabling orchestrators to track progress across compactions, and giving subagents clear work items to implement.

References to `bd` CLI, bead IDs (like `myproject-4eed`), and bead states (`ready`, `claimed`, `done`) appear in many skills and agents. If you're not using beads, you can substitute your own issue tracking system or ignore those references.

---

## License

Do whatever you want. No warranties, no support, no guarantees.
