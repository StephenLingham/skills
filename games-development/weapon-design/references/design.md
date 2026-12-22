# From player decision to tested weapon

## Define a contract
Name the recurring decision in a sentence. Record stable weapon ID, compatible characters, target and aim mode, line-of-sight rules, trigger, charge, windup, movement lock, animation event, simultaneous pellets, sequential volleys, ammo unit, reload, recovery, cancellation, damage type, range, footprint, pierce, critical rule, hit cooldown, effect budget and allowed upgrades. Use immutable weapon definitions and per-owner runtime clocks. Declare which stats snapshot on launch and which update on contact. Track damage, timing and audiovisual cues from one shot ID.

## Build a balanced roster
|Pattern|Decision and strength|Limit and failure test|
|---|---|---|
|Homing dart|Prioritise a flanker or finish a wounded target|Apply retarget hysteresis. Test target death during flight and walls.|
|Piercing lance|Align a moving queue|Test bosses with multiple colliders. Prevent duplicate hits.|
|Fan volley|Approach to connect several pellets|Set a target pellet cap if point-blank deletion dominates.|
|Sweeping blade|Turn through a pack|Sweep hit shapes between ticks. Test tight corners and slopes.|
|Orbit|Hold a preferred distance|Check inner blind spot and high angular speed.|
|Channelling beam|Trade mobility for sustained contact|Resolve damage in fixed ticks, including very short taps.|
|Delayed pool|Predict the future path of pursuit|Cap overlapping fields and test fast foes.|
|Ricochet|Exploit terrain and enemy spacing|Bound hops and track recently visited targets.|
|Companion|Manage a second origin of fire|Preserve ownership and despawn with owner. Check navigation failure.|

For 3D, compare camera aim to muzzle clearance and limit vertical targeting deliberately. Sweep fast projectiles from previous to next position. For 2D, define world scale and z-order so tall sprites cannot hide tells. Rank auto-aim candidates by threat, distance and aim error, break ties by stable ID, and keep a valid target until a competitor clears a switching threshold. Include targetless windows in telemetry.

## Timing contract
assets/weapon.gd returns volley events only. Create one per slot and call configure(capacity, interval, reload_ticks, burst_size, gap) with positive integer ticks. Call step(trigger, valid_aim) once on every unpaused physics tick, including cooldown. Emit the simultaneous projectiles on a nonempty return. Store an external owner, slot and generation alongside burst and tick. A burst commits after the first shot. Missing aim stalls remaining shots without spending ammunition. Call cancel_burst on interruption or if stale aim should expire. Configure resets ammunition and serial, so apply live upgrades via a deliberate migration policy to prevent free refills. Reload starts on the last shot and overlaps recovery. The ammo display refills at the end of the longer wait. Adapt this convention explicitly for other timing models.

With M volleys per magazine, burst size B, K = ceil(M/B), gap G, ordinary recovery R and reload L, the continuous first-to-next-magazine interval is (M−K)G + (K−1)R + max(R,L) ticks. At M = 5, B = 3, G = 2, R = 4, L = 6, volleys land on ticks 0, 2, 4, 8 and 10, then restart at 16. Sustain is 5 × physics frequency / 16 volleys per second. Simultaneous pellets multiply contact opportunities without changing this clock. Convert seconds to ticks consistently. For fractional haste use a phase accumulator or document quantisation. Cap events per tick and test extreme haste under frame stalls.

## Growth and handoffs
Prototype a wind needle that stitches two successive hit locations. A crossing enemy takes a delayed pulse. Let players specialise toward longer defensive threads or a short thread consumed for burst damage. Keep the unmodified shot useful when a boss stays still. Record thread lifetime and line cap, and prevent thread pulses creating more threads. Provide reduced visual density without removing hostile cues.

Give items-and-synergies shot, hit, damage, kill and status events with unique parent IDs and proc eligibility. Keep a single owner for random rolls. Give character-design action lock and speed requirements, arena-design preferred sightlines, and enemy-and-boss-design desired interruption and vulnerability windows. Declare evolution prerequisites, replacement semantics, retained modifiers, cooldown and ammo transfer, failure fallback and UI preview.

## Test and tune
Run godot --headless --script scripts/test.gd from the skill folder. Then test the actual scene in an open field, doorway and moving swarm against a stationary target, evasive elite and shielded boss. Capture first-hit delay, time to kill, damage excluding overkill, hits per volley, reload downtime, item damage by parent, interruptions, distance from threat and p95 physics time. Compare fresh, mid-run and extreme builds. Keep one variable per trial. If volleys miss, inspect target switching and travel time before adjusting damage. If a build doubles performance, disable its trigger path in isolation before weakening base shots. Replay held-out seeds and ask players whether they can identify the upgrade by behaviour alone.
