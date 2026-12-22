---
name: particle-effects
description: Design, implement, preview and optimise Godot 4 particle systems, especially soft additive alpha magic, sparks, orbiting motes, trails, bursts, smoke, dust, GPU and CPU emitters, particle budgets and reusable presets for 3D or 2D games.
---
# Shape the particles

1. Inspect the target Godot version, renderer, gameplay distance, lighting, motion, peak effect count and approved visual guide. Prefer 3D for unspecified new projects. Resolve new-game decisions in grill-me first. Stay within scope for design advice or narrow edits.
2. Take the layer, lifecycle and attachment from game-vfx. Own emitter simulation, texture, ordinary material blend, spawn budget, bounds and recycling. Use game-shaders for custom particle motion, distortion or shader draw passes only when standard resources are insufficient. Keep combat timing with combat-feedback and gameplay state independent of visual culling.
3. For luminous magic propose soft additive sprites with a small bright core and a broad low-alpha fringe. Start without global glow, examine overlapping clusters, then test optional bloom. Keep smoke and dust alpha mixed. Preserve threat shapes on bright terrain and reduce subordinate coverage before increasing every layer's brightness.
4. Adapt assets/demo/effect.tscn and its companion effect.gd using references/workbench.md. Configure colour, brightness, lifetime, size, velocity and density. Emit once per approved event, detach trailing residue where needed, and test stop, expiry and re-use. Use the project's existing pool when measured spawn churn warrants it. Never copy the demo project settings into a game.
5. Show isolated and crowded examples at gameplay scale. Check motion, contours, alpha falloff, silhouette, reduced effects, bloom off, light and dark backgrounds and actual target-renderer performance with game-performance. Report settings, captures, tests and limitations. A successful headless run only verifies configuration.

## Review
Use creator-critic-loop for approved implementation. Only the director delegates. Workers return evidence without nesting another loop. Share the game-vfx review when tightly coupled. Standard defaults to one creator and a fresh critic with one consolidated correction and targeted recheck. Economy self-reviews. Honour shared Thorough and Gauntlet limits. Keep advice and interviews outside the loop. Disclose missing independence. Ask the critic to find visible clipping, square sprites, flashing, washed-out cues, stale pooled trails and excessive overdraw in unannotated captures. Record timestamp, consequence and repeatable check.
