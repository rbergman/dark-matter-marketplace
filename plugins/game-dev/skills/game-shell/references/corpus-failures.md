# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.

Every corpus game built a shell, and most broke it in one of the same places:

| Failure | Seen in | Root cause |
|---|---|---|
| One Esc closes two screens, or closes the menu it just opened | gravelight (fixed), redshifted (masked by guards), abduction-run (read from code, not reproduced); Hard Deck safe only by listener order | More than one listener handles Esc: a global pause hotkey plus a per-screen close, or pointer lock's Esc plus the menu's |
| Held key acts on the new screen (death screen skipped, draft card picked mid-fire) | timberwolf (3 fix commits), redshifted, Hard Deck | The screen trusts the first keydown it sees |
| Pause with no Restart or Quit, or Restart with no confirm | timberwolf, abduction-run, volatile-state-redux (no menu); redshifted (no confirm) | Pause built as a toggle, not a screen |
| Game unpauses itself, or never pauses on alt-tab | redshifted, gravelight | Pause triggers scattered, with no single latch |
| Pad can't unpause | Hard Deck (fixed) | Pad polled inside the sim tick, which stops while paused |
| No sound after a pad-only start | every game (platform rule, not a bug) | Gamepad input is not a user-activation event |
