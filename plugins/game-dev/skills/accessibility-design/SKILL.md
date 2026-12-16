---
name: accessibility-design
description: "Check game access barriers, alternative cues, remapping, motion, flash safety and assist options with affected players."
---

# Accessibility Design

**Purpose:** Identify barriers to seeing, hearing, understanding and controlling play; provide alternatives and test them with affected players.

**Standards:** This skill draws on WCAG (Web Content Accessibility Guidelines), the Xbox Accessibility Guidelines (XAG), and the Game Accessibility Guidelines (gameaccessibilityguidelines.com). Use the applicable guideline and platform requirements; this skill does not establish certification compliance.

**Sources:** The Game Accessibility Guidelines (gameaccessibilityguidelines.com), a collaborative industry/academic/specialist resource, are the practical baseline and the origin of the basic/intermediate/advanced tiering this skill's tiers follow. Contrast ratios are WCAG 2.1 (W3C). Colourblindness prevalence (~8% of men, ~0.5% of women of northern-European descent, so ~4-5% of a general population) is standard clinical epidemiology — the frequently-quoted "10% of players" figure is too high and this skill does not use it. Input and hardware guidance follows the AbleGamers Foundation and Microsoft's Inclusive Design toolkit.

---

## The Four Pillars

Accessibility barriers organize into four categories based on the player need they address. Most games have gaps in all four — prioritize by the tiers in the next section.

### Pillar 1: Visual

Players who are blind, have low vision, are colorblind, or are photosensitive.

| Barrier | Solution | Standard |
|---------|----------|----------|
| Color-only information | Add shape, pattern, text, or position as redundant channel | WCAG 1.4.1, XAG 103 |
| Small text | Scalable text: minimum 26px at 1080p on console, 18px on PC; this skill recommends 28px as the TV-distance default (posture B) | XAG 101 |
| Low contrast | 4.5:1 for text, 3:1 for large text (WCAG 1.4.3); 3:1 for UI components (WCAG 1.4.11) | WCAG 1.4.3, 1.4.11 (AA) |
| No screen reader support | Semantic UI structure, text alternatives for images | WCAG 1.1.1 |
| Fixed UI scale | Independent UI scaling separate from resolution, up to 200% | XAG 101 |
| Photosensitive content | Assess flash frequency, area and luminance/red thresholds; offer reduction | WCAG 2.3.1, XAG 118 |
| Motion-intensive effects | Motion reduction toggle (camera shake, screen bob, parallax) | WCAG 2.3.3, XAG 117 |

### Pillar 2: Auditory

Players who are deaf, hard of hearing, or playing without sound.

| Barrier | Solution | Standard |
|---------|----------|----------|
| Audio-only critical info | Visual equivalent for every audio cue (directional indicators, alerts) | XAG 103 |
| No subtitles | Subtitle system with speaker identification | XAG 104 |
| No captions | Descriptive captions for non-speech sounds [explosion nearby] | GAG intermediate |
| Mixed audio levels | Independent volume sliders per channel (music, SFX, voice, ambient) | XAG 105 |
| Directional audio cues | Visual directional indicators (damage direction, footstep radar) | GAG advanced |
| Voice chat dependency | Text chat alternative, ping systems, visual callouts | XAG 119, XAG 120 |

### Pillar 3: Motor

Players with limited mobility, dexterity, or stamina — including temporary conditions (broken arm, RSI).

| Barrier | Solution | Standard |
|---------|----------|----------|
| Hardcoded controls | Remap gameplay inputs; preserve a documented recovery path in menus | XAG 107 |
| Hold-to-activate only | Toggle/hold option for every sustained input (sprint, aim, crouch) | XAG 107 |
| Rapid button mashing | Alternative input (hold, auto-complete, reduced threshold) | GAG intermediate |
| Precision timing | Adjustable timing windows, generous input buffers | XAG 108 |
| Complex simultaneous inputs | Simplification options, sequential alternatives | GAG advanced |
| Fixed sensitivity | Adjustable dead zones, sensitivity curves, acceleration | XAG 107 |
| No one-handed play | Alternative control schemes, copilot mode | GAG advanced |

### Pillar 4: Cognitive

Players with cognitive disabilities, learning differences, ADHD, anxiety — or anyone overwhelmed by complexity.

| Barrier | Solution | Standard |
|---------|----------|----------|
| Single difficulty preset | Multiple options, ideally granular per-parameter | XAG 108 |
| Unforgiving timing | Pauseable gameplay, adjustable game speed | XAG 108 |
| Unclear objectives | Objective markers, quest logs, waypoint systems | GAG basic, XAG 109 |
| No save flexibility | Save anywhere, generous autosave | GAG basic |
| Unreplayable tutorials | Tutorial replay from menu, contextual hints | GAG basic |
| Information overload | Adjustable HUD density, progressive disclosure | See **player-ux** |
| Distressing content | Content warnings, option to skip/reduce intensity | GAG intermediate, XAG 123 |
| Complex navigation | Minimap, breadcrumbs, "return to path" button | GAG intermediate |

Cognitive accessibility has the broadest overlap with general UX quality — this is where accessibility and **player-ux** (cognitive load management) directly converge.

---

## Implementation Tiers

Assess barriers against the actual game and supported players. These tiers organize work; they do not justify postponing an essential access path.

### Tier 1 — Must-Have (ship before launch)

Each line is checkable, and carries why it is Tier 1.

- [ ] **No information conveyed by colour alone.** Every colour distinction has a
      redundant channel (shape, icon, text, position). ~8% of men and ~0.5% of
      women of northern-European descent have a colour-vision deficiency; free if
      designed in, expensive to retrofit.
- [ ] **Text meets XAG 101's minimum** (26px at 1080p on console, 18px on PC)
      **and scales to 200%.** This applies to body text, UI labels and item
      descriptions. The default this skill recommends is 28px for TV distance: a
      *starting value*, to test at your actual viewing distance.
- [ ] **Contrast meets WCAG AA** — 4.5:1 for text, 3:1 for UI components.
- [ ] **Motion reduction option** for camera shake, screen effects, parallax.
      Verify the setting reaches every moving effect; do not infer comfort from its presence.
- [ ] **Assess flashing against WCAG 2.3.1**, including red-flash and area/luminance thresholds. Frequency alone is insufficient; an optional toggle does not establish conformance.
- [ ] **Gameplay inputs remappable.** Document reserved recovery controls and any access gap; do not claim blanket platform certification.
- [ ] **Toggle/hold option for every sustained input.** Minimal cost, large RSI
      and mobility impact.
- [ ] **Subtitles with speaker identification** whenever important speech exists.
- [ ] **Independent volume sliders** for music, SFX, and voice at minimum.
- [ ] **Difficulty options** — three presets, or granular parameters. Benefits the
      widest range of players of anything on this list.
- [ ] **Pauseable at any time** during gameplay. Exception: competitive
      multiplayer. Essential for parents, interruptions, and anxiety.
- [ ] **Clear objective/waypoint system**, toggleable off for players who prefer
      to navigate unaided.
- [ ] **Tutorials are clear, and either dismissible or timed long enough** with the duration adjustable up to at least 10× (XAG 116 allows either).

### Tier 2 — Assess before launch

- [ ] Colourblind simulation tested for protanopia, deuteranopia, and tritanopia
- [ ] Full screen-reader support for menus
- [ ] Adjustable text speed and dialogue auto-advance
- [ ] Camera sensitivity, FOV, and motion-blur controls
- [ ] Input timing windows adjustable (hold duration, double-tap gap, QTE windows)
- [ ] Captions for non-speech audio, not just dialogue
- [ ] Aim assist or targeting assist as an option
- [ ] Visual indicators for directional audio cues
- [ ] Save-anywhere, or generous checkpointing
- [ ] Reduced-complexity UI mode

### Tier 3: Best-in-Class (Industry Leadership)

| Pillar | Feature | Notes |
|--------|---------|-------|
| Visual | Screen reader support | Requires semantic UI architecture; plan early if targeting this |
| Visual | Full audio descriptions for cutscenes | Significant production cost; high impact for blind players |
| Motor | Full input device customization (curves, macros) | Power-user feature with accessibility benefit |
| Motor | Copilot mode (two controllers, one character) | Enables assisted play; social accessibility |
| Auditory | Text-to-speech for in-game text | Leverages platform TTS APIs |
| Cognitive | Adaptive difficulty (invisible) | See **progression-systems** for implementation patterns |
| All | Comprehensive accessibility menu with previews | Let players see the effect of each option before committing |

### Presets: Bundles Over Toggles

Once a game has more access settings than fit one screen, offer **presets** as a
starting point: Vision, Hearing, Motor, Reduced Motion. The Last of Us Part II
ships hearing, vision and motor presets, each still adjustable (Naughty Dog's
accessibility announcement; Can I Play That coverage).

- A preset **sets** individual toggles. It is not a mode. Editing any toggle
  afterwards shows the preset as "Custom".
  - This is the opposite of the "single Accessibility Mode toggle" anti-pattern
    below: the player can always see and change what the preset did.
- **Offer the presets at first launch,** before any gameplay. XAG 112 asks that
  first launch offer accessibility settings, or that the defaults already meet the
  guidelines.
- **Name presets by need, not diagnosis.** "Reduced motion", not "Vestibular
  disorder". GAG warns against labels like "epilepsy safe" for the same reason:
  name the setting by what it does.
- Wiring each toggle into the game is **settings-and-persistence**'s job; this
  section decides which bundles exist.

---

## Colorblind Design

Common, frequently implemented poorly, and fixable at the design level rather than through post-hoc filters.

### The Design Rule

**Never use color as the sole channel for information.** Pair every color distinction with shape, pattern, text, position, size, or brightness. Examples: team indicators use circle vs. triangle (not just red vs. blue), rarity uses border patterns (not just color tints), status effects show names (not just colored icons).

### Implementation Approaches (Worst to Best)

| Approach | Problems |
|----------|----------|
| **Hue shift** (rotate palette) | Breaks art direction, creates new conflicts |
| **Palette swap** (preset palettes) | Requires maintenance, still color-dependent |
| **Symbol overlay** (shapes on top of color) | Good redundancy, but feels bolted on |
| **Universal design** (base palette works for all) | Best — no "mode" needed, benefits everyone |

### Contrast Requirements

| Element | Minimum Ratio | Standard |
|---------|--------------|----------|
| Body text | 4.5:1 against background | WCAG AA |
| Large text (24px+ or 18px+ bold) | 3:1 against background | WCAG AA |
| UI components and graphical objects | 3:1 against adjacent colors | WCAG 1.4.11 |
| Enhanced (Tier 3 goal) | 7:1 normal text, 4.5:1 large text (WCAG 1.4.6, AAA); 7:1 for all elements in a high-contrast mode (XAG 102) | WCAG AAA, XAG 102 |

### Testing Colorblind Design

Simulate all three types during development using OS-level filters (macOS: Accessibility > Display > Color Filters; Windows: Color Filters). Test every screen where color conveys meaning — minimaps, rarity indicators, health bars, team colors, status effects, quest markers. A failed simulation flags a likely barrier; a pass does not establish readability for people with colour-vision deficiencies.

---

## Difficulty and Assist Systems

### Difficulty Is an Access Ramp

Difficulty options are the same category of design as remappable controls — different players have different needs, and a single fixed experience excludes people. Reframe: "easy mode" → "flexible difficulty respecting player time and ability"; "assist features" → "player agency over their own experience."

### Granular > Preset

Simple Easy/Medium/Hard presets are better than nothing, but granular options give players agency over their specific barriers:

| Parameter | What It Controls | Why Separate |
|-----------|-----------------|--------------|
| Damage received | Incoming damage multiplier | Player may want challenge but bruise easily |
| Damage dealt | Outgoing damage multiplier | Player may want long fights but not impossible ones |
| Timing windows | Parry/dodge/QTE timing | Motor accessibility without changing difficulty of everything else |
| Resource scarcity | Drop rates, ammo, healing | Exploration vs. survival tension is taste, not skill |
| Enemy aggression | How often enemies attack | Pace control |
| Navigation assist | Waypoints, pathfinding hints | Cognitive load management |
| Aim assist | Auto-aim strength, snap-to-target | Motor + precision accessibility |
| Puzzle hints | Hint frequency and directness | Cognitive accessibility without skipping content |

### Content Locking

**Never lock story, areas, or abilities behind difficulty.** Achievements, cosmetics, and leaderboard eligibility are fine difficulty gates — narrative content is not.

### Adaptive Difficulty

If adaptive difficulty serves the intended experience, explain its behaviour and offer opt-out. It is not a substitute for explicit assists. Test whether changes help the barrier without frustrating mastery; see **progression-systems**.

---

## Subtitle and Caption Design

Check that subtitles preserve essential information; do not use them as a reason to omit captions or visual threat cues.

### Subtitle Requirements

| Element | Requirement | Rationale |
|---------|-------------|-----------|
| Speaker identification | Name label; colour may supplement but never replace it | Players can't identify speakers by voice |
| Font size | Scalable; follow the platform-specific XAG 101 minima above | Readability at distance and on small screens |
| Background | Semi-transparent letterbox, adjustable opacity (0-100%) | Ensures readability over any scene |
| Line count | Maximum 2 lines on screen simultaneously | More lines overwhelm reading speed |
| Reading speed | Starting range: 150–170 words per minute; test and allow more reading time | Based on comfortable reading pace research |
| Positioning | Bottom-center default, adjustable | Different games/screens need different placement |
| Formatting | Use mixed case for full sentences | Mixed case is faster to read |

### Caption Design (Beyond Subtitles)

Captions describe non-speech audio — essential for deaf/HoH ambient narrative and threat awareness.

| Audio Type | Example |
|------------|---------|
| Environmental | [distant thunder], [rain on metal roof] |
| Directional | [footsteps approaching from behind] |
| Music/mood | *tense orchestral music builds* |
| Gameplay SFX | [alarm blaring], [shield breaking] |
| Off-screen speech | Guard [off-screen]: "Did you hear something?" |

### Scaling Reference

Scale for viewing distance and effective viewport, not render resolution alone. Verify adjustable text on target devices; use the XAG 101 figures above as the applicable baseline.

---

## Input Accessibility

### Remapping Requirements

- Remap gameplay actions. **input-bindings** documents reserved menu recovery controls and the resulting XAG 107 gap.
- Support per-context remapping (menu vs. gameplay can differ)
- Allow multiple inputs bound to the same action
- Show current bindings in tutorials (don't show "Press X" if rebound to B)
- Use **input-bindings**’ conflict policy: swap, name the displaced action, offer undo.
- Persist bindings across sessions

### Toggle vs. Hold

Every sustained input needs a toggle/hold setting:

| Action | Hold (Default) | Toggle (Accessible) |
|--------|---------------|---------------------|
| Sprint | Hold stick + button | Click once to start, once to stop |
| Aim down sights | Hold trigger | Click to enter, click to exit |
| Crouch | Hold button | Click to crouch, click to stand |
| Fly/hover | Hold button | Click to engage, click to disengage |

### Input Timing

| Setting | What It Controls | Range |
|---------|-----------------|-------|
| Dead zone | How far a stick moves before registering | 0-50% (default 15-20%) |
| Sensitivity | Input-to-camera/cursor speed | 0.1x-3.0x |
| Acceleration | Sensitivity increase with input duration | Off to aggressive |
| Input buffer | How long before an action that an input is accepted | 0-500ms |
| QTE timing | Time window for quick-time events | 0.5x-3.0x (multiplier on base window) |

### Copilot Mode

Two controllers control one character simultaneously — no switching. Enables parent-child assisted play, friend-assisted play for motor disabilities, and therapeutic use. Implementation: merge inputs from both devices, resolve conflicts by last-input-wins.

### Touch Accessibility

For mobile/touch-enabled games: minimum 44x44px touch targets (48x48px recommended), 8px minimum spacing between targets, tap alternatives for every swipe/pinch gesture, adjustable touch-and-hold duration (200-1000ms).

---

## Testing Accessibility

Accessibility testing is not general playtesting — "any 5 players" won't surface accessibility barriers.

### Testing Methods

| Method | What It Catches | When to Use |
|--------|----------------|-------------|
| **Automated tools** | Contrast violations, missing alt text, color-only indicators | Every build (integrate into CI if possible) |
| **Simulation testing** | Colorblind issues, motion sensitivity, audio-off playthrough | Weekly during active development |
| **Expert review** | Systemic patterns, standard compliance, missed edge cases | Pre-alpha milestone, pre-launch |
| **Player testing with disabilities** | Real-world barrier discovery, assistive tech compatibility | Beta, pre-launch |
| **Assistive tech testing** | Screen reader compatibility, switch controller support | If targeting Tier 3 features |

### Simulation Testing Checklist

- [ ] Sound muted — can you complete every objective?
- [ ] Colorblind simulation (all three types) — can you distinguish all meaningful elements?
- [ ] One hand only — is it physically possible?
- [ ] Minimum text size at TV distance — can you read everything?
- [ ] Assess flashing against WCAG 2.3.1 frequency and general/red-flash thresholds; a toggle alone is not a pass.
- [ ] Keyboard-only (no mouse) — are any features inaccessible?
- [ ] Easiest difficulty — can a player struggling with timing/precision finish the game?

### Recruiting Players with Disabilities

Standard playtest recruitment won't surface accessibility barriers. Partner with disability advocacy and gaming organizations, post in disability-focused gaming communities, compensate fairly, and ensure the testing environment itself is accessible. Don't combine accessibility testing with general playtesting — the goals and recruitment differ.

See **playtest-design** for general methodology, but treat accessibility testing as a specialized discipline.

---

## Accessibility Health Check

The Tier 1 and Tier 2 lists above are the checklist. Run them directly.

## Anti-Patterns

| Anti-Pattern | Better Approach |
|-------------|-----------------|
| Single "Accessibility Mode" toggle | Individual toggles per feature — players need some but not all |
| Colorblind mode = hue shift filter | Redesign palette for universal clarity; use redundant channels |
| "Git gud" as response to accessibility requests | Offer options; never gatekeep the experience |
| Unskippable cutscenes | Always skippable or pauseable |
| Rapid button-mashing with no alternative | Hold-to-complete or auto-complete alternative |
| Tiny text, no scaling | Always support text scaling with a generous range |
| "We'll add accessibility later" | Design accessible from the start — retrofitting is expensive |
| Accessibility settings buried in sub-menus | Surface in first-run setup; dedicated section in main settings |
| Fixed subtitle appearance | Adjustable font size, background opacity, color, and position |
| Audio-only threat indicators | Pair every audio cue with a visual indicator |
| Auto-advancing dialogue | Player-paced advancement (press to continue) |

---

## Cross-References

Other topics: **game-design** `references/routing-map.md`.

- **player-ux** — The cognitive-load layer this extends
- **audio-design** — Audio as an accessibility channel, and its failure modes
- **game-feel** — Redundant feedback channels are an access requirement

Primary checks: [GAG Basic](https://gameaccessibilityguidelines.com/basic/), [WCAG 2.3.1](https://www.w3.org/WAI/WCAG22/Understanding/three-flashes-or-below-threshold.html). These establish requirements and alternatives, not that a specific game passed.
