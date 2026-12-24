# Corpus failure inventory

Historical evidence from the nine-game survey (2026-10-11).
Read when diagnosing a matching symptom; these are not universal requirements.
Some rows were read from code and not reproduced.

| Failure | Root cause |
|---|---|
| Reduced motion reaches CSS, not the canvas shake | Setting read in one place; effects built once with the OS value |
| Settings wiped by an update | Version mismatch resets instead of migrating |
| Many keys, versions only in key names | No single record; a "v1" in the key orphans data rather than migrating it |
| Two sources of truth for volume | Audio modules write their own keys beside the panel's |
| OS reduced-motion preference frozen at first save | OS default written into storage as if the player chose it |
| Only master volume, or no mute | Bus model not exposed |
