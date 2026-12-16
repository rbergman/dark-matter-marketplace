# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.

| Failure | Seen in | Root cause |
|---|---|---|
| Reduced motion reaches CSS, not the canvas shake | timberwolf, gravelight; free-horses particles (read from code, not reproduced) | Setting read in one place; effects built once with the OS value |
| Settings wiped by an update | Hard Deck, logarithmic, gravelight (save) | Version mismatch resets instead of migrating |
| Many keys, versions only in key names | timberwolf (6 keys), abduction-run (4), volatile-state-redux | No single record; a "v1" in the key orphans data rather than migrating it |
| Two sources of truth for volume | redshifted | Audio modules write their own keys beside the panel's |
| OS reduced-motion preference frozen at first save | free-horses (read from code, not reproduced), logarithmic | OS default written into storage as if the player chose it |
| Only master volume, or no mute | gravelight (3 sliders, no mute), free-horses (no mute) | Bus model not exposed |
