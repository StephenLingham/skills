# Design a readable hit
## Establish the event contract
Take authoritative outcomes from combat. Preserve tick, unique event ID, source and target IDs, attack and cast IDs, impact position and normal, actual damage, shield absorption, critical and fatal flags, visibility and local viewer. Use a separate attack-start event for recoil, muzzle flash and anticipation. A swing can miss. Never show a confirmed hit merely because a shot was fired. For predictions, keep provisional input response distinct from authoritative impact. Reconcile duplicates, rollbacks and respawns before presentation. Cosmetic randomness must not consume gameplay RNG.

## Shape the response
|Event|First readable cue|Optional follow-through|Under pressure|
|---|---|---|---|
|Incoming warning|Ground footprint, direction and closing edge tied to actual danger|Directional sound and accessible edge marker|Reserve visibility over friendly effects|
|Damage received|Health change and source wedge, distinct shield break|Finite haptic tap or avatar recoil|Retain direction and amount, suppress decoration|
|Blocked|Hard contour and shield symbol|Dull material cue|Suppress ordinary damage numbers for zero damage|
|Normal hit|Contact chip aligned to surface, small local reaction|Material transient, damage group|Merge repeated hits by target|
|Critical hit|Distinct shape and sharper accent|Slight local pose hold and heavier transient|Prioritise the first accent in a burst|
|Defeat|Readable silhouette release and immediate change of threat state|Short trailing effect and drop cue|Retire debris before danger cues|

Build three versions with identical stats: bare contact, local cues, then selected accents. For a heavy attack try holding only the rendered striking pose for one or two visual frames. Compare with zero hold. Never freeze enemy telegraphs, inputs, multiplayer clocks or damage ticks accidentally. If a gameplay freeze is deliberately designed, model it as a distinct rule with input buffering and pause tests. Do not let a visual flinch imply a stun while the enemy keeps attacking. A light machine gun can use rhythmic recoil and sparse chips. A slow hammer can displace dust radially along its actual footprint. Give a spell a travel, contact and decay phase with distinct shapes.

## Use the bundled scheduler
Instantiate one assets/feedback.gd per local view and reset on scene or run changes. Call submit(tick, event_id, kind) in nondecreasing tick order. IDs must be unique across all kinds in a tick. Supply distinct event IDs for multiple outcomes of one cast, or collapse a fatal critical into a kill and pass its crit flag separately. Empty means invalid, stale or duplicate. Neither the helper nor its lifetime replaces a combat deduplication ledger.

Sort same-tick events by urgency before submission, with stable ID ties. Warning priority is 3, hurt 2, kill and crit 1, ordinary hit and blocked 0. A warning always retains its cue and never consumes a decorative burst. A false burst still carries meaning. Pass the original metadata with the returned packet to audio and UI. Let game-audio manage voice admission and game-ui own on-screen grouping. Keep independent warning and damage channels so a busy frame cannot lose an active hazard.
- burst_cap defaults to four decorative admissions per tick. Add an active particle ceiling and a per-render-frame budget because physics catch-up may include multiple ticks. Merge by target over a short interval, preserving actual totals and visible threat changes. Reuse pooled resources only after clearing tweens, timers, transforms and material overrides.
- accent_interval_ticks defaults to 24 ticks, or 0.4 seconds at 60 ticks/s. The first eligible admitted accent consumes that interval. Scale for the project. Shake and flash are dimensionless local envelopes. Never map them directly to world units, full-frame brightness or accumulated camera offsets. Use reduced_motion and reduced_flash to suppress those channels independently. Use a steady outline instead of a flash where possible.

## Rendering and verification
For 2D, convert world positions into the appropriate viewport or canvas, keep the reticle stable and check camera zoom and split screen. For 3D, orient decals by surface normal, handle slopes, near-camera particles, behind-camera targets and occlusion. Suppress occluded reward text. Use edge cues for actionable offscreen threats. Apply optional shake only to a presentation child, spring to neutral and leave movement, aiming rays and collision untouched. Keep per-instance materials or shader parameters local so one hit cannot tint the entire horde.

Record rendered sequences at normal and slow playback under sparse and peak loads. Measure input to visible response, simulation impact to cue onset, missing warning frames, overlapping labels and frame-time tails. Recheck with sound muted, no haptics, reduced effects, high contrast and a low frame budget. Confirm health, hit counts and RNG state remain identical when cosmetics are off. Ask fresh players “What hit you?”, “Which attack was blocked?” and “Where could you dodge?” before describing the intended meaning. Pair headless logic tests with rendered and hardware review. A successful scheduler test cannot certify visual comfort, perceived weight or enjoyment.
