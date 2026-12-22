# Encounter design workbook
## Author a role card
Give each enemy a unique silhouette, verb, preferred range, locomotion, permitted terrain, target policy, trigger, lock instant, shape, speed, damage, effect, windup, active time, recovery, cooldown, interrupt policy, exit, maximum concurrent casts and accessible counter. Add cost, tags, incompatible pairings and summon cap for the spawn director. Delegate actual spawning to that system. Send defeat events once with source and reward class to the loot system. Suppress farmable rewards from summoned units by default.

## Behaviour library
Choose one core behaviour per ordinary unit. Always communicate changes before contact.
|Role|Decision and cue|Player response and failure guard|
|---|---|---|
|Swarm|Seek an offset around the player, lean forward on approach|Sweep a lane. Cap contact damage per victim per interval.|
|Sprinter|After falling behind, crouch then sprint to a fixed point|Sidestep. Limit turn speed and require rest.|
|Charger|Reserve a striped corridor, brace, dash, stagger on impact|Dodge across or bait into terrain. Sweep collision along the dash.|
|Sniper|Perch with line of sight, narrow a beam, lock and fire|Break sight or move after lock. Delay if unannounced offscreen.|
|Artillery|Mark a predicted landing circle, launch a visible arc|Reverse direction. Cap prediction and ensure walkable escape.|
|Tank|Contest a lane, raise a limb, slam and expose flank|Circle or punish recovery. Never block the sole exit.|
|Shield bearer|Face incoming attacks and protect allies in a sector|Flank. Limit rotation, overlapping shields and sustained uptime.|
|Healer|Link to one damaged ally after a visible channel|Interrupt or focus. Block mutual healing loops.|
|Summoner|Open a destructible gate, request reinforcements|Break it, or clear adds. Count against director caps.|
|Assassin|Reposition outside melee, leave an audible trace, reveal before strike|Turn away or evade. No damaging invisible arrivals.|
|Exploder|Arm at close range, pulse a growing outline, then burst|Retreat or disarm. Separate contact and burst damage.|
|Splitter|Crack on defeat, deploy children in announced arcs|Prepare area damage. Bound generations and reserve slots.|
|Burrower|Trace an underground route and freeze eruption marker|Move after lock. Reject invalid surfaces and stacked floors.|
|Flanker|Reserve a side slot then approach along reachable paths|Break the pincer through an unreserved lane.|
|Thief|Telegraph a grab and flee to a marked exit|Pursue or accept a capped, recoverable loss. Protect quest items.|
|Commander|Display buff radius and pulse a rally signal|Separate pack or eliminate leader. Limit stacking and end on death.|

## Godot integration
Use immutable attack Resources and per-instance runtime state. For predictable units use a finite state machine. For many actions use utility scores with readiness, line of sight and reservation as hard filters, then score range fit, novelty and tactical need. Add hysteresis to avoid oscillation. For objectives with interrupts use a priority tree ordered death, stun, committed action, objective and fallback. Use a deterministic tie-break and record rejected choices.

Attach one assets/attack.gd instance to each attacking actor. At physics tick T call start with a world point and three positive tick counts, display the warning and retain serial. Convert seconds using ceil(seconds × physics ticks per second). From T+1 call advance once each physics tick. A true return cues one projectile emission or hitbox activation. During ACTIVE apply claim_hit(victim_id, captured_serial) only after validating collision, immunity and team. It deduplicates one melee hit per target per cast. Give persistent hazards or independent projectiles their own expiry, ownership and hit ledger. On death, pooling or interruption call cancel, clear visuals and collision, release reservations and define whether existing shots survive. Connect animations to this clock. The helper handles timing and hit claims only. For 2D use Vector3(x,y,0) and read x,y. For 3D validate elevated targets and use ground projection for markers.

Use a spatial grid for local neighbours, limited separation forces and coarse repathing on target movement or stalls. Stagger distant decisions, preserving fixed attack and collision ticks. Check paths around ledges, doors and players moving vertically. Reserve charge lanes and landing areas centrally. Deny or delay incompatible reservations until clear. Use threat-sector limits for melee contacts, and a separate limit for simultaneous ranged attacks.

## Engineering fair attacks
- For a static hazard locked at warning start, estimate minimum time as reaction allowance + input delay + time to clear the expanded hit shape + margin. With no acceleration, 2.4 m of clearance at 6 m/s takes 0.4 s. Adding 0.25 s reaction, 0.05 s input and 0.1 s margin gives 0.8 s. Count only post-lock time. Recompute with measured acceleration, slows, collision radius and worst legal movement. Do not assume an optional dash.
- For radial shots at range r with N evenly spaced rays, adjacent centres are separated by 2r sin(π/N). Subtract both projectile diametric width and player diameter plus margin. Check the closest legal distance and relative motion. For expanding rings provide a gap or grounded alternative. Show beam sweep direction before rotation and limit tracking after commitment.
- For combinations sample navigable positions by physics tick. Inflate hazards by player radius, include lingering shots and forced movement. Search time-indexed reachable cells with swept transitions and ability cooldown state. Require a connected route for intended starting states. Replay failures in-engine to distinguish coarse sampling, input error and actual forced hits.
- Protect recovery after knockback. Avoid freeze into a guaranteed beam, shield plus infinite healing, or simultaneous attacks requiring opposite dodges. When sight is lost before lock, cancel or retarget with a fresh tell. Always communicate offscreen attacks using directional sound and visual indicators.

## Boss composition
Prototype a single attack, then two sequential attacks, then one carefully tested overlap. Keep one consistent read. Pick an escalation axis such as shorter downtime, altered terrain or a new direction. Communicate phase transitions, clear invalid reservations, process each threshold once and let lethal damage win. Handle burst crossing multiple thresholds by merging skipped transitions into the highest applicable phase. Set a fail-open timeout on mandatory objectives and test save/restart during the transition.

Example original encounter, the Tidemill Keeper. First teach a sweeping paddle with a marked safe inner lane. At 65% health split the paddle path around two breakable sluices. Hitting a sluice drains a slowing pool and exposes the core. At 30% release staggered ripples with walkable gaps only after the paddle recovers. Leave direct damage possible throughout. A timed enrage may increase ripple frequency up to a tested cap. For paired bosses share a reservation so one recovers while the other attacks. For optional secret variants trigger a mirrored direction from a visible environmental clue. Elite variants may add an interruptible echo or destructible armour, one at a time.

## Acceptance trials
Replay centre, edge, corner and low-visibility starts against solo, pair and dense group compositions. Include slowest starter, burst, melee, ranged, no-dash and mobility builds. Check weapons with auto-aim, phase skips, objective loss, stuns and pooled reuse. Log tick, seed, actor, cast, player position, lock point, visibility, hit, available escapes and phase. Compare damage by source, recovery uptime, time to kill, cancellations, offscreen hits, forced hits and frame-time tails. Review first-time player recordings for whether the cue and counter were understood. Revise warning clarity and overlapping hazards before simply lowering damage.
