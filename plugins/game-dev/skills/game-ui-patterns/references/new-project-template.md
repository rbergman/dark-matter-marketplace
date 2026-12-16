# New game shell template

Copy the tables into the project's existing design record. Replace brackets with
current decisions; mark omitted conditional features with a reason. This is a
coverage template, not permission to expand the game's scope or invent features.
Native games use their engine's equivalent focus, input and persistence systems;
the linked browser sketches are examples, not an engine requirement.

## Project contract

- Supported platforms, viewports and input devices: [list].
- Gameplay camera, render style, palette and material rules, approved reference frame, low-tier fallback: [decisions].
- Authority, session model, reconnect and pause policy: [local or shared decisions].
- Headless scenario, rerun command, human evaluation owner: [links].
- Core player verb and intended challenge: [statement].
- Felt acceptance target, supplied by the operator: [target or unresolved].
- Save model: [runs/checkpoints/manual saves]; loss on restart/quit: [exact data].
- Owners: shell [module], actions [module], settings [module], HUD [module].
- Accessibility barriers and alternatives: [decisions and known gaps].

## Flows and recovery

| Surface | Default behaviour | Conditional addition | Recovery / return |
|---|---|---|---|
| Boot | Reach a usable title; initialize stored options safely | Asset loading with truthful progress or indeterminate status | Load failure names retry/back; never a permanent spinner |
| Title | Start, Options, Controls, Credits; state supported inputs | Continue only when resumable data exists | Failed/corrupt save cannot block a fresh start |
| Play | Core verb works; essential state readable | Tutorial, objectives and progression only when needed | Pause/back remains reachable with each supported input |
| Pause | Real-time single-player: Resume, Options, Restart, Quit to title | Turn-based/live or network play states their actual pause policy | One owner routes Back; fresh presses; loss confirmation only when data is lost |
| Options | Changes take effect and persist; visible Back | Dangerous display changes use timed revert/confirmation | Missing storage preserves session values; reset by category |
| Result | Explain outcome and next action; restart without reload | Scores, initials or run summary only if the game has them | Held input cannot skip the result; Title remains available |
| Online session (if supported) | Host or find → join → ready → play → leave | Invite, matchmaking, reconnect and migration per service | Cancel, timeout, full session, disconnect and host loss return to a usable lobby or title with status |
| Credits | Reachable from title, readable and navigable | Required third-party notices and asset attributions | Back returns focus to opener |

Loading covers initial launch and later transitions. Keep navigation responsive,
stop duplicate requests, and test failure/retry without losing established progress.
Do not imply a desktop browser can quit the application: label Quit to title accurately.

## Settings inventory

| Group | Baseline when applicable | Conditional on game/platform | Acceptance evidence |
|---|---|---|---|
| Controls | Live binding list; remap gameplay actions; conflicts explained with undo; reset; reserved recovery controls documented | Pad remap, deadzones, sensitivity, invert axes, hold/toggle, touch layout | Remap then follow HUD/tutorial prompts; reload; recover from conflicting mappings |
| Audio / SFX | Independent active buses: music, SFX, speech; volume and mute; stored values apply to real output | Master/ambient, dynamic range, haptics | Change each bus during audible content; restart; test silent/blocked audio startup |
| Graphics | Readable UI at supported viewport; motion, flash and shake controls wired into actual effects | Quality, render scale, fullscreen/window mode, resolution, FOV, blur, frame cap only where meaningful | Compare real rendered output, resize/zoom, reject or revert unusable display settings |
| Access | No essential colour-only/audio-only cues; scalable readable text and semantic menu focus | Subtitles for speech, captions, assists, presets, screen-reader announcements | Test the relevant barrier and alternate channel, including muted play |
| Persistence | Versioned payload, migration, field-level validation, failure tolerance | Save slots/cloud/conflict handling only when used | Old, malformed, missing and unavailable storage; preserve unrelated settings |

Do not display disabled dummy settings for systems the game does not have.
Graphics and SFX are product controls, not labels for developer debug tools.

## HUD contract

| Readout | Player decision it supports | Source / update clock | Priority and overlap policy | Alternate channel |
|---|---|---|---|---|
| [health/resources/objective/etc.] | [what changes if noticed] | [authoritative/interpolated state; pause behaviour] | [critical/contextual/optional; safe area] | [shape/text/audio/haptic as appropriate] |

Include only readouts that support an actual decision. Specify urgent versus queued
notifications, deduplication and dismissal. Verify HUD and menu coexistence at the
smallest supported viewport, with maximum text scale and long/localized labels.
World-anchored indicators follow rendered state, not a stale sim snapshot.

## Shared ownership invariants

- **game-shell:** one Back owner, one auto-pause latch, fresh-press guards and
  no automatic resume; releases gameplay holds and accumulated simulation debt.
- **menu-navigation:** focus inside the top surface, safe default, visible focus,
  restore to opener, native menu activation and supported-device parity.
- **input-bindings:** actions, capture, conflict/undo policy and live device prompts.
- **settings-and-persistence:** one state record, propagation and migrations.
- **hud-readouts:** display state, time, queues and spatial positioning.
- Pointer lock, touch controls, radial menus, inventory, dialogue, photo mode and
  in-play comms are conditional. Load their skill when the chosen interaction needs it.

## Build and evidence

Build title → play → local menu → return first, applying the chosen pause policy; walk it using one supported input at a
time. Add Options and persistence, controls, result/restart, credits, then conditional
HUD and flows. Wire access settings when each effect is introduced.

Record: revision, device/browser or engine build, scenario, predicted failure,
observed result, artifact path and blind spot. Minimum scenarios:

1. Fresh start through complete run and restart; loading failure and recovery.
2. Every supported input through every screen; switch device mid-menu; focus return.
3. Back with nested menus, held confirm through opening, death while holding input.
4. Background/foreground and controller/lock loss as applicable; no surprise resume.
5. Settings change, reload, old-save migration, corrupt data and storage unavailable.
6. HUD at target sizes, zoom/text scale, muted audio and reduced visual effects.
7. Online when applicable: join from a second device, cancel or fail a join, disconnect and return, leave and simulate host loss. Verify input and focus recovery.
8. Credits and required notices present in the final distributable.

Automation can verify state, event order and focus; it cannot establish comfort,
comprehension or enjoyment. Synthetic events do not prove browser default actions.
Device tests cover those devices; access simulations do not replace affected players.
Label findings **verified** (artifact and failure condition), **felt** (whose play
report), or **assumed** (unvalidated reasoning). An untested row stays explicit.

## Sources and scope

This template combines the plugin's corpus-derived ownership recipes with
[GAG Basic](https://gameaccessibilityguidelines.com/basic/) (shared input access,
remapping, separate audio and remembered settings) and
[W3C pointer cancellation](https://www.w3.org/WAI/WCAG22/Understanding/pointer-cancellation.html)
(native menu activation and cancellation). Its flow inventory is a project default,
not an external certification standard. Runtime details remain in each owning skill.
