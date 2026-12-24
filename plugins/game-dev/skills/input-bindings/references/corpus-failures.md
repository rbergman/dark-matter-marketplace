# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.
Some rows were read from code and not reproduced.

| Failure | Root cause |
|---|---|
| Key hints wrong after a remap | `[F] BUY` hard-coded in HTML and HUD strings |
| Old save plus new action leaves the new action unbound, or sharing a key | Save loaded over defaults without re-checking collisions |
| Duplicate binding wipes every binding | Sanitiser resets the whole keymap on any duplicate |
| Bindings follow the label, not the key position | Stored `e.key`, so AZERTY players get WASD in the wrong places |
| No way back to defaults | No reset |
| Pad only in help text | Pad bindings rendered as a static guide |
| Pad couldn't unpause | Polled inside the sim tick |
