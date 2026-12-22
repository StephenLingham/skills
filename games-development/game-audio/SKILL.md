---
name: game-audio
description: Plan, implement, profile and critique game sound effects, audio buses, voice limits, spatial sound, adaptive music, mixing, captions and accessible listening in Godot and other engines.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Check voice limits, stolen slots, critical cues, mute behaviour and whether actual playback was assessed.

# Build a mix around player decisions
For a new game follow grill-me before implementation. For existing work inspect the audio graph and clips actually available. Use references/design.md for production steps and references/research.md for evidence and caveats. Distinguish a sound design plan, an implemented playback path and a mix that has been heard.
1. Identify the sound that must remain recognisable in the busiest moment. List camera/listener, platforms, listening conditions, musical direction, dynamic range and after-pause behaviour. If assets are needed use original or permitted material. Track provenance and required attribution per cue.
2. Adapt assets/mix.md. Group by function. Specify source, bus, position, pitch/level variation, voice group, cooldown, interruption rules and non-audio fallback. Give combat-feedback ownership of impact semantics and game-ui ownership of visible alternatives. Never let muted audio prevent gameplay or achievement delivery.
3. Apply assets/audio.gd to short sound requests. Run godot --headless --script scripts/test.gd from here. Bind allocated slots to engine players, stop or fade displaced sounds safely, and account for pitch, tails, pauses and restart. Music, ambience loops and narration need dedicated lifecycle management. Use monotonic milliseconds for this helper, never pass raw physics ticks. Keep cosmetic randomness separate.
4. Prepare transition rules for exploration, escalation, boss and recovery. Lock tempo and stem alignment where relevant. Test rapid transitions, interruption, pausing and re-entry. Preserve warnings even with reduced music and effects. Avoid blanket volume increases.
5. Compare captured mixes with matched input and listening level. Test headphones, speakers, mono, low volume and mute. Inspect voice rejection reasons, bus peaks and dropouts. Listen for missed cues, fatigue, pumping and cut tails. Report listening evidence separately from automated scheduling tests. Deliver settings, cue table, priority rules, open asset needs and retest.
