---
name: camera-design
description: Plan and tune 3D and 2D game cameras in Godot, including orbit, third-person, top-down, follow smoothing, aiming, FOV, occlusion, collision, look-ahead, motion comfort and camera transitions.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Check clearance, reticle alignment, abrupt turns, teleport resets and actual occlusion evidence.

# Frame the action
For new games use grill-me before building. Confirm what must stay visible during movement, targeting, combat and exploration. Inspect camera ownership and update order. Read references/camera.md. Use player-movement speeds and arena-design sightlines.
1. Resolve projection, camera mode, player screen position, input device, aim ownership, visible threat range, zoom limits and comfort controls. For a narrow issue isolate following, clipping, latency, aim, animation or shake first.
2. Start with a stable pivot and no effects. Keep authoritative aim, desired follow pose, collision correction and cosmetic offsets distinct. Use assets/follow.gd for position damping and safe distance recovery. Run godot --headless --script scripts/test.gd from here. The helper accepts a precomputed clearance. Actual world probing and rendering belong in the game.
3. Test abrupt reversal, dash, crowded corner, thin obstruction, narrow doorway, vertical aim, boss arena, respawn, moving platform and transitions. Compare multiple aspect ratios and render rates. Verify player and threat visibility, reticle alignment, wall clearance and target reacquisition with shake off and on.
4. Deliver rig hierarchy, update order, calibrated units, comfort settings and worst reproducible case. Share offscreen indicator rules with game-ui, shake limits with combat-feedback and measured frame cost with game-performance. Ask game-critic for rendered evidence of comfort and usability.
