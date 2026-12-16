# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.

| Failure | Seen in | Root cause |
|---|---|---|
| Lock never comes back after a modal | the reason this skill exists (operator brief) | A single request after closing a menu falls inside the cooldown, or has no activation, and is never retried |
| Our own release reported as a loss, so pause opens behind a closing menu | redshifted (fixed `0db70d39`) | `want` cleared *after* `exitPointerLock()` |
| Lock granted after the player opened a menu | redshifted (no give-back) | A late-resolving request is kept |
| Retry comment claims a timer that doesn't exist | abduction-run (read from code) | Lock returns only on a canvas click or a state change |
| Esc unlocks, and the sim keeps running | redshifted (no blur pause; lock loss was the only trigger) | Lock loss not wired to one pause latch |
