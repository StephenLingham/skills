---
name: enemy-and-boss-design
description: Design, implement or review enemy AI, behaviours, bosses, attack patterns, state machines, telegraphs, phase changes, elite modifiers, swarm roles and dodge fairness in 2D or 3D action games including Godot.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Reproduce telegraphs, dodge windows, phase skips, overlapping threats and cleanup on death.

# Build legible encounters
Use references/research.md to select contrasting examples and references/design.md to develop original patterns. Respect project controls, camera and collision units.
1. Identify the movement or prioritisation decision. Write an enemy card with ID, role, silhouette, target rule, state transitions, interruption, cue, aim lock, active geometry, recovery, counter, cooldown, threat cost, concurrency and forbidden overlaps. Send cards to enemy-spawn-director. Keep population scheduling separate.
2. Prototype one recognisable behaviour. Give bosses a teaching cycle, recombination and final variation. Define phase thresholds, transition cleanup, adds cap and victory cleanup. Test burst damage crossing multiple thresholds and loss of target mid-attack.
3. For straight lanes run python3 scripts/dodge.py --locked 0.75 then --locked 1.0 from this directory. Use --help to replace defaults with slowest baseline character metrics. Model a stationary player centred on a lane, accelerating to speed after reaction and latency. Only count readable warning after aim locks. The default 3 m lane needs 0.845 s. Test obstacles, adverse initial velocity, projectile travel, camera, collision and overlapping attacks in engine separately.
4. Adapt assets/attack.gd and run godot --headless --script scripts/test.gd. Keep cues and damage geometry in sync. For 3D verify slopes, ground indicators and depth. In 2D verify sprite bounds and edge cues.
5. Return the cards, boss timeline, safe routes, failed cases and next change. Record damage by action, cue visibility, overlap, player loadout and phase duration. Prefer adjusting readability or timing before raw stats when deaths are opaque.
