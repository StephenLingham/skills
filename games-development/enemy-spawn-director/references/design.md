# Building a director
## Select the clock and accounting
Choose fixed-time survival, finite quotas, an objective or a hybrid. Track stage time, total combat time, event time and simulated physics ticks separately. Pause explicitly during drafts. Fire crossed milestones once, including after a frame skip. Save pending warnings, RNG state, phase, credits and consumed event IDs.

Use a single arbiter for ambient, quest, boss adds and reinforcements. Reserve both threat and population for telegraphed arrivals. Count live + pending + new against caps. Reserve boss space before the event. Do not let overlapping spawners read the same free slot. Keep credit income (points/s), wallet ceiling (points), live threat (points), target count (bodies) and per-tick burst cap distinct. For fixed quota waves also track remaining units, including deferred arrivals. Refund cancelled reservations exactly once. Never issue kill credit on despawn.

Prototype example: accrue 4 points/s up to 16, allow 24 live points, 18 bodies, 3 arrivals per 0.5s tick. A 1-point chaser, 3-point shooter and 6-point blocker at weights 6:3:1 average 2.1 points per unrestricted draw. At full spend this suggests roughly 1.9 arrivals/s before constraints. With an 8s mean lifetime, expect about 15 bodies but 32 live points if lifetimes match, so the threat cap will bind. Re-estimate with observed lifetimes by type. Flag any unit above wallet or live ceiling and any rare role starved by cheap draws.

## Placement library
Generate candidates in the gameplay plane (XZ in 3D). For uniform area sample radius sqrt(lerp(inner², outer², U)) and angle 2πV with independent uniform draws. Project to traversable ground, then recheck distances, floors, line of sight, path, collision, camera and route clearance. A hidden door can be too close. A visible portal needs a warning. For direct closing, a conservative initial separation is combined radii + (enemy speed + player speed) × desired reaction seconds. Account separately for ranged line of fire, leaps and dashes. Revalidate at activation and delay if unsafe.

|Pattern|Construction|Safeguard|
|---|---|---|
|Perimeter|Stratify annulus into equal sectors|Avoid consecutive loaded sectors|
|Ring|Reserve a connected empty arc around the escape route|Test at closing time with terrain|
|Directional wave|Spread a front perpendicular to approach|Leave both ends passable|
|Pincer|Two opposing arcs staggered in time|Keep lateral exit|
|Spiral|Rotate the preferred sector per pulse|Limit angular speed for slow builds|
|Ambush|Arm an explored landmark on approach|Show groundswell before activation|
|Pursuit|Use a trailing path sample|Avoid spawning on a reversing player|
|Reinforcement|Use gates near an existing fight|Limit retries and support stacking|
|Elite escort|Place escorts on one flank|Keep elite cue visible|
|Moving wall|Project a broken line across a route|Gap exceeds player diameter plus margin|
|Treasure defence|Use sockets outside pickup trigger|Allow retreat and safe menu return|
|Boss adds|Schedule between major casts|Skip when safe zones would close|

Bound retries. If no position passes, defer or expire the request. Never relax a safety constraint to spend credits. In multiplayer reject candidates unsafe for any player. Allocate groups around separated parties under one world cap. For pooled enemies clear old targets, statuses, velocities and reward flags.

## Pacing and validation
Begin with an authored time curve. Try an optional pressure overlay from normalised recent damage, nearby threat and blocked exits. Smooth it and use distinct thresholds, e.g. enter peak above 0.75 for 2s, sustain 3s, suppress new high-impact attacks while fading, start 8s rest below 0.35, then ramp. Discard missed ambient income during rest. If pressure stays high, diagnose stuck attackers and keep relief active. Keep objective rewards and mandatory events explicit. Never chase every damage increase with matching health or count increases.

Use the enemy specialist's attack footprints and role limits to reject overlapping area denial, stacked healers and unanswerable volleys. Record time, source, wallet, requested and successful role, rejection reason, live and pending cost, contact delay, safe exits, reward, frame time. Compare fast/slow clears, idle, sprint, corners, split teams, no valid ground, load spikes, save/resume and late boss transitions. Profile rendering on hardware. Reduce cosmetic work before altering combat. Disclose any adaptive population changes and compare resulting XP.

## Helper contract
assets/director.gd is a seeded single-step wallet and card picker. Call advance once per fixed director tick with aggregate live + reserved counters. The supplied can_place(card) must synchronously validate and claim a position on success. Consume returned IDs immediately or count them as pending before the next tick. External code owns phase clocks, placement, group caps, refunds and spawning. Validate stable unique card IDs, positive integer costs and finite positive weights. Use the same card order across runs. The helper does not steer actors.
