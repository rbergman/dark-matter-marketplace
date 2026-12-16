# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.

| Failure | Root cause | Rule |
|---|---|---|
| Swiping the stick scrolls or zooms the page | No `touch-action: none` on the play surface | 3 |
| A tap also fires the mouse cannon or requests pointer lock | Compatibility mouse events after the touch | 2 |
| A stick stays held after a call or a notification | `pointercancel` and page-hide not handled | 2 |
| A touch laptop shows sticks over mouse play | Detecting the device instead of the input | 1 |
| The thumb slides off a fixed stick | Fixed base, no follow | 4 |
| The ship creeps with a resting thumb, or jumps out of the dead zone | No dead zone, or one that clips instead of rescaling | 4 |
| "I can't aim and shoot at once" | A separate fire button takes the aiming thumb | 5 |
| Buttons mis-hit | Too small, too close, or out of thumb reach | 6 |
| A portrait phone shows a letterboxed sliver | No rotate card; the manifest's orientation is ignored on iOS | 7 |
