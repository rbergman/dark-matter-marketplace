# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.
Some rows were read from code and not reproduced.

Every corpus game built a shell, and most broke it in one of the same places:

| Failure | Root cause |
|---|---|
| One Esc closes two screens, or closes the menu it just opened | More than one listener handles Esc: a global pause hotkey plus a per-screen close, or pointer lock's Esc plus the menu's |
| Held key acts on the new screen (death screen skipped, draft card picked mid-fire) | The screen trusts the first keydown it sees |
| Pause with no Restart or Quit, or Restart with no confirm | Pause built as a toggle, not a screen |
| Game unpauses itself, or never pauses on alt-tab | Pause triggers scattered, with no single latch |
| Pad can't unpause | Pad polled inside the sim tick, which stops while paused |
| No sound after a pad-only start | A platform rule, not a bug: gamepad input is not a user-activation event |
