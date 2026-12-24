# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.
Some rows were read from code and not reproduced.

| Failure | Root cause |
|---|---|
| Markers judder on 120/144 Hz displays | HUD and world read raw 60 Hz sim state; no interpolation |
| Hit flash lasts half as long at 120 Hz | Timer counted in frames, not seconds |
| HUD labels shake with the camera (a planning warning, not observed) | Screen-space HUD drawn inside the shaken camera container |
| Arrow shown for a target hidden behind the HUD dock | On-screen test used the full viewport |
| Toasts pile up and cover play | No queue, cap or tier |
| About 20 fix commits in one compass (survey count) | Arrow kinds added one at a time, with no shared placement rule |
