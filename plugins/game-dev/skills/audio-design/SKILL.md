---
name: audio-design
description: "Design audible priorities, repetitive sounds, spatial cues, adaptive music and runtime mix checks. Use when sounds mask information or audio fails to communicate events."
---

# Audio Design

Owns the audible information hierarchy and musical response. **game-feel** owns cross-channel response; **accessibility-design** owns equivalent access; **player-ux** owns attention constraints.

## Design the mix before multiplying sounds

List events by what the player must understand: urgent threat, action result, navigation, dialogue, atmosphere. Decide what wins when these coincide. Voice does not automatically outrank a lethal warning, nor do player sounds automatically outrank enemies.

For each important event specify its trigger, audible identity, spatial behavior, repetition policy, and competing sounds. Use priority, voice limits, cooldowns and ducking to protect the important signal. Tune in a representative crowded scene, not with clips played alone. No universal polyphony or decibel budget survives every platform and source library.

## Make repetition and transitions intentional

- Vary clips, timing, pitch or intensity within the event's identity. Avoid immediate repeats where noticeable; randomization should not turn a readable cue into a different event.
- Spatialize sources where location matters. Test front/back, distance and obstruction on actual playback hardware; a low-pass filter does not guarantee accurate localization.
- For adaptive music, choose vertical layers, horizontal segments, or a simpler state change according to the musical material. Define transitions, interruption rules, and hysteresis so rapidly changing states do not thrash.
- Phrase boundaries preserve musical continuity; an abrupt cut or silence can also be the correct dramatic choice. Do not make perpetual music the default answer to empty space.

## Verify the information

Capture or listen to real runtime output. Check dense combat, quiet navigation, repeat actions, pause/resume, device changes and muted channels. A trigger log verifies dispatch, not audibility, clipping, masking or emotional effect. Supply dialogue subtitles, meaningful sound captions or visual equivalents, independent useful mix controls and mono support where applicable.

## Practitioner grounding

[Alastair MacGregor, The Sound of Grand Theft Auto V (GDC 2014)](https://media.gdcvault.com/GDC2014/Presentations/MacGregor_Alastair_The_Sound_of.pdf) describes category-based dynamic mixing, patches and scenes in a shipped game. The event inventory and checks above are working practice; emotional effects require listening and human response, not a table equating major keys with happiness.
