---
name: game-ui-patterns
description: "Start from a reusable new-game template for menus, loading, credits, controls, graphics, audio and HUD. Route individual browser UI problems."
---

# Game UI Patterns

**Purpose:** Choose the shell and HUD systems the game needs, then use their owning
skills. Start with [the new-project template](references/new-project-template.md):
flows, HUD, controls/remapping, graphics, audio/SFX, credits, loading and recovery,
with defaults separated from conditional features and a test-evidence record.

**Sources:** The tiering and the shell contract are this plugin's own construction.
They come from a survey of nine Gorewood games (2026-10-11): what recurs, what
broke, and what the strongest implementation did. They are checked against:
- the Xbox Accessibility Guidelines (XAG, v3.2)
- the Game Accessibility Guidelines (GAG)
- WCAG 2.2
- the W3C and MDN platform specs

Each pattern skill cites its own sources. Several "every gamer knows this"
conventions have **no public source**: Start opens pause, B backs out, pause on
blur, and prompts follow the last-used device. Console certification text is under
NDA, and the skills label these UNSOURCED rather than borrowing authority they
don't have.

---

## The shell contract

Defaults for a real-time single-player browser game. Apply the exceptions in the
decision table; record platform/input support and any access gaps explicitly.

1. **Esc, Start or P opens pause; Esc or B backs out one level; Start and P toggle
   pause from anywhere in its stack.** One owner handles all of them, never two.
   → **game-shell**
2. **Pause has Resume, Options, Restart and Quit to title.** Actions that lose
   progress take a second activation; a resumable return to title needs none. → **game-shell**
3. **The game pauses itself** when the tab hides, the window blurs, the clock falls
   behind, or pointer lock is lost. It never resumes itself. → **game-shell**
4. **A held key never acts on the screen that just opened.** That covers the death
   screen, the menu Esc opened, and the draft picker that appeared mid-fire.
   → **game-shell**
5. **Every menu works with each supported gameplay input.** Focus is
   visible, trapped in the top screen, and restored to the opener. → **menu-navigation**
6. **Gameplay actions are remappable; reserved menu recovery controls are documented.** The remap screen says "press a key…", handles
   conflicts, and resets. Prompts show the current binding. → **input-bindings**
7. **Audio has per-bus volume and mute**, and is unlocked by the first key or click.
   → **settings-and-persistence**, **game-shell**
8. **Motion, flash and shake have separate settings, and they reach the canvas**,
   not just the CSS. → **settings-and-persistence**, **game-feel**
9. **Settings survive an update.** That means one versioned record, migrated rather
   than wiped, and sanitised field by field. → **settings-and-persistence**
10. **A finite run has an ending**: explain the result and offer restart without
    reloading. Local scores are conditional on a score-based game. → **game-shell** (`references/run-flow.md`)

**Test:** walk the game with each supported device alone and check Back and pause behavior from every screen.
Any applicable contract failure needs repair or an explicit scope decision. See
**game-verification** for running that walk mechanically, and what it can't see.

---

## Decision table

### Tier 1 — baseline (apply stated exceptions)

| Pattern | Use when | Skip when | Skill |
|---|---|---|---|
| Pause overlay | Real-time play | Turn-based with no clock (royal-inbox); live-orders sims where pausing is a toggle, not a screen (volatile-state-redux) | **game-shell** |
| Modal stack and input ownership | More than one screen can be open | No overlapping screens; retain explicit input ownership | **game-shell** |
| Auto-pause | Real-time single-player | Turn-based; multiplayer; bot and perf runs | **game-shell** |
| Fresh-press guards | Any screen that can open while a key is held | — | **game-shell** |
| Title / game over / scores | A run can end | Continuous games need their own return/resume flow; local scores are optional | **game-shell** |
| Audio unlock | The game has sound | No audio | **game-shell** |
| Focus and navigation | Any menu | — | **menu-navigation** |
| Key remapping | Any keyboard input | — | **input-bindings** |
| Gamepad support | Real-time action games | Text or pointer-only games, but say so on the title | **input-bindings** |
| Options screen, audio buses, a11y toggles | Any shipped game | — | **settings-and-persistence** |
| Versioned settings persistence | Anything is saved | — | **settings-and-persistence** |

### Tier 2 — common (most action games)

| Pattern | Use when | Skip when | Skill |
|---|---|---|---|
| Pointer lock and virtual cursor | Mouse-look, or aiming that must not hit the screen edge | Click-to-move, top-down with a visible cursor, any menu-heavy game | **pointer-lock** |
| Objective compass / edge arrows | Targets can be off screen | The whole play space fits on screen | **hud-readouts** |
| Minimap / radar | Navigation over a space larger than a few screens | The compass already answers "where" | **hud-readouts** |
| Toasts and achievement popups | Events the player should know about but not stop for | The event needs a decision; use a modal | **hud-readouts** |
| Score and combo readouts | There is a score | — | **hud-readouts** |
| Damage feedback and shake budgets | The player can be hurt | — | **game-feel** |
| Follow camera, zoom, combat framing, camera options | The world is bigger than the screen | A fixed single-screen arena | **camera-control** |
| Touch controls (sticks, touch fire, rotate card) | The game should play on a phone or tablet | Desktop-only by design, said on the title | **touch-controls** |
| Upgrade / draft card picker | Mid-run choices between numbers | The choice is spatial or narrative | **progression-legibility** |

### Tier 3 — situational

| Pattern | Use when | Skip when | Skill |
|---|---|---|---|
| Diegetic vs overlay HUD | Immersion is a declared pillar, and the info is non-urgent | Info the player needs within a second | **hud-readouts** |
| Radial menu | Pad-first, a few choices picked mid-action (starting value in **situational-ui**) | Mouse-first, or more choices than fit one ring | **situational-ui** |
| Inventory grid | Items have spatial size, or the bag *is* the puzzle | A list would do | **situational-ui** |
| Dialogue box | Spoken or read lines | Ambient barks; use toasts | **situational-ui** |
| Photo mode | The game is beautiful and players share it | Prototype stage | **situational-ui** |
| Tutorials and contextual hints | Any mechanic play alone doesn't teach | — | **player-ux** |
| Hold-to-complete key cap with progress | Any verb completed by holding a key | Tap verbs | **input-bindings** |
| In-play comms (crew radio, coaching during action) | Lines must be read while the game runs, and must stay true | Fire-and-forget news (toasts) or lines the game can wait on (dialogue) | **in-play-comms** |
| Accessibility presets | The a11y settings outgrow one screen | A handful of toggles; presets add a layer for nothing | **accessibility-design** |

---

## Browser defaults for local single-player

| Question | Follow | Why |
|---|---|---|
| Canvas-drawn or DOM menus? | **DOM overlay** with `<dialog>`, `inert` and native focus | Canvas menus need a hand-built focus layer. Two corpus games built one, and one settings panel never got it. |
| Act on press or on release? | **Split by surface**: game-world verbs on press; DOM menu buttons use native click; destructive items take a second activation | WCAG 2.5.2 requires cancellation or an applicable exception; game-world press activation needs an essential-action justification. See **game-feel** on press and native activation. |
| Remap conflict: refuse or swap? | **Swap, name the displaced action, offer undo** | Most corpus games swap; refusing strands a player who wants the key. |
| Where does the settings version live? | **In the payload** (`{ version: 3, … }`), with a migration ladder | A version in the key name orphans old data instead of migrating it. |
| Pause on blur, or only when hidden? | **Both**, through one latch, except when focus went into an in-page iframe | Blur-pause is UNSOURCED convention, chosen as the corpus majority. For local single-player, pause when hidden because background tabs stop rAF and throttle timers (MDN, Page Visibility API). |

---

## Build order

Use the [template’s build and evidence section](references/new-project-template.md). Exercise the actual pause policy on supported inputs. In live multiplayer, release held input and show the local menu while shared time continues unless the server grants a pause.

## Cross-References

Other topics: **game-design** `references/routing-map.md`.

- **game-shell** — The owner of every seam: Escape, auto-pause, fresh presses
- **player-ux** — Why the HUD must be readable before it is pretty
- **game-verification** — Walking the shell contract mechanically, and what that misses
