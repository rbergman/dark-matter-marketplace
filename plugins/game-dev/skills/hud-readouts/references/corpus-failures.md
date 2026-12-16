# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.

| Failure | Seen in | Root cause |
|---|---|---|
| Markers judder on 120/144 Hz displays | timberwolf, gravelight, free-horses (read from code, not reproduced) | HUD and world read raw 60 Hz sim state; no interpolation |
| Hit flash lasts half as long at 120 Hz | Hard Deck (`flashT -= 1/60` per frame) | Timer counted in frames, not seconds |
| HUD labels shake with the camera | free-horses' ui-plan warns against it | Screen-space HUD drawn inside the shaken camera container |
| Arrow shown for a target hidden behind the HUD dock | timberwolf (fixed, `hudInset`) | On-screen test used the full viewport |
| Toasts pile up and cover play | Hard Deck (uncapped timeouts), logarithmic (unbounded queue, no dedupe) | No queue, cap or tier |
| About 20 fix commits in one compass (survey count) | redshifted | Arrow kinds added one at a time, with no shared placement rule |
