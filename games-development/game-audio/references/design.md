# Audio production and testing

## Define the listening task
Ask which decisions the player must make by ear. Respect the approved tone, run length and controls. For every cue record event and source ID, onset, location, expected action, priority, cue family, concurrency, interruption, caption, bus, variations and rights. Use original, supplied or licensed audio and retain source, attribution and redistribution conditions. Use a dedicated presentation RNG so a muted channel cannot change a loot roll.

|Event|Example treatment|Priority and redundancy|
|---|---|---|
|Boss aim lock|Short recognisable rising contour from attack origin|3, directional wedge and marked lane|
|Player struck|Compact dry transient distinct from weapon fire|2, health change and source bearing|
|Shield deflection|Metallic scrape replaces flesh accent|0, shield glyph|
|Critical burst|One accent on strongest confirmed target|1, distinctive shape|
|Rapid hits|Group contacts by material and short time window|0, aggregated damage|
|Coin line|First note then capped pitch progression and reset|0, visible total|
|Rare discovery|Resolved motif after immediate pickup cue|2, labelled item card|

Separate launch, travel, impact and consequence. Emit a launch once per volley, hits on resolved contact, and a single confirmed death event. Let combat-feedback own the source event and game-ui consume visual equivalents directly even if sound is muted or rejected. Do not defer a warning to a musical beat. A bank of variants should preserve the same recognisable attack contour. Avoid repeated identical recordings, exaggerated pitch drift and stacking the same transient.

## Control density
Cull irrelevant distant cosmetics before arbitration. Merge redundant hits within a local cluster. Keep independent imminent threats separate. Try a starting budget of 16 one-shot slots with two reserved for urgency and adjust after measuring. Keep long ambient loops, adaptive music, accessibility narration and dialogue in separate managed pools with explicit limits. Count fading tails against actual hardware usage.

Call assets/audio.gd as a non-playing policy. Use one new(total,reserve) instance per listener mix. Call request(now_ms,cue,priority,duration_ms,cooldown_ms,group_cap) in deterministic order with nondecreasing milliseconds. Priorities range 0 to 3. Use stable, finite cue family names, not a unique key per hit. A zero group cap is unlimited. Cooldown is set by the previous accepted request. Do not reuse a low-priority cooldown for urgent warnings. The cap counts active voices with that exact cue string.

Map accepted voice to a preallocated player, apply routing and position, resolve the variant and play. On a steal stop or smoothly retire the previous slot. Check serial before callbacks affect the replacement. Call release(voice,serial) on finish or cancellation. Use conservative duration estimates including pitch changes and tails. Freeze the budget clock with paused audio or explicitly clear the instance with its players. Identical time stamps are legal. The helper rejects equal-priority steals and cannot guarantee every critical sound when saturated. Log reason, stolen, cue, time and context. Investigate rejected urgent cues; stagger attacks or combine related alerts. Never replay stale warnings later.

## Mix and space
- Group Music, Ambience, Weapons, Impacts, Threats, UI, Speech and optional narration under sensible player controls. Save mute separately, map linear gain to dB with a zero guard, smooth changes, verify missing bus names and restore user settings after pause states. Balance before adding effects. Leave headroom at peak chaos. Check bus peaks and rendered captures for clipping and pumping.
- Try ducking Music and Ambience briefly from Speech or Threats. Start with a small reduction, listen, then tune attack and release. Avoid ducking from every pellet. Offer a reduced dynamic range mix for quiet listening, independent category volume, mono compatibility and caption preferences before the first critical cue.
- Use AudioStreamPlayer for non-positional cues, AudioStreamPlayer2D in world pixels and AudioStreamPlayer3D in scene units. Anchor an explicit listener near the avatar for a high camera when appropriate. Test front, rear, occluded, high and distant cases, zoom changes and camera rotation. Avoid hard pans for essential signals. Pair sound with caption and direction, adapting direction to current camera. Reserve reverb for acoustic context and keep a dry warning component.

## Adaptive music
Use equal-length aligned stems with matching loop boundaries for vertical layering. Use clips with compatible tempo, metre and edit points for section changes. Label bars, loop starts and transition rules. Try exploration, pressure, boss and recovery states. Smooth measured imminent danger and damage over time. For example, enter pressure after 2 s above 0.7 and release after 5 s below 0.35. Override with explicit boss state. Coalesce pending changes and cancel stale transitions on death or restart. Compare state churn in a five-minute sprint and fatigue over twenty minutes. Validate first beat, crossfades, muted restart, seek, pause, repeated loops and fast boss defeat.

## Acceptance
Run headless policy checks, then capture real output on target builds. Compare isolated and saturated combat, stereo and mono, headphones and small speakers, muted effects, disabled music, simultaneous dialogue and paused gameplay. Include any browser export. Record cue admission, actual onsets, active players, voice steals, warning misses, dropouts and frame time. Confirm essential information remains available visually. Conduct blind, level-matched listening tests for legibility, fatigue and impact. Report unheard scenes as unverified.
