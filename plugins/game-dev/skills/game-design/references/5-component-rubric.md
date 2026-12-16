# The 5-Component Filter: Full Rubric

For significant features, evaluate each component across four dimensions.

## Clarity (Telegraphing)

| Dimension | Specification |
|-----------|---------------|
| **Signals** | Visual tells, audio cues, UI states, animation windups, camera behavior |
| **Rules** | When telegraph triggers, what overrides it, minimum duration before resolution |
| **Knobs** | Indicator duration, readability distance, contrast, cue timing |
| **Acceptance Test** | Can a new player predict outcomes before resolution on first encounter? |

## Motivation (Stakes)

| Dimension | Specification |
|-----------|---------------|
| **Signals** | Reward indicators, risk cues, threat escalation, scarcity markers |
| **Rules** | What is gained/lost, consequences for success/failure, persistence |
| **Knobs** | Reward magnitude, failure cost, frequency, opportunity cost |
| **Acceptance Test** | Do players voluntarily engage without being forced? Do they retry after failure? |

## Response (Agency)

| Dimension | Specification |
|-----------|---------------|
| **Signals** | Immediate input acknowledgment, control state indicators, counter-play windows |
| **Rules** | Input windows, cancel rules, buffer windows, lockout conditions |
| **Knobs** | Timing windows, lockout durations, cooldowns, movement curves |
| **Acceptance Test** | If a player changes their mind mid-action, do they have meaningful options? |

## Satisfaction (Feedback)

| Dimension | Specification |
|-----------|---------------|
| **Signals** | Impact effects, audio layers, screen response, particles, UI pulses |
| **Rules** | What triggers feedback, scaling with outcome magnitude, layering rules |
| **Knobs** | Intensity, duration, frequency (avoid noise spam) |
| **Acceptance Test** | Can players feel the difference between weak/strong outcomes without reading numbers? |

## Fit (Fantasy/Identity)

| Dimension | Specification |
|-----------|---------------|
| **Signals** | Animation weight, timing curves, audio texture, VFX language |
| **Rules** | What the fantasy allows/disallows, consistency constraints |
| **Knobs** | Timing, exaggeration level, responsiveness vs. weight balance |
| **Acceptance Test** | Does this action look/feel like it belongs in this world and on this character? |

---

## Tradeoffs

Try acknowledging the input immediately while delaying resolution to convey weight. Compare control and fit in play before deciding which matters more.
