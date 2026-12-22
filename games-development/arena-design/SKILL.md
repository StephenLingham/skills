---
name: arena-design
description: Design and assess explorable 3D or 2D roguelike arenas, maps, minimaps, terrain, traversal, procedural reward placement, landmarks, secrets, Easter eggs, side quests and route pacing in Godot.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Verify required routes with the slowest starter, optional shortcuts, return paths and inaccessible seeded rewards.

# Build an arena worth exploring
Read references/research.md for comparable designs and references/design.md for implementation. Create an original layout. Work from this folder for commands.
1. Anchor scale to measured movement and camera. Sketch a loop with competing rewards, a visible distant goal, a risky shortcut and a readable return. Record landmark silhouette, travel time, required ability, hazard, reward, exits and sightline. Distinguish optional movement secrets from mandatory progression.
2. Draw discovery states for minimap and full map. Offer pins, height clues, spent markers and fog rules. Give each secret a learnable clue, optional cost, reward and replay state. Keep at least one viable route for the slowest starter. Ask character-design for mobility limits.
3. Edit a copy of assets/routes.json. Each directed edge lists origin, destination, metres, fixed delay in seconds and required ability or blank. Add reverse edges explicitly. Run python3 scripts/routes.py assets/routes.json --speed 5 with and without --ability dash. Times are shortest paths to and from start, not measured discovery frequency. Check blocked gates, softlocks and one-way drops separately.
4. Adapt assets/arena.gd. Run godot --headless --script scripts/test.gd. Validate actual navigation meshes, slopes, clearance, camera, pickup overlap and reachable exits after generation. Share legal sockets and protected areas with enemy-spawn-director. Keep RNG streams separate.
5. Compare stationary, greedy, explorer and speed routes for matched seeds. Measure dry stretches, reward per minute, landmark recognition, path repetition and time lost to backtracking. Deliver map, socket rules, event and quest state, worst failing seed and next test.
