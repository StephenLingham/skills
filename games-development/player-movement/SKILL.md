---
name: player-movement
description: Design, implement and tune responsive game locomotion, acceleration, braking, jumping, coyote time, input buffering, air control, dashes, knockback and traversal in Godot 3D or 2D.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Reproduce speed, jump grace and input-buffer boundaries, collision and reset behaviour across tick rates.

# Tune movement by distance and time
Follow grill-me for new games before implementation. Respect the approved control scheme. Read references/movement.md. Define the intended feel, camera basis, input devices, terrain, contact rules, aim independence and the slowest legal build.
1. Measure full-speed time, stopping distance, reversal, turning radius, air time and dash reach. Ask about costly mechanics such as momentum, double jump or invulnerable dash when unresolved. Separate locomotion, collision, damage immunity and presentation.
2. Build a test lane, tight slalom, slope, ledge, corner and crowded escape. Compare one variable at a time. Use assets/motor.gd for planar acceleration and buffered jump decisions. Run godot --headless --script scripts/test.gd from this folder. Apply velocities in the host controller and pass collision-adjusted velocity back. Implement vertical physics and dash collisions separately.
3. Supply base and upgraded movement envelopes to arena-design, camera-design and enemy-and-boss-design. Check routes without optional upgrades, warning lead time from rest and control after knockback. Let automated-playtesting compare the same movement inputs across frame rates. Verify actual collision, device feel and player comfort in engine.
4. Report tuning values with units, measured versus desired results, reachable routes and next test. Preserve the approved style and accessibility choices.
