# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.
Some rows were read from code and not reproduced.

| Failure | Root cause |
|---|---|
| Lock never comes back after a modal | A single request after closing a menu falls inside the cooldown, or has no activation, and is never retried |
| Our own release reported as a loss, so pause opens behind a closing menu | `want` cleared *after* `exitPointerLock()` |
| Lock granted after the player opened a menu | A late-resolving request is kept |
| Retry comment claims a timer that doesn't exist | Lock returns only on a canvas click or a state change |
| Esc unlocks, and the sim keeps running | Lock loss not wired to one pause latch |
